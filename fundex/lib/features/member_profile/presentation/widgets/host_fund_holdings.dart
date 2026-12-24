import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/host_fund_management_providers.dart';
import '../support/host_fund_management.dart';
import 'host_fund_content.dart';
import 'my_page_balance_ring.dart';
import 'host_fund_position_card.dart';
import '../support/host_fund_theme.dart';

class HostFundHoldings extends ConsumerWidget {
  const HostFundHoldings({super.key, required this.tab});
  final HostFundTab tab;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n,
        locale = Localizations.localeOf(context).toLanguageTag();
    return HostFundContent(
      state: ref.watch(hostFundHoldingsProvider(tab)),
      retry: () => ref.invalidate(hostFundHoldingsProvider(tab)),
      builder: (data) {
        final items = data.investList;
        if (items.isEmpty) {
          return tab == HostFundTab.beforeOperation
              ? HostFundEmpty(l.hostManageFundEmptyBeforeOperation)
              : const SizedBox.shrink();
        }
        final total = data.investTotal == null || data.investTotal == 0
            ? items.fold(0, (n, i) => n + (i.investMoneyValid ?? 0))
            : data.investTotal;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: HostFundTheme(context).card,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l.myPageChartOperating,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  MyPageBalanceRing(
                    key: ObjectKey(data),
                    value: fundMoney(total, locale),
                    unit: l.myPageChartYenUnit,
                    label: l.hostManageFundExpectTotal,
                    holdings: items,
                    fundManagement: true,
                  ),
                ],
              ),
            ),
            if (tab == HostFundTab.beforeOperation)
              for (final (index, holding) in items.indexed) ...[
                SizedBox(height: index == 0 ? 16 : 12),
                HostFundPositionCard(
                  title: holding.projectName ?? holding.projectId ?? '—',
                  period: fundPeriod(holding.beginDate, holding.endDate),
                  yieldText: hostFundYield(
                    l,
                    kind: holding.earningsType,
                    investor: holding.investorType,
                    ratio: holding.earningsRatio,
                    interest: holding.interestRatio,
                  ),
                  units: holding.investNumValid,
                  amount: holding.investMoneyValid,
                  onTap: holding.projectId?.trim().isNotEmpty == true
                      ? () => context.push(
                          '/funds/${Uri.encodeComponent(holding.projectId!.trim())}',
                        )
                      : null,
                ),
              ],
          ],
        );
      },
    );
  }
}
