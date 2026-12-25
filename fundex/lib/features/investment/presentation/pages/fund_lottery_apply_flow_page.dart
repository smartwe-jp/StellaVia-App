import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../support/investment_verification_guard.dart';
import '../../../../app/config/environment_provider.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/fund_project.dart';
import '../providers/fund_project_providers.dart';
import '../providers/fund_application_start_provider.dart';
import '../support/fund_application_rejection.dart';
import '../support/fund_lottery_apply_models.dart';
import '../support/fund_application_display.dart';
import '../widgets/fund_application_layout.dart';
import 'fund_lottery_apply/application_document_page.dart';
import 'fund_lottery_apply/fund_application_success.dart';
import '../support/fund_lottery_apply_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_amount_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_completed_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_confirm_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_documents_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_selected_step.dart';
import 'fund_lottery_apply/fund_lottery_apply_submitted_step.dart';
import '../../../member_profile/presentation/providers/host_fund_management_providers.dart';
import '../../../member_profile/presentation/providers/mypage_providers.dart';
import '../../../member_profile/presentation/support/mypage_section_support.dart';
import '../../../wallet/presentation/providers/wallet_providers.dart';
import '../../../wallet/presentation/support/wallet_application_payment_refresh.dart';
import '../../../wallet/presentation/support/wallet_deposit_transfer_notice_support.dart';
import '../../../wallet/presentation/support/wallet_standby_purchase_dialog.dart';
import '../../../wallet/presentation/widgets/project_deposit_bank_card.dart';

class FundLotteryApplyFlowPage extends ConsumerStatefulWidget {
  const FundLotteryApplyFlowPage({
    super.key,
    required this.projectId,
    this.initialStep = FundLotteryApplyStep.contractDocuments,
    this.allowSubmittedResultAdvance = true,
    this.initialSeed,
  });

  final String projectId;
  final FundLotteryApplyStep initialStep;
  final bool allowSubmittedResultAdvance;
  final FundLotteryApplyFlowSeed? initialSeed;

  @override
  ConsumerState<FundLotteryApplyFlowPage> createState() =>
      _FundLotteryApplyFlowPageState();
}

class _FundLotteryApplyFlowPageState
    extends ConsumerState<FundLotteryApplyFlowPage> {
  static const String _identityVerificationBypassSourceMessage =
      'あなたの身分証明書がないか、期限切れになっているため、正常に操作できません。身分証明書の情報を更新してください。';
  static const String _identityVerificationBypassNotice =
      'テスト環境のため、このまま次へ進みます。';
  static const int _minimumUnits = 1;
  static const int _defaultUnitAmount = 100000;
  static const int _defaultMaxMultiplier = 10;

  late final TextEditingController _unitsController;

  late FundLotteryApplyStep _currentStep;
  int _selectedUnits = _minimumUnits;
  int _currentMaximumUnits = _defaultMaxMultiplier;
  bool _isSyncingUnitsController = false;
  final _confirmedDocuments = <ApplicationDocument>{};
  Set<ApplicationDocument>? _agreedDocuments;
  bool _isApplying = false;
  bool _showingRejection = false;
  bool _isReportingDeposit = false;
  bool _isPurchasingWithStandbyBalance = false;
  bool _hasReportedDepositCompleted = false;
  bool _blocksBackOnSubmittedStep = false;

  @override
  void initState() {
    super.initState();
    // A legacy deep link to an input step must not bypass document review.
    _currentStep = _requiresVerifiedApplicationAccess
        ? FundLotteryApplyStep.contractDocuments
        : widget.initialStep;
    _selectedUnits = _resolveInitialUnits();
    _unitsController = TextEditingController(text: _selectedUnits.toString());
    _unitsController.addListener(_handleUnitsChanged);
  }

  int _resolveInitialUnits() {
    final units = widget.initialSeed?.units;
    if (units == null || units < _minimumUnits) {
      return _minimumUnits;
    }
    return units;
  }

  @override
  void dispose() {
    _unitsController
      ..removeListener(_handleUnitsChanged)
      ..dispose();
    super.dispose();
  }

  void _handleUnitsChanged() {
    if (_isSyncingUnitsController) {
      return;
    }
    final digits = _unitsController.text.runes
        .where((int rune) => rune >= 48 && rune <= 57)
        .map(String.fromCharCode)
        .join();
    if (digits.isEmpty) {
      if (_selectedUnits == 0 || !mounted) {
        return;
      }
      setState(() {
        _selectedUnits = 0;
      });
      return;
    }

    final parsed = int.tryParse(digits) ?? 0;
    if (parsed < _minimumUnits) {
      if (_selectedUnits == parsed || !mounted) {
        return;
      }
      setState(() {
        _selectedUnits = parsed;
      });
      return;
    }
    if (parsed > _currentMaximumUnits) {
      _showToast(
        context.l10n.lotteryApplyStep1MaximumUnitsNotice(
          _currentMaximumUnits.toString(),
        ),
      );
      _setSelectedUnits(_currentMaximumUnits);
      return;
    }
    if (_selectedUnits == parsed || !mounted) {
      return;
    }
    setState(() {
      _selectedUnits = parsed;
    });
  }

  void _setSelectedUnits(int units) {
    final normalized = units < _minimumUnits ? _minimumUnits : units;
    final text = normalized.toString();
    _isSyncingUnitsController = true;
    _unitsController.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _isSyncingUnitsController = false;
    if (!mounted || _selectedUnits == normalized) {
      return;
    }
    setState(() {
      _selectedUnits = normalized;
    });
  }

  void _incrementUnits() {
    if (_selectedUnits >= _currentMaximumUnits) {
      _showToast(
        context.l10n.lotteryApplyStep1MaximumUnitsNotice(
          _currentMaximumUnits.toString(),
        ),
      );
      return;
    }
    _setSelectedUnits(_selectedUnits + 1);
  }

  void _decrementUnits() {
    if (_selectedUnits <= _minimumUnits) {
      _showToast(
        context.l10n.lotteryApplyStep1MinimumUnitsNotice(
          _minimumUnits.toString(),
        ),
      );
      return;
    }
    _setSelectedUnits(_selectedUnits - 1);
  }

  void _goToStep(FundLotteryApplyStep step) {
    if (!mounted) {
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _currentStep = step;
    });
  }

  void _goPreviousOrPop() {
    final previous = _currentStep.previous;
    if (previous == null ||
        (!_requiresVerifiedApplicationAccess &&
            previous.index < widget.initialStep.index)) {
      _leaveApplication();
      return;
    }
    _goToStep(previous);
  }

  void _leaveApplication() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/funds/${widget.projectId}');
    }
  }

  Future<void> _rejectApplication(String message) async {
    if (_showingRejection || !mounted) return;
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return;
    _showingRejection = true;
    final l10n = context.l10n;
    try {
      await AppDialogs.showAdaptiveAlert<void>(
        context: context,
        title: _title(context),
        message: message,
        barrierDismissible: false,
        actions: [
          AppDialogAction(label: l10n.commonConfirm, isDefaultAction: true),
        ],
      );
      if (mounted && route.isCurrent) {
        _leaveApplication();
      }
    } finally {
      _showingRejection = false;
    }
  }

  void _goHome() {
    context.go('/home');
  }

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      _goHome();
    }
  }

  void _goToHostFundApplications() {
    ref.invalidate(hostFundApplicationsProvider((status: 0, page: 1)));
    // Keep My Page under the application list and discard the completed form.
    context.go(hostFundManagementLocation);
  }

  void _showToast(String message) {
    if (!mounted) {
      return;
    }
    AppNotice.show(context, message: message);
  }

  bool get _requiresVerifiedApplicationAccess =>
      widget.initialStep.index < FundLotteryApplyStep.submitted.index;

  bool get _shouldLockSubmittedBackNavigation =>
      _currentStep == FundLotteryApplyStep.submitted &&
      _blocksBackOnSubmittedStep;

  String _title(BuildContext context) => _requiresVerifiedApplicationAccess
      ? context.l10n.fundApplyTitle
      : context.l10n.lotteryApplyFlowTitle;

  NumberFormat _currencyFormatter(BuildContext context) {
    return NumberFormat.currency(
      locale: Localizations.localeOf(context).toLanguageTag(),
      symbol: '¥',
      decimalDigits: 0,
    );
  }

  int _resolveTotalAmount(int calculatedTotalAmount) {
    final seedAmount = widget.initialSeed?.amount;
    if (widget.initialStep.index >= FundLotteryApplyStep.submitted.index &&
        seedAmount != null &&
        seedAmount > 0) {
      return seedAmount;
    }
    return calculatedTotalAmount;
  }

  String _resolveLotteryDate(BuildContext context, FundProject project) {
    final parsed =
        _parseDate(project.distributionDate) ??
        _parseDate(project.offeringEndDatetime) ??
        _parseDate(project.scheduledStartDate);
    if (parsed == null) {
      return context.l10n.myPageResultAnnouncementTbd;
    }
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'ja' || locale.languageCode == 'zh') {
      return DateFormat('yyyy年M月d日', locale.toLanguageTag()).format(parsed);
    }
    return DateFormat('MMM d, yyyy', locale.toLanguageTag()).format(parsed);
  }

  String _formatDateTime(BuildContext context, DateTime dateTime) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'ja' || locale.languageCode == 'zh') {
      return DateFormat(
        'yyyy年M月d日 HH:mm',
        locale.toLanguageTag(),
      ).format(dateTime);
    }
    return DateFormat(
      'MMM d, yyyy HH:mm',
      locale.toLanguageTag(),
    ).format(dateTime);
  }

  DateTime? _parseDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    final normalized = raw.trim();
    final direct = DateTime.tryParse(normalized);
    if (direct != null) {
      return direct.toLocal();
    }
    final sanitized = normalized.replaceAll('/', '-');
    return DateTime.tryParse(sanitized)?.toLocal();
  }

  int _resolveUnitAmount(
    FundProject project,
    FundProjectApplyDetail applyDetail,
  ) {
    final unit =
        applyDetail.investmentUnit ??
        project.investmentUnit ??
        _defaultUnitAmount;
    if (unit <= 0) {
      return _defaultUnitAmount;
    }
    return unit;
  }

  int _resolveMaximumUnits(FundProjectApplyDetail applyDetail) {
    final units = _resolveOpenApplyInvestor(applyDetail)?.availableApplyTotal;
    if (units == null || units < 0) {
      return 0;
    }
    return units;
  }

  FundProjectApplyInvestor? _resolveOpenApplyInvestor(
    FundProjectApplyDetail applyDetail,
  ) {
    for (final investor in applyDetail.investorList) {
      if (investor.isOpen == true) {
        return investor;
      }
    }
    return null;
  }

  bool _isAmountInAllowedRange({
    required int units,
    required int unitAmount,
    required int maximumAmount,
  }) {
    final totalAmount = units * unitAmount;
    return units > 0 && totalAmount > 0 && totalAmount <= maximumAmount;
  }

  String _resolveApplyErrorMessage(BuildContext context, Object error) {
    return _resolveRequestErrorMessage(
      context,
      error,
      fallbackMessage: context.l10n.lotteryApplySubmitFailedFallback,
    );
  }

  String _resolveRequestErrorMessage(
    BuildContext context,
    Object error, {
    required String fallbackMessage,
  }) {
    final message = _extractApplyErrorMessage(error);
    if (message != null) {
      return message;
    }
    return fallbackMessage;
  }

  String? _extractApplyErrorMessage(Object error) {
    if (error is! StateError) {
      return null;
    }
    final message = error.message.toString().trim();
    if (message.isEmpty) {
      return null;
    }
    return message;
  }

  bool _isIdentityVerificationError(Object error) {
    final message = _extractApplyErrorMessage(error);
    if (message == null) {
      return false;
    }
    return message.contains(_identityVerificationBypassSourceMessage);
  }

  Future<void> _submitLotteryApply({
    required FundProject project,
    required int units,
    required int unitAmount,
    required int maximumAmount,
  }) async {
    if (_isApplying ||
        _currentStep != FundLotteryApplyStep.confirmApplication) {
      return;
    }

    if (!_isAmountInAllowedRange(
      units: units,
      unitAmount: unitAmount,
      maximumAmount: maximumAmount,
    )) {
      return;
    }

    final totalAmount = units * unitAmount;
    if (units <= 0) {
      return;
    }

    setState(() {
      _isApplying = true;
    });

    VerificationEntry? verified;
    try {
      verified = await checkInvestmentAccess(
        context,
        ref,
        InvestmentAction.fundApplication,
        onDenied: (entry) => _rejectApplication(
          entry.kind == VerificationEntryKind.corporate
              ? context.l10n.corporateInvestmentVerificationRequired
              : context.l10n.fundApplyVerificationRequiredMessage,
        ),
      );
      if (!mounted || verified == null) return;
      await ref
          .read(submitFundLotteryApplyUseCaseProvider)
          .call(projectId: project.id, units: units, amount: totalAmount);
      if (!mounted) {
        return;
      }
      _blocksBackOnSubmittedStep = true;
      _goToStep(FundLotteryApplyStep.submitted);
    } catch (error) {
      if (!mounted) {
        return;
      }
      if (_isIdentityVerificationError(error)) {
        if (verified?.kind == VerificationEntryKind.personal &&
            ref.read(appEnvironmentProvider).allowsTestFundIdentityError) {
          _showToast(_identityVerificationBypassNotice);
          _blocksBackOnSubmittedStep = true;
          _goToStep(FundLotteryApplyStep.submitted);
        } else {
          await _rejectApplication(_resolveApplyErrorMessage(context, error));
        }
        return;
      }
      _showToast(_resolveApplyErrorMessage(context, error));
    } finally {
      if (mounted) {
        setState(() {
          _isApplying = false;
        });
      }
    }
  }

  Future<void> _reportDepositCompleted({required int amount}) async {
    if (_isReportingDeposit || _isPurchasingWithStandbyBalance) {
      return;
    }

    setState(() {
      _isReportingDeposit = true;
    });

    try {
      final processId = widget.initialSeed?.processId?.trim();
      await ref
          .read(confirmWalletPaymentUseCaseProvider)
          .call(amount: amount, bizId: processId);
      if (!mounted) {
        return;
      }
      if (processId != null && processId.isNotEmpty) {
        ref.invalidate(walletPaymentConfirmationRecordsProvider(processId));
        ref.invalidate(latestWalletPaymentConfirmationProvider(processId));
      }
      setState(() {
        _hasReportedDepositCompleted = true;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      _showToast(
        _resolveRequestErrorMessage(
          context,
          error,
          fallbackMessage: context.l10n.lotteryApplyReportDepositFailure,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isReportingDeposit = false;
        });
      }
    }
  }

  Future<void> _purchaseWithStandbyBalance({
    required int amount,
    required String amountText,
    required String projectName,
  }) async {
    if (amount <= 0 || _isPurchasingWithStandbyBalance || _isReportingDeposit) {
      return;
    }
    final processId = widget.initialSeed?.processId?.trim();
    if (processId == null || processId.isEmpty) {
      _showToast(context.l10n.lotteryApplyStandbyPurchaseMissingProcess);
      return;
    }
    final confirmed = await showWalletStandbyPurchaseConfirmDialog(
      context,
      projectName: projectName,
      amountText: amountText,
    );
    if (!mounted || !confirmed) {
      return;
    }
    final failureMessage = context.l10n.lotteryApplyStandbyPurchaseFailure;

    setState(() {
      _isPurchasingWithStandbyBalance = true;
    });

    try {
      final succeeded = await ref
          .read(autoFundDeductionUseCaseProvider)
          .call(processId: processId);
      if (!succeeded) {
        throw StateError(failureMessage);
      }
      await refreshWalletApplicationPaymentState(
        ref,
        projectId: widget.projectId,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _hasReportedDepositCompleted = true;
        _currentStep = FundLotteryApplyStep.depositCompleted;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      _showToast(
        _resolveRequestErrorMessage(
          context,
          error,
          fallbackMessage: context.l10n.lotteryApplyStandbyPurchaseFailure,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isPurchasingWithStandbyBalance = false;
        });
      }
    }
  }

  Future<void> _openDocument(ApplicationDocument document) async {
    final review = _currentStep == FundLotteryApplyStep.contractDocuments;
    final confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) =>
            ApplicationDocumentPage(document: document, review: review),
      ),
    );
    if (mounted && review && confirmed == true) {
      setState(() => _confirmedDocuments.add(document));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final loading = _FlowLoadingScaffold(
      title: _title(context),
      onBack: _goPreviousOrPop,
    );
    FundApplicationStart? data;
    if (_requiresVerifiedApplicationAccess) {
      final provider = fundApplicationStartProvider(widget.projectId);
      final start = ref.watch(provider);
      if (start.isLoading) return loading;
      final result = start.asData?.value;
      final rejection = fundApplicationServerRejection(start.error);
      if (result == null && rejection == null) {
        return _FlowErrorScaffold(
          title: _title(context),
          body: l10n.uiErrorRequestFailed,
          retryLabel: l10n.commonRetry,
          onRetry: () => ref.invalidate(provider),
          onBack: _goPreviousOrPop,
        );
      }
      if (result == null || result.status != FundApplicationStatus.ready) {
        if (!_showingRejection && ModalRoute.isCurrentOf(context) == true) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
            final current = ref.read(provider);
            if (!identical(current, start)) return;
            if (result?.status == FundApplicationStatus.login) {
              context.pushReplacement('/login');
            } else {
              _rejectApplication(
                rejection ?? fundApplicationRejectionMessage(context, result!),
              );
            }
          });
        }
        return loading;
      }
      data = result;
    }
    final detailAsync = data == null
        ? ref.watch(fundProjectDetailProvider(widget.projectId))
        : AsyncData(data.project);
    final applyDetailAsync = data == null
        ? ref.watch(fundProjectApplyDetailProvider(widget.projectId))
        : AsyncData(data.detail!);
    final accountStatisticAsync = ref.watch(myPageAccountStatisticProvider);
    if (data != null &&
        accountStatisticAsync.isLoading &&
        !accountStatisticAsync.hasValue) {
      return loading;
    }

    return detailAsync.when(
      loading: () => loading,
      error: (Object _, StackTrace __) => _FlowErrorScaffold(
        title: _title(context),
        body: l10n.fundListLoadError,
        retryLabel: l10n.fundListRetry,
        onBack: _goPreviousOrPop,
        onRetry: () {
          ref.invalidate(fundProjectDetailProvider(widget.projectId));
          ref.invalidate(fundProjectApplyDetailProvider(widget.projectId));
        },
      ),
      data: (FundProject project) {
        if (applyDetailAsync.isLoading) {
          return loading;
        }
        if (applyDetailAsync.hasError || !applyDetailAsync.hasValue) {
          return _FlowErrorScaffold(
            title: _title(context),
            body: l10n.fundListLoadError,
            retryLabel: l10n.fundListRetry,
            onBack: _goPreviousOrPop,
            onRetry: () {
              ref.invalidate(fundProjectDetailProvider(widget.projectId));
              ref.invalidate(fundProjectApplyDetailProvider(widget.projectId));
            },
          );
        }
        final applyDetail = applyDetailAsync.requireValue;
        final projectName = project.projectName.trim().isEmpty
            ? l10n.fundDetailUnknownValue
            : project.projectName.trim();
        final lotteryDate = _resolveLotteryDate(context, project);
        final unitAmount = _resolveUnitAmount(project, applyDetail);
        final resolvedMaximumUnits = _resolveMaximumUnits(applyDetail);
        final maximumAmount = resolvedMaximumUnits * unitAmount;
        _currentMaximumUnits = resolvedMaximumUnits;
        final calculatedTotalAmount = _selectedUnits * unitAmount;
        final totalAmount = _resolveTotalAmount(calculatedTotalAmount);
        final validAmount = _isAmountInAllowedRange(
          units: _selectedUnits,
          unitAmount: unitAmount,
          maximumAmount: maximumAmount,
        );
        final formatter = _currencyFormatter(context);
        final amountText = formatter.format(totalAmount);
        final standbyBalance =
            accountStatisticAsync.asData?.value?.firstLevelAccountTotal ?? 0;
        final standbyShortage = totalAmount > standbyBalance
            ? totalAmount - standbyBalance
            : 0;
        final canPurchaseWithStandbyBalance =
            totalAmount > 0 && standbyBalance >= totalAmount;
        final deadline = DateTime.now().add(const Duration(days: 8));
        final deadlineAt = DateTime(
          deadline.year,
          deadline.month,
          deadline.day,
          23,
          59,
        );
        final documents = applicationDocuments(
          project,
          l10n.fundDetailDocumentPickerItem,
        );
        final reviewed = documents.every(_confirmedDocuments.contains);
        final agreed =
            reviewed &&
            _agreedDocuments != null &&
            _agreedDocuments!.length == documents.toSet().length &&
            documents.every(_agreedDocuments!.contains);
        final showSuccess = _shouldLockSubmittedBackNavigation;
        final liveJapanBank = project.liveJapanBank;
        final notLiveJapanBank = project.notLiveJapanBank;
        final paymentConfirmationBizId = widget.initialSeed?.processId?.trim();
        final latestPaymentConfirmationCreateTime =
            paymentConfirmationBizId == null || paymentConfirmationBizId.isEmpty
            ? null
            : ref
                  .watch(
                    latestWalletPaymentConfirmationProvider(
                      paymentConfirmationBizId,
                    ),
                  )
                  .asData
                  ?.value
                  ?.createTime
                  ?.trim();
        final transferNoticeAccountId =
            formatWalletDepositTransferNoticeAccountId(
              ref.watch(currentAuthUserProvider).valueOrNull,
            );
        final overseasTransferNoticeAccountId =
            formatWalletDepositTransferNoticeAccountId(
              ref.watch(currentAuthUserProvider).valueOrNull,
              preferEnglishName: true,
            );

        return PopScope<void>(
          canPop: _currentStep.isFirst && !_isApplying,
          onPopInvokedWithResult: (bool didPop, void _) {
            if (!didPop &&
                !_isApplying &&
                !_currentStep.isFirst &&
                !_shouldLockSubmittedBackNavigation) {
              _goPreviousOrPop();
            }
          },
          child: Scaffold(
            backgroundColor: _requiresVerifiedApplicationAccess
                ? colors.surface
                : null,
            appBar: AppNavigationBar.standardBack(
              context,
              title: _title(context),
              onBack: showSuccess || _isApplying ? null : _goPreviousOrPop,
            ),
            body: Column(
              children: <Widget>[
                if (_requiresVerifiedApplicationAccess && !showSuccess)
                  FundApplicationProgress(index: _currentStep.index),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: KeyedSubtree(
                      key: ValueKey<FundLotteryApplyStep>(_currentStep),
                      child: switch (_currentStep) {
                        FundLotteryApplyStep.contractDocuments =>
                          FundLotteryApplyDocumentsStep(
                            documents: documents,
                            confirmed: _confirmedDocuments,
                            onOpen: _openDocument,
                            agreed: agreed,
                            onAgreement: reviewed
                                ? (value) => setState(
                                    () => _agreedDocuments = value
                                        ? documents.toSet()
                                        : null,
                                  )
                                : null,
                            onNext: agreed
                                ? () => _goToStep(
                                    FundLotteryApplyStep.amountInput,
                                  )
                                : null,
                          ),
                        FundLotteryApplyStep.amountInput =>
                          FundLotteryApplyAmountStep(
                            project: project,
                            units: _selectedUnits,
                            unitAmount: unitAmount,
                            maximum: resolvedMaximumUnits,
                            controller: _unitsController,
                            onIncrease: _incrementUnits,
                            onDecrease: _decrementUnits,
                            onSelect: _setSelectedUnits,
                            onNext: validAmount && agreed
                                ? () => _goToStep(
                                    FundLotteryApplyStep.confirmApplication,
                                  )
                                : null,
                          ),
                        FundLotteryApplyStep.confirmApplication =>
                          FundLotteryApplyConfirmStep(
                            project: project,
                            units: _selectedUnits,
                            unitAmount: unitAmount,
                            isSubmitting: _isApplying,
                            onApply: agreed && validAmount && !_isApplying
                                ? () => _submitLotteryApply(
                                    project: project,
                                    units: _selectedUnits,
                                    unitAmount: unitAmount,
                                    maximumAmount: maximumAmount,
                                  )
                                : null,
                          ),
                        FundLotteryApplyStep.submitted when showSuccess =>
                          FundApplicationSuccess(
                            firstCome: isFirstComeFund(project),
                            documents: applicationReceiptDocuments(documents),
                            onOpen: _openDocument,
                            onManage: _goToHostFundApplications,
                            onHome: _goHome,
                          ),
                        FundLotteryApplyStep.submitted =>
                          FundLotteryApplySubmittedStep(
                            headline: l10n.lotteryApplyStep4Headline,
                            body: l10n.lotteryApplyStep4Body(projectName),
                            announcementLabel:
                                l10n.lotteryApplyResultAnnouncementDateLabel,
                            announcementValue: lotteryDate,
                            rows: <FundLotterySummaryRow>[
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyFundNameLabel,
                                value: projectName,
                              ),
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyInvestmentAmountLabel,
                                value: amountText,
                              ),
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyStep1UnitCountLabel,
                                value:
                                    '${_selectedUnits.toString()}${l10n.lotteryApplyStep1UnitSuffix}',
                              ),
                              FundLotterySummaryRow(
                                label: l10n.fundListMethodLabel,
                                value: l10n.homeTagLottery,
                              ),
                            ],
                            hintBody: l10n.lotteryApplyStep4HintBody,
                            backHomeLabel: l10n.lotteryApplyBackHomeAction,
                            onBackHome: _goHome,
                            demoResultLabel:
                                l10n.lotteryApplyDemoCheckResultAction,
                            onDemoCheckResult:
                                widget.allowSubmittedResultAdvance
                                ? _goToHostFundApplications
                                : _back,
                          ),
                        FundLotteryApplyStep.selected =>
                          FundLotteryApplySelectedStep(
                            headline: _hasReportedDepositCompleted
                                ? l10n.lotteryApplyDepositReportConfirmedTitle
                                : l10n.lotteryApplyStep5Headline,
                            body: _hasReportedDepositCompleted
                                ? l10n.lotteryApplyDepositReportConfirmedBody
                                : l10n.lotteryApplyStep5Body(projectName),
                            deadlineLabel: l10n.lotteryApplyDeadlineLabel,
                            deadlineValue: _formatDateTime(context, deadlineAt),
                            coolingOffTitle: l10n.lotteryApplyCoolingOffTitle,
                            coolingOffBody: l10n.lotteryApplyCoolingOffBody,
                            liveJapanBank: liveJapanBank,
                            notLiveJapanBank: notLiveJapanBank,
                            depositBankTexts: _buildProjectDepositBankCardTexts(
                              context,
                              transferNoticeAccountId: transferNoticeAccountId,
                              overseasTransferNoticeAccountId:
                                  overseasTransferNoticeAccountId,
                            ),
                            jumpDepositButtonLabel:
                                l10n.lotteryApplyStep1DepositAction,
                            standbyBalanceLabel:
                                l10n.lotteryApplyStandbyBalanceLabel,
                            standbyBalanceValue: formatter.format(
                              standbyBalance,
                            ),
                            standbyPurchaseButtonLabel:
                                l10n.lotteryApplyStandbyPurchaseAction,
                            standbyShortageLabel:
                                l10n.lotteryApplyStandbyShortageLabel,
                            standbyShortageValue: standbyShortage > 0
                                ? formatter.format(standbyShortage)
                                : null,
                            paymentConfirmationCreateTime:
                                latestPaymentConfirmationCreateTime,
                            paymentConfirmationMessage:
                                l10n.walletPaymentConfirmationSentNotice,
                            paymentConfirmationTimeLabel:
                                l10n.walletPaymentConfirmationSentAtLabel,
                            canPurchaseWithStandbyBalance:
                                canPurchaseWithStandbyBalance &&
                                !_isReportingDeposit,
                            isPurchasingWithStandbyBalance:
                                _isPurchasingWithStandbyBalance,
                            onPurchaseWithStandbyBalance: () =>
                                _purchaseWithStandbyBalance(
                                  amount: totalAmount,
                                  amountText: amountText,
                                  projectName: projectName,
                                ),
                            reportDepositButtonLabel:
                                l10n.lotteryApplyReportDepositAction,
                            isReportingDeposit: _isReportingDeposit,
                            isReportCompleted: _hasReportedDepositCompleted,
                            onReportDeposit: () =>
                                _reportDepositCompleted(amount: totalAmount),
                            onJumpDeposit: () =>
                                context.push('/wallet/deposit'),
                            laterButtonLabel:
                                l10n.lotteryApplyLaterDepositAction,
                            onLaterDeposit: _goHome,
                            reportCompletedBackButtonLabel:
                                l10n.lotteryApplyDepositReportBackAction,
                            onReportCompletedBack: _back,
                          ),
                        FundLotteryApplyStep.depositCompleted =>
                          FundLotteryApplyCompletedStep(
                            headline: l10n.lotteryApplyStep6Headline,
                            body: l10n.lotteryApplyStep6Body,
                            receiptLabel: l10n.lotteryApplyReceiptLabel,
                            receiptValue: projectName,
                            backHomeLabel: l10n.lotteryApplyBackHomeAction,
                            onBackHome: _goHome,
                          ),
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FlowLoadingScaffold extends StatelessWidget {
  const _FlowLoadingScaffold({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      appBar: AppNavigationBar(
        title: title,
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          onTap: onBack,
          backgroundColor: colors.surface.withValues(alpha: 0),
          foregroundColor: colors.textPrimary,
        ),
      ),
      body: const Center(child: AppLoadingIndicator()),
    );
  }
}

ProjectDepositBankCardTexts _buildProjectDepositBankCardTexts(
  BuildContext context, {
  required String transferNoticeAccountId,
  required String overseasTransferNoticeAccountId,
}) {
  final l10n = context.l10n;
  return ProjectDepositBankCardTexts(
    domesticTitle: l10n.walletProjectDepositAccountTitle,
    overseasTitle: l10n.walletProjectOverseasDepositAccountTitle,
    domesticSegmentLabel: l10n.walletProjectDomesticDepositSegment,
    overseasSegmentLabel: l10n.walletProjectOverseasDepositSegment,
    copyLabel: l10n.lotteryApplyCopyAction,
    copyDoneMessage: l10n.lotteryApplyCopyDoneToast,
    bankInfoSectionTitle: l10n.walletProjectDepositBankInfoSection,
    recipientInfoSectionTitle: l10n.walletProjectDepositRecipientInfoSection,
    bankNameLabel: l10n.walletBankNameLabel,
    swiftCodeLabel: l10n.walletProjectDepositSwiftCodeLabel,
    branchNameLabel: l10n.walletBranchNameLabel,
    branchAddressLabel: l10n.walletProjectDepositBranchAddressLabel,
    bankCountryLabel: l10n.walletBankSettingsBankCountryLabel,
    accountNumberLabel: l10n.walletAccountNumberLabel,
    accountHolderLabel: l10n.walletAccountHolderLabel,
    accountHolderAddressLabel:
        l10n.walletProjectDepositAccountHolderAddressLabel,
    transferNotice: l10n.walletDepositTransferNotice(transferNoticeAccountId),
    transferName: transferNoticeAccountId,
    overseasTransferNotice: l10n.walletDepositTransferNotice(
      overseasTransferNoticeAccountId,
    ),
    overseasTransferName: overseasTransferNoticeAccountId,
    transferNameCopyButtonLabel: l10n.walletDepositTransferNameCopyAction,
  );
}

class _FlowErrorScaffold extends StatelessWidget {
  const _FlowErrorScaffold({
    required this.title,
    required this.body,
    required this.retryLabel,
    required this.onRetry,
    required this.onBack,
  });

  final String title;
  final String body;
  final String retryLabel;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    return Scaffold(
      appBar: AppNavigationBar(
        title: title,
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          onTap: onBack,
          backgroundColor: colors.surface.withValues(alpha: 0),
          foregroundColor: colors.textPrimary,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                body,
                textAlign: TextAlign.center,
                style: appText.bodyMuted.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: onRetry, child: Text(retryLabel)),
              const SizedBox(height: UiTokens.spacing4),
              TextButton(
                onPressed: onBack,
                child: Text(context.l10n.commonBack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
