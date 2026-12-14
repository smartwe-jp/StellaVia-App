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
    this.initialStep = FundLotteryApplyStep.amountInput,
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
  static const int _mockStandbyBalance = 650000;

  late final TextEditingController _unitsController;

  late FundLotteryApplyStep _currentStep;
  int _selectedUnits = _minimumUnits;
  int _currentMaximumUnits = _defaultMaxMultiplier;
  bool _isSyncingUnitsController = false;
  final Set<int> _checkedDocuments = <int>{};
  final Set<int> _openedDocuments = <int>{};
  bool _agreedToApply = false;
  bool _isApplying = false;
  bool _showingRejection = false;
  bool _isReportingDeposit = false;
  bool _isPurchasingWithStandbyBalance = false;
  bool _hasReportedDepositCompleted = false;
  bool _blocksBackOnSubmittedStep = false;

  @override
  void initState() {
    super.initState();
    _currentStep = widget.initialStep;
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
    setState(() {
      _currentStep = step;
    });
  }

  void _goNextStep() {
    final next = _currentStep.next;
    if (next == null) {
      return;
    }
    _goToStep(next);
  }

  void _goPreviousOrPop() {
    final previous = _currentStep.previous;
    if (previous == null || previous.index < widget.initialStep.index) {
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
        title: l10n.lotteryApplyFlowTitle,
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

  bool _canProceedStep2(int requiredCount) =>
      _checkedDocuments.length == requiredCount;

  NumberFormat _currencyFormatter(BuildContext context) {
    return NumberFormat.currency(
      locale: Localizations.localeOf(context).toLanguageTag(),
      symbol: '¥',
      decimalDigits: 0,
    );
  }

  String _formatCurrency(BuildContext context, int value) {
    return _currencyFormatter(context).format(value);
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

  double _resolveYield(FundProject project) {
    if ((project.expectedDistributionRatioMax ?? 0) > 0) {
      return project.expectedDistributionRatioMax!;
    }
    if ((project.expectedDistributionRatioMin ?? 0) > 0) {
      return project.expectedDistributionRatioMin!;
    }
    return 8.5;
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

  bool _canProceedStep1({
    required int units,
    required int unitAmount,
    required int maximumAmount,
  }) {
    return _isAmountInAllowedRange(
      units: units,
      unitAmount: unitAmount,
      maximumAmount: maximumAmount,
    );
  }

  String _buildAmountLabel(
    BuildContext context, {
    required int unitAmount,
    required int maximumUnits,
  }) {
    return context.l10n.lotteryApplyStep1AmountLabelWithRules(
      _formatCurrency(context, unitAmount),
      '${maximumUnits.toString()}${context.l10n.lotteryApplyStep1UnitSuffix}',
    );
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
    if (_isApplying) {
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
      _goNextStep();
    } catch (error) {
      if (!mounted) {
        return;
      }
      if (_isIdentityVerificationError(error)) {
        if (verified?.kind == VerificationEntryKind.personal &&
            ref.read(appEnvironmentProvider).allowsTestFundIdentityError) {
          _showToast(_identityVerificationBypassNotice);
          _blocksBackOnSubmittedStep = true;
          _goNextStep();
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

  List<FundLotteryDocumentGroup> _buildRequiredDocuments(
    BuildContext context,
    FundProject project,
  ) {
    var selectionIndex = 0;
    return project.pdfDocuments
        .map((FundProjectPdfDocument document) {
          final groupTitle = _documentGroupTitle(context, document);
          final items = _availablePdfUrls(document)
              .asMap()
              .entries
              .map((MapEntry<int, FundProjectPdfUrl> entry) {
                final currentSelectionIndex = selectionIndex++;
                final itemTitle = _documentLinkTitle(
                  context,
                  entry.value,
                  entry.key,
                );
                final item = FundLotteryDocumentItem(
                  selectionIndex: currentSelectionIndex,
                  title: itemTitle,
                  subtitle:
                      _formatDocumentCreatedAt(context, entry.value) ??
                      context.l10n.fundDetailDocumentReady,
                  onOpen: () {
                    if (mounted) {
                      setState(() {
                        _openedDocuments.add(currentSelectionIndex);
                      });
                    }
                    _openPdfDocument(
                      context,
                      groupTitle: groupTitle,
                      linkTitle: itemTitle,
                      item: entry.value,
                    );
                  },
                );
                return item;
              })
              .toList(growable: false);
          return FundLotteryDocumentGroup(title: groupTitle, items: items);
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final loading = _FlowLoadingScaffold(
      title: l10n.lotteryApplyFlowTitle,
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
          title: l10n.lotteryApplyFlowTitle,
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
        title: l10n.lotteryApplyFlowTitle,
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
            title: l10n.lotteryApplyFlowTitle,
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
        final canProceedStep1 = _canProceedStep1(
          units: _selectedUnits,
          unitAmount: unitAmount,
          maximumAmount: maximumAmount,
        );
        final exceededMaximum = calculatedTotalAmount > maximumAmount;
        final estimatedDistribution =
            (totalAmount * _resolveYield(project) / 100).round();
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
        final requiredDocuments = _buildRequiredDocuments(context, project);
        final requiredDocumentCount = requiredDocuments.fold<int>(
          0,
          (int total, FundLotteryDocumentGroup group) =>
              total + group.items.length,
        );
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
          canPop: _currentStep.isFirst,
          onPopInvokedWithResult: (bool didPop, void _) {
            if (!didPop &&
                !_currentStep.isFirst &&
                !_shouldLockSubmittedBackNavigation) {
              _goPreviousOrPop();
            }
          },
          child: Scaffold(
            appBar: AppNavigationBar(
              title: l10n.lotteryApplyFlowTitle,
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              leading: _shouldLockSubmittedBackNavigation
                  ? null
                  : SizedBox.square(
                      dimension: 32,
                      child: Material(
                        type: MaterialType.transparency,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: _goPreviousOrPop,
                          child: Icon(
                            Icons.arrow_back_rounded,
                            size: 20,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                    ),
            ),
            body: Column(
              children: <Widget>[
                AppStepProgressBar(
                  stepCount: FundLotteryApplyStep.values.length,
                  currentStep: _currentStep.index,
                  pendingColor: colors.border,
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: KeyedSubtree(
                      key: ValueKey<FundLotteryApplyStep>(_currentStep),
                      child: switch (_currentStep) {
                        FundLotteryApplyStep.amountInput =>
                          FundLotteryApplyAmountStep(
                            title: l10n.lotteryApplyStep1Title,
                            balanceLabel: l10n.lotteryApplyStep1BalanceLabel,
                            balanceValue: _formatCurrency(
                              context,
                              _mockStandbyBalance,
                            ),
                            depositActionLabel:
                                l10n.lotteryApplyStep1DepositAction,
                            investmentAmountLabel: _buildAmountLabel(
                              context,
                              unitAmount: unitAmount,
                              maximumUnits: resolvedMaximumUnits,
                            ),
                            unitPriceLabel:
                                l10n.lotteryApplyStep1UnitPriceLabel,
                            unitPriceValue: _formatCurrency(
                              context,
                              unitAmount,
                            ),
                            unitCountLabel:
                                l10n.lotteryApplyStep1UnitCountLabel,
                            unitCountController: _unitsController,
                            onDecreaseUnits: _decrementUnits,
                            onIncreaseUnits: _incrementUnits,
                            unitSuffix: l10n.lotteryApplyStep1UnitSuffix,
                            totalAmountLabel:
                                l10n.lotteryApplyStep1TotalAmountLabel,
                            totalAmountValue: amountText,
                            onDepositTap: () =>
                                _showToast(l10n.myPageDepositComingSoon),
                            showBalanceWarning:
                                totalAmount > 0 && exceededMaximum,
                            balanceWarningTitle:
                                l10n.lotteryApplyStep1MaximumWarningTitle,
                            balanceWarningBody:
                                l10n.lotteryApplyStep1MaximumWarningBody,
                            balanceWarningActionLabel: null,
                            onBalanceWarningActionTap: null,
                            estimatedDistributionLabel: l10n
                                .lotteryApplyStep1EstimatedDistributionLabel,
                            estimatedDistributionAmount: formatter.format(
                              estimatedDistribution,
                            ),
                            estimatedDistributionSuffix: l10n
                                .lotteryApplyStep1EstimatedDistributionSuffix,
                            nextButtonLabel: l10n.lotteryApplyStep1NextAction,
                            onNext: canProceedStep1 ? _goNextStep : null,
                          ),
                        FundLotteryApplyStep.contractDocuments =>
                          FundLotteryApplyDocumentsStep(
                            title: l10n.lotteryApplyStep2Title,
                            description: l10n.lotteryApplyStep2Description,
                            documentGroups: requiredDocuments,
                            checkedIndexes: _checkedDocuments,
                            openedIndexes: _openedDocuments,
                            onToggleDocument: (int index) {
                              if (!_openedDocuments.contains(index)) {
                                _showToast(
                                  l10n.lotteryApplyStep2OpenDocumentFirstNotice,
                                );
                                return;
                              }
                              setState(() {
                                if (_checkedDocuments.contains(index)) {
                                  _checkedDocuments.remove(index);
                                } else {
                                  _checkedDocuments.add(index);
                                }
                              });
                            },
                            infoBody: l10n.lotteryApplyStep2InfoBody,
                            nextButtonLabel: l10n.lotteryApplyStep2NextAction,
                            onNext: _canProceedStep2(requiredDocumentCount)
                                ? _goNextStep
                                : null,
                          ),
                        FundLotteryApplyStep.confirmApplication =>
                          FundLotteryApplyConfirmStep(
                            title: l10n.lotteryApplyStep3Title,
                            rows: <FundLotterySummaryRow>[
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyFundNameLabel,
                                value: projectName,
                              ),
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyInvestmentAmountLabel,
                                value: amountText,
                              ),
                              // FundLotterySummaryRow(
                              //   label: l10n.fundDetailEstimatedYieldAnnualLabel,
                              //   value:
                              //       '${l10n.lotteryApplyAnnualYieldPrefix} $yieldValue',
                              // ),
                              FundLotterySummaryRow(
                                label: l10n.fundListMethodLabel,
                                value: l10n.homeTagLottery,
                              ),
                              FundLotterySummaryRow(
                                label: l10n.lotteryApplyStep1UnitCountLabel,
                                value:
                                    '${_selectedUnits.toString()}${l10n.lotteryApplyStep1UnitSuffix}',
                              ),
                              // FundLotterySummaryRow(
                              //   label: l10n.fundDetailLotteryDateLabel,
                              //   value: lotteryDate,
                              // ),
                            ],
                            noticeTitle: l10n.lotteryApplyNoticeTitle,
                            noticeBody: l10n.lotteryApplyNoticeBody,
                            agreementLabel: l10n.lotteryApplyAgreementLabel,
                            agreed: _agreedToApply,
                            onAgreementChanged: (bool value) {
                              setState(() {
                                _agreedToApply = value;
                              });
                            },
                            highlightValue: l10n.homeTagLottery,
                            applyButtonLabel: l10n.lotteryApplySubmitAction,
                            isSubmitting: _isApplying,
                            onApply: _agreedToApply && !_isApplying
                                ? () => _submitLotteryApply(
                                    project: project,
                                    units: _selectedUnits,
                                    unitAmount: unitAmount,
                                    maximumAmount: maximumAmount,
                                  )
                                : null,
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

List<FundProjectPdfUrl> _availablePdfUrls(FundProjectPdfDocument document) {
  final list = <FundProjectPdfUrl>[];
  for (final item in document.urls) {
    final url = item.url?.trim();
    if (url != null && url.isNotEmpty) {
      list.add(item);
    }
  }
  return List<FundProjectPdfUrl>.unmodifiable(list);
}

String _documentGroupTitle(
  BuildContext context,
  FundProjectPdfDocument document,
) {
  final title = document.description?.trim();
  if (title != null && title.isNotEmpty) {
    return title;
  }
  return context.l10n.fundDetailDocumentsTitle;
}

String _documentLinkTitle(
  BuildContext context,
  FundProjectPdfUrl item,
  int index,
) {
  final name = item.name?.trim();
  if (name != null && name.isNotEmpty) {
    return name;
  }
  return context.l10n.fundDetailDocumentPickerItem(index + 1);
}

String? _formatDocumentCreatedAt(BuildContext context, FundProjectPdfUrl item) {
  final raw = item.createTime?.trim();
  if (raw == null || raw.isEmpty) {
    return null;
  }
  final parsed = DateTime.tryParse(raw);
  if (parsed == null) {
    return raw;
  }
  final formatter = DateFormat.yMd(
    Localizations.localeOf(context).toLanguageTag(),
  ).add_Hm();
  return formatter.format(parsed.toLocal());
}

void _openPdfDocument(
  BuildContext context, {
  required String groupTitle,
  required String linkTitle,
  required FundProjectPdfUrl item,
}) {
  final selectedUrl = item.url?.trim();
  if (selectedUrl == null || selectedUrl.isEmpty) {
    return;
  }
  final l10n = context.l10n;
  final viewerTexts = AppPdfViewerTexts(
    pageTitle: l10n.pdfViewerPageTitle,
    openExternalTooltip: l10n.pdfViewerOpenExternalTooltip,
    openExternalLabel: l10n.pdfViewerOpenExternalLabel,
    loadingLabel: l10n.pdfViewerLoadingLabel,
    loadFailedLabel: l10n.pdfViewerLoadFailedLabel,
    retryLabel: l10n.fundListRetry,
    invalidUrlNotice: l10n.pdfViewerInvalidUrlNotice,
    openExternalFailedNotice: l10n.pdfViewerOpenExternalFailedNotice,
  );
  openAppPdfViewer(
    context,
    url: selectedUrl,
    title: linkTitle.isNotEmpty ? linkTitle : groupTitle,
    texts: viewerTexts,
  );
}
