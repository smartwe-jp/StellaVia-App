import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/mypage_models.dart';
import '../providers/host_fund_management_providers.dart';
import '../providers/mypage_providers.dart';
import '../support/host_fund_management.dart';
import '../support/mypage_withdraw_action.dart';
import 'host_fund_content.dart';
import 'host_fund_card.dart';
import '../support/host_fund_theme.dart';
import 'host_fund_bank_sheet.dart';

class HostFundApplications extends ConsumerStatefulWidget {
  const HostFundApplications({super.key, required this.pending});
  final bool pending;
  @override
  ConsumerState<HostFundApplications> createState() => _ApplicationsState();
}

class _ApplicationsState extends ConsumerState<HostFundApplications> {
  int page = 1;
  String? cancelling;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final query = (status: widget.pending ? 2 : 0, page: page);
    final provider = hostFundApplicationsProvider(query);
    return HostFundContent(
      state: ref.watch(provider),
      retry: () => ref.invalidate(provider),
      builder: (data) {
        final pages = (data.total / 10).ceil();
        final pagerStyle = OutlinedButton.styleFrom(
          backgroundColor: context.appColors.surface,
          foregroundColor: context.appColors.textPrimary,
          side: BorderSide(color: context.appColors.border),
          minimumSize: const Size(0, 32),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        );
        return Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (data.rows.isEmpty)
              HostFundEmpty(
                widget.pending
                    ? l.hostManageFundEmptyPending
                    : l.hostManageFundEmptyApplying,
                pending: widget.pending,
              ),
            for (final record in data.rows)
              _ApplicationCard(
                record: record,
                pending: widget.pending,
                cancel: cancelling != null ? null : () => _cancel(record),
              ),
            if (pages > 1 || page > 1)
              Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                children: [
                  OutlinedButton(
                    style: pagerStyle,
                    onPressed: page > 1 ? () => setState(() => page--) : null,
                    child: Text(l.myPageMilesHistoryPrev),
                  ),
                  Text(
                    '$page / ${pages == 0 ? 1 : pages}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: HostFundTheme(context).muted,
                    ),
                  ),
                  OutlinedButton(
                    style: pagerStyle,
                    onPressed: page < pages
                        ? () => setState(() => page++)
                        : null,
                    child: Text(l.myPageMilesHistoryNext),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }

  Future<void> _cancel(MyPageApplyRecord record) async {
    final id = record.processId;
    if (id == null || id.isEmpty || cancelling != null) return;
    setState(() => cancelling = id);
    try {
      await confirmAndSubmitMyPageWithdraw(
        context,
        ref,
        processId: id,
        confirmBody: context.l10n.myPageWithdrawApplyConfirmBody,
        onSuccessRefresh: () async {
          if (!mounted) return;
          ref.invalidate(hostFundApplicationsProvider);
          ref.invalidate(myPageHomeApplySectionProvider);
          ref.invalidate(myPagePendingApplyListProvider);
          ref.invalidate(myPageApplyListProvider);
          setState(() => page = 1);
        },
      );
    } finally {
      if (mounted) setState(() => cancelling = null);
    }
  }
}

class _ApplicationCard extends StatelessWidget {
  const _ApplicationCard({
    required this.record,
    required this.pending,
    required this.cancel,
  });
  final MyPageApplyRecord record;
  final bool pending;
  final VoidCallback? cancel;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n,
        locale = Localizations.localeOf(context).toLanguageTag();
    final id = record.projectId?.trim();
    final canCancel =
        (record.status == 0 || record.status == 2) &&
        record.processId?.trim().isNotEmpty == true;
    final months = record.period?.trim() ?? '';
    final due = pendingDepositDeadline(record);
    final amounts = FundFieldPair(
      HostFundField(
        l.hostManageFundApplyUnits,
        fundMoney(record.applyNum, locale),
        unit: l.lotteryApplyStep1UnitSuffix,
        numeric: true,
      ),
      HostFundField(
        l.hostManageFundApplyAmount,
        fundMoney(record.applyMoney, locale),
        unit: l.myPageChartYenUnit,
        numeric: true,
      ),
    );
    return HostFundCard(
      title: record.projectName,
      onTap: id == null || id.isEmpty
          ? null
          : () => context.push('/funds/${Uri.encodeComponent(id)}'),
      cells: [
        if (!pending)
          FundFieldPair(
            HostFundYield(applyYield(record, l)),
            num.tryParse(months) == null
                ? HostFundField(
                    l.hostManageFundPeriod,
                    applicationPeriod(record, l),
                  )
                : HostFundField(
                    l.hostManageFundPeriod,
                    months,
                    numeric: true,
                    unit: l.hostManageFundMonthUnit,
                  ),
          ),
        amounts,
        if (pending)
          FundFieldPair(
            HostFundField(
              l.hostManageFundDepositDue,
              due ?? l.myPageApplyStatusPendingConfirmation,
              numeric: due != null,
              color: HostFundTheme(context).accent,
            ),
            HostFundField(
              l.hostManageFundBankAccount,
              l.hostManageFundBankConfirm,
              onTap: () => AppBottomSheet.showAdaptive(
                context: context,
                useRootNavigator: true,
                builder: (_) => HostFundBankSheet(projectId: id),
              ),
            ),
          ),
      ],
      footer: canCancel
          ? OutlinedButton(
              onPressed: cancel,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: context.appColors.primary,
                side: BorderSide(color: context.appColors.primary),
                textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
                shape: const StadiumBorder(),
              ),
              child: Text(l.hostManageFundWithdraw),
            )
          : null,
    );
  }
}
