import '../widgets/secondary_market_sell_entry.dart';
import 'dart:io';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/support/app_request_error_message_resolver.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/support/identity_auth_guard.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../domain/entities/mypage_models.dart';
import '../providers/mypage_providers.dart';
import '../support/mypage_hiwari_card_display.dart';
import '../support/mypage_section_support.dart';
import '../widgets/my_page_hiwari_info_card.dart';
import '../widgets/mypage_active_fund_detail_sections.dart';

class MyPageActiveFundDetailPage extends ConsumerStatefulWidget {
  const MyPageActiveFundDetailPage({
    super.key,
    required this.projectId,
    this.initialSeed,
  });

  final String projectId;
  final MyPageActiveFundDetailSeed? initialSeed;

  @override
  ConsumerState<MyPageActiveFundDetailPage> createState() =>
      _MyPageActiveFundDetailState();
}

class _MyPageActiveFundDetailState
    extends ConsumerState<MyPageActiveFundDetailPage> {
  String? _loadingReportId;

  @override
  Widget build(BuildContext context) {
    final projectId = widget.projectId;
    final initialSeed = widget.initialSeed;
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final formatter = NumberFormat.currency(
      locale: localeTag,
      symbol: '¥',
      decimalDigits: 0,
    );

    final benefitAsync = ref.watch(myPageProjectBenefitProvider(projectId));
    final project = ref.watch(holdingProjectProvider(projectId));
    final fallbackRecords = ref
        .watch(myPageInvestmentListProvider)
        .asData
        ?.value;
    final records = _matchingInvestmentRecords(
      projectId,
      fallbackRecords ?? const <MyPageInvestmentRecord>[],
    );
    final summary = _ActiveFundSummary.fromData(
      records,
      initialSeed: initialSeed,
    );
    final latestRecord = _latestInvestmentRecord(records);
    final seed = initialSeed?.projectId == projectId ? initialSeed : null;
    final selectedRecord = seed?.processId == null
        ? latestRecord
        : records
              .where((record) => record.processId == seed!.processId)
              .firstOrNull;
    final dates = resolveMyPageOperationDates(
      beginDate:
          selectedRecord?.beginDate ??
          seed?.beginDate ??
          latestRecord?.beginDate,
      endDate:
          selectedRecord?.endDate ?? seed?.endDate ?? latestRecord?.endDate,
      project: project,
    );
    final operationPeriod = formatMyPageActiveFundPeriod(context, dates);
    final investorSummary = buildActiveFundInvestorSummaryData(
      l10n,
      record: latestRecord,
      fallbackInvestorCode: summary.investorCode,
      fallbackEarningRatio: summary.earningRatio,
    );
    final hiwariDisplay = buildMyPageHiwariCardDisplayData(
      l10n,
      records
          .expand((MyPageInvestmentRecord record) => record.hiwariJobs)
          .toList(growable: false),
      operationStart: dates.start,
    );
    final sellingUnits = _subtractCounts(
      summary.investNum,
      summary.investNumRemaining,
    );
    final benefitData = benefitAsync.asData?.value;
    final projectName = benefitData?.projectName?.trim().isNotEmpty == true
        ? benefitData!.projectName!.trim()
        : summary.projectName.isNotEmpty
        ? summary.projectName
        : projectId;
    final statusLabel = resolveMyPageActiveFundStatusLabel(
      l10n,
      summary.projectStatus,
      investNumValid: summary.investNumValid,
    );
    //final canShowResale = summary.projectStatus == 4;

    return Scaffold(
      appBar: AppNavigationBar(
        title: l10n.myPageActiveFundDetailTitle,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          onTap: () => context.pop(),
        ),
      ),

      body: RefreshIndicator(
        onRefresh: () => _refresh(ref, projectId: projectId),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: <Widget>[
            ActiveFundOverviewHeroCard(
              title: projectName,
              onTitleTap: () => context.push('/funds/$projectId'),
              titleColor: colors.primary,
              statusLabel: statusLabel,
              statusBackgroundColor:
                  resolveMyPageActiveFundStatusBackgroundColor(
                    context,
                    summary.projectStatus,
                    investNumValid: summary.investNumValid,
                  ),
              statusForegroundColor:
                  resolveMyPageActiveFundStatusForegroundColor(
                    context,
                    summary.projectStatus,
                    investNumValid: summary.investNumValid,
                  ),
              totalBenefitLabel: l10n.myPageAccumulatedDistributionLabel,
              totalBenefitValue: formatCurrency(summary.earnings, formatter),
              primaryMetrics: <ActiveFundOverviewMetricData>[
                ActiveFundOverviewMetricData(
                  label: l10n.myPageInvestmentAmountLabel,
                  value: formatCurrency(summary.investMoney, formatter),
                ),
              ],
              secondaryMetrics: <ActiveFundOverviewMetricData>[
                ActiveFundOverviewMetricData(
                  label: l10n.myPageActiveFundInvestUnitsLabel,
                  value: _formatCount(summary.investNum),
                ),
                // ActiveFundOverviewMetricData(
                //   label: l10n.myPageActiveFundSellingUnitsLabel,
                //   value: _formatCount(sellingUnits),
                // ),
                ActiveFundOverviewMetricData(
                  label: l10n.myPageActiveFundRemainingUnitsLabel,
                  value: _formatCount(summary.investNumValid),
                ),
                ActiveFundOverviewMetricData(
                  label: l10n.myPageResaleAvailableUnitsLabel,
                  value: _formatCount(summary.investNumRemaining),
                ),
              ],
              periodLabel: l10n.fundListPeriodLabel,
              periodValue: operationPeriod ?? l10n.myPageResultAnnouncementTbd,
              investorCode: investorSummary.investorCode,
              returnText: investorSummary.returnText,
            ),
            if (initialSeed?.processId?.isNotEmpty == true) ...<Widget>[
              const SizedBox(height: 14),
              AppCard(
                child: ListTile(
                  title: Text(l10n.secondaryMarketActiveSalesEntry),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await context.push(
                      Uri(
                        path: '/profile/my/secondary-market/active-sales',
                        queryParameters: {
                          'projectId': projectId,
                          'processId': initialSeed!.processId!,
                        },
                      ).toString(),
                    );
                    if (context.mounted) {
                      await _refresh(ref, projectId: projectId);
                    }
                  },
                ),
              ),
            ],
            if (hiwariDisplay.isNotEmpty) ...<Widget>[
              const SizedBox(height: 14),
              MyPageHiwariInfoCard(data: hiwariDisplay),
            ],
            // const SizedBox(height: 14),
            // ActiveFundInfoCard(
            //   title: l10n.myPageActiveFundMetaTitle,
            //   rows: <ActiveFundInfoRowData>[
            //     ActiveFundInfoRowData(
            //       label: l10n.myPageActiveFundProcessIdLabel,
            //       value: summary.processId ?? '--',
            //     ),
            //     ActiveFundInfoRowData(
            //       label: l10n.myPageActiveFundInvestorCodeLabel,
            //       value: summary.investorCode ?? '--',
            //       emphasized: true,
            //     ),
            //     ActiveFundInfoRowData(
            //       label: l10n.myPageActiveFundAppliedAtLabel,
            //       value:
            //           formatDateTimeOrNull(summary.createTime) ??
            //           l10n.myPageResultAnnouncementTbd,
            //     ),
            //     ActiveFundInfoRowData(
            //       label: l10n.myPageActiveFundWithdrawnAtLabel,
            //       value:
            //           formatDateTimeOrNull(summary.withdrawalTime) ??
            //           l10n.myPageResultAnnouncementTbd,
            //     ),
            //   ],
            // ),
            const SizedBox(height: 14),

            Text(
              l10n.myPageActiveFundBenefitHistoryTitle,
              style: appText.sectionTitle,
            ),
            const SizedBox(height: 8),
            benefitAsync.when(
              data: (benefit) {
                final details = [...benefit.details]
                  ..sort((a, b) => (b.seq ?? 0).compareTo(a.seq ?? 0));
                if (details.isEmpty) {
                  return _StateCard(
                    message: l10n.myPageActiveFundBenefitEmptyState,
                  );
                }
                return Column(
                  children: details
                      .map(
                        (detail) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: ActiveFundBenefitHistoryCard(
                            title: _resolveBenefitCardTitle(
                              l10n,
                              detail,
                              localeTag: localeTag,
                            ),
                            benefitLabel:
                                l10n.myPageActiveFundBenefitAmountLabel,
                            benefitValue: formatCurrency(
                              detail.benefit,
                              formatter,
                            ),
                            taxLabel: l10n.myPageActiveFundTaxLabel,
                            taxValue: formatCurrency(detail.tax, formatter),
                            netLabel: l10n.myPageActiveFundNetBenefitLabel,
                            netValue: formatCurrency(
                              _resolveNetBenefit(detail),
                              formatter,
                            ),
                            footnote: detail.remark,
                            action: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                OutlinedButton(
                                  onPressed:
                                      _loadingReportId == null &&
                                          detail.id != null &&
                                          detail.id!.trim().isNotEmpty
                                      ? () => _openBenefitReport(detail.id!)
                                      : null,
                                  style: _detailOutlineButtonStyle(
                                    context,
                                    borderColor: colors.infoForeground,
                                    foregroundColor: colors.infoForeground,
                                  ),
                                  child: IndexedStack(
                                    alignment: Alignment.center,
                                    index:
                                        detail.id != null &&
                                            detail.id == _loadingReportId
                                        ? 1
                                        : 0,
                                    children: [
                                      Text(l10n.myPageActiveFundReportAction),
                                      if (detail.id != null &&
                                          detail.id == _loadingReportId)
                                        SizedBox.square(
                                          dimension: 16,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            semanticsLabel:
                                                l10n.pdfViewerLoadingLabel,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                if (detail.withdrawalTime == null)
                                  OutlinedButton(
                                    onPressed:
                                        detail.withdrawalTime == null &&
                                            detail.id != null &&
                                            detail.id!.trim().isNotEmpty
                                        ? () => _confirmBenefitWithdrawal(
                                            context,
                                            ref,
                                            projectId: projectId,
                                            benefitId: detail.id!,
                                          )
                                        : null,
                                    style: _detailOutlineButtonStyle(
                                      context,
                                      borderColor: colors.primary,
                                      foregroundColor: colors.primary,
                                    ),
                                    child: Text(
                                      detail.withdrawalTime == null
                                          ? l10n.myPageActiveFundWithdrawAction
                                          : l10n.myPageActiveFundWithdrawDone,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      )
                      .toList(growable: false),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: CircularProgressIndicator.adaptive()),
              ),
              error: (_, __) => _StateCard(
                message: l10n.myPageActiveFundBenefitLoadError,
                actionLabel: l10n.fundListRetry,
                onActionTap: () =>
                    ref.invalidate(myPageProjectBenefitProvider(projectId)),
              ),
            ),
            if (summary.projectStatus == 4) ...[
              const SizedBox(height: 16),
              SecondaryMarketSellEntry(
                record: initialSeed?.projectId == projectId
                    ? initialSeed
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _openBenefitReport(String benefitId) async {
    if (_loadingReportId != null) return;
    setState(() => _loadingReportId = benefitId);
    final l10n = context.l10n;
    try {
      final pdfBytes =
          (await ref
                  .read(downloadMyPageBenefitReportUseCaseProvider)
                  .call(benefitId: benefitId))
              .toList(growable: false);
      if (!mounted) {
        return;
      }
      if (pdfBytes.isEmpty) {
        AppNotice.show(
          context,
          message: l10n.myPageActiveFundReportUnavailableNotice,
        );
        return;
      }

      final tempDir = await Directory.systemTemp.createTemp(
        'fundex_benefit_report_',
      );
      final file = File('${tempDir.path}/benefit_report.pdf');
      await file.writeAsBytes(pdfBytes, flush: true);
      if (!mounted) {
        return;
      }

      final viewerTexts = AppPdfViewerTexts(
        pageTitle: l10n.pdfViewerPageTitle,
        openExternalTooltip: l10n.pdfViewerOpenExternalTooltip,
        openExternalLabel: l10n.pdfViewerOpenExternalLabel,
        shareTooltip: l10n.pdfViewerShareTooltip,
        shareLabel: l10n.pdfViewerShareLabel,
        loadingLabel: l10n.pdfViewerLoadingLabel,
        loadFailedLabel: l10n.pdfViewerLoadFailedLabel,
        retryLabel: l10n.fundListRetry,
        invalidUrlNotice: l10n.pdfViewerInvalidUrlNotice,
        openExternalFailedNotice: l10n.pdfViewerOpenExternalFailedNotice,
        shareFailedNotice: l10n.pdfViewerShareFailedNotice,
      );
      await openAppPdfViewerFile(
        context,
        filePath: file.path,
        title: l10n.myPageActiveFundReportTitle,
        texts: viewerTexts,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: resolveAppRequestErrorMessage(
          error,
          l10n.myPageActiveFundReportUnavailableNotice,
        ),
      );
    } finally {
      if (mounted) setState(() => _loadingReportId = null);
    }
  }
}

Future<void> _refresh(WidgetRef ref, {required String projectId}) async {
  ref.invalidate(fundProjectDetailProvider(projectId));
  ref.invalidate(myPageInvestmentListProvider);
  ref.invalidate(myPageProjectBenefitProvider(projectId));
  await Future.wait<void>(<Future<void>>[
    ref.refresh(myPageInvestmentListProvider.future).then((_) {}),
    ref.refresh(myPageProjectBenefitProvider(projectId).future).then((_) {}),
  ]);
}

Future<void> _confirmBenefitWithdrawal(
  BuildContext context,
  WidgetRef ref, {
  required String projectId,
  required String benefitId,
}) async {
  final shouldSubmit = await AppDialogs.showAdaptiveAlert<bool>(
    context: context,
    title: context.l10n.myPageActiveFundWithdrawConfirmTitle,
    message: context.l10n.myPageActiveFundWithdrawConfirmBody,
    actions: <AppDialogAction<bool>>[
      AppDialogAction<bool>(
        label: context.l10n.walletBankSettingsCancelAction,
        value: false,
      ),
      AppDialogAction<bool>(
        label: context.l10n.myPageActiveFundWithdrawConfirmAction,
        value: true,
        isDestructive: true,
      ),
    ],
  );
  if (shouldSubmit != true || !context.mounted) {
    return;
  }

  final allowed = await ensureRealPersonVerifiedAndAuthorizeSensitiveAction(
    context,
    ref,
    faceVerificationTitle:
        context.l10n.walletWithdrawRequiresFaceVerificationTitle,
    faceVerificationMessage:
        context.l10n.walletWithdrawRequiresFaceVerificationMessage,
  );
  if (!context.mounted || !allowed) {
    return;
  }

  try {
    await ref
        .read(submitMyPageBenefitWithdrawalUseCaseProvider)
        .call(benefitId: benefitId);
    if (!context.mounted) {
      return;
    }
    AppNotice.show(
      context,
      message: context.l10n.myPageActiveFundWithdrawSuccess,
    );
    await _refresh(ref, projectId: projectId);
  } catch (error) {
    if (!context.mounted) {
      return;
    }
    AppNotice.show(
      context,
      message: resolveAppRequestErrorMessage(
        error,
        context.l10n.myPageActiveFundWithdrawFailure,
      ),
    );
  }
}

List<MyPageInvestmentRecord> _matchingInvestmentRecords(
  String projectId,
  List<MyPageInvestmentRecord> source,
) {
  final normalizedProjectId = projectId.trim();
  return source
      .where((record) => record.projectId.trim() == normalizedProjectId)
      .toList(growable: false);
}

MyPageInvestmentRecord? _latestInvestmentRecord(
  List<MyPageInvestmentRecord> records,
) {
  if (records.isEmpty) {
    return null;
  }
  final sorted = [...records]
    ..sort((a, b) => compareByDateDesc(a.createTime, b.createTime));
  return sorted.first;
}

String _formatCount(num? value) {
  if (value == null) {
    return '--';
  }
  return NumberFormat.decimalPattern().format(value);
}

num? _subtractCounts(num? total, num? remaining) {
  if (total == null || remaining == null) {
    return null;
  }
  final value = total - remaining;
  return value < 0 ? 0 : value;
}

num? _resolveNetBenefit(MyPageBenefitDetail detail) {
  if (detail.benefit == null && detail.tax == null) {
    return null;
  }
  return (detail.benefit ?? 0) - (detail.tax ?? 0);
}

String _resolveBenefitCardTitle(
  AppLocalizations l10n,
  MyPageBenefitDetail detail, {
  required String localeTag,
}) {
  final start = formatDateOrNull(detail.benefitPeriodStartDate);
  final end = formatDateOrNull(detail.benefitPeriodEndDate);
  if (start != null && end != null) {
    return l10n.myPageActiveFundBenefitPeriodRange(start, end);
  }
  if (detail.seq != null) {
    return l10n.myPageActiveFundBenefitSeq(detail.seq!);
  }
  final create = parseApiDate(detail.createTime);
  if (create != null) {
    return DateFormat('yyyy/MM/dd', localeTag).format(create);
  }
  return l10n.myPageActiveFundBenefitHistoryTitle;
}

ButtonStyle _detailOutlineButtonStyle(
  BuildContext context, {
  required Color borderColor,
  required Color foregroundColor,
}) {
  final appText = Theme.of(context).appTextTheme;
  return OutlinedButton.styleFrom(
    foregroundColor: foregroundColor,
    side: BorderSide(color: borderColor, width: 1.4),
    visualDensity: const VisualDensity(horizontal: -2, vertical: -3),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    minimumSize: const Size(0, 0),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    textStyle: appText.chip,
  );
}

class _StateCard extends StatelessWidget {
  const _StateCard({required this.message, this.actionLabel, this.onActionTap});

  final String message;
  final String? actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(UiTokens.radius16),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: <Widget>[
            Text(
              message,
              textAlign: TextAlign.center,
              style: appText.bodyMuted.copyWith(color: colors.textSecondary),
            ),
            if (actionLabel != null && onActionTap != null) ...<Widget>[
              const SizedBox(height: 8),
              OutlinedButton(onPressed: onActionTap, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ActiveFundSummary {
  const _ActiveFundSummary({
    required this.projectName,
    required this.projectStatus,
    required this.processId,
    required this.investorCode,
    required this.earningRatio,
    required this.createTime,
    required this.withdrawalTime,
    required this.investMoney,
    required this.earnings,
    required this.investNum,
    required this.investNumValid,
    required this.investNumRemaining,
  });

  final String projectName;
  final int? projectStatus;
  final String? processId;
  final String? investorCode;
  final double? earningRatio;
  final String? createTime;
  final String? withdrawalTime;
  final num? investMoney;
  final num? earnings;
  final int? investNum;
  final int? investNumValid;
  final int? investNumRemaining;

  factory _ActiveFundSummary.fromData(
    List<MyPageInvestmentRecord> records, {
    required MyPageActiveFundDetailSeed? initialSeed,
  }) {
    final seed = initialSeed;

    if (records.isEmpty) {
      if (seed != null) {
        return _ActiveFundSummary.fromSeed(seed);
      }
      return const _ActiveFundSummary(
        projectName: '',
        projectStatus: null,
        processId: null,
        investorCode: null,
        earningRatio: null,
        createTime: null,
        withdrawalTime: null,
        investMoney: null,
        earnings: null,
        investNum: null,
        investNumValid: null,
        investNumRemaining: null,
      );
    }

    final sorted = [...records]
      ..sort((a, b) => compareByDateDesc(a.createTime, b.createTime));
    final latest = sorted.first;
    if (seed != null) {
      return _ActiveFundSummary.fromSeed(
        seed,
        processId: latest.processId,
        investorCode: latest.investorCode,
        createTime: latest.createTime,
        withdrawalTime: latest.withdrawalTime,
      );
    }

    return _ActiveFundSummary(
      projectName: latest.projectName,
      projectStatus: latest.projectStatus,
      processId: latest.processId,
      investorCode: latest.investorCode,
      earningRatio: latest.earningRadio,
      createTime: latest.createTime,
      withdrawalTime: latest.withdrawalTime,
      investMoney: null,
      earnings: null,
      investNum: null,
      investNumValid: null,
      investNumRemaining: null,
    );
  }

  factory _ActiveFundSummary.fromSeed(
    MyPageActiveFundDetailSeed seed, {
    String? processId,
    String? investorCode,
    String? createTime,
    String? withdrawalTime,
  }) {
    return _ActiveFundSummary(
      projectName: seed.projectName,
      projectStatus: seed.projectStatus,
      processId: processId ?? seed.processId,
      investorCode: investorCode ?? seed.investorCode,
      earningRatio: seed.earningRatio,
      createTime: createTime ?? seed.createTime,
      withdrawalTime: withdrawalTime ?? seed.withdrawalTime,
      investMoney: seed.investMoney,
      earnings: seed.earnings,
      investNum: seed.investNum,
      investNumValid: seed.investNumValid,
      investNumRemaining: seed.investNumRemaining,
    );
  }
}
