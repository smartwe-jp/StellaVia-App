import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../investment/domain/entities/fund_project.dart';
import '../../domain/entities/mypage_models.dart';
import '../support/host_fund_management.dart';
import '../support/mypage_section_support.dart';
import 'host_fund_card.dart';

class HostFundPositionCard extends StatelessWidget {
  const HostFundPositionCard({
    super.key,
    required this.title,
    required this.period,
    required this.yieldText,
    required this.units,
    required this.amount,
    required this.onTap,
    this.earnings,
    this.running = false,
  });
  factory HostFundPositionCard.operating(
    BuildContext context, {
    required MyPageInvestmentRecord record,
    required FundProject? project,
    required VoidCallback? onTap,
  }) {
    final dates = resolveMyPageOperationDates(
      beginDate: record.beginDate,
      endDate: record.endDate,
      project: project,
    );
    final investor = record.investorType;
    return HostFundPositionCard(
      title: record.projectName,
      running: true,
      period: fundPeriod(dates.start, dates.end),
      yieldText: hostFundYield(
        context.l10n,
        kind: investor?.earningsType ?? record.earningType,
        investor: investor?.investorType,
        ratio: investor?.earningsRadio ?? record.earningRadio,
        interest: investor?.interestRadio,
      ),
      units: record.investNumValid ?? record.investNum,
      amount: record.investMoneyValid ?? record.investMoney,
      earnings: record.earnings,
      onTap: onTap,
    );
  }

  final String title, period, yieldText;
  final int? units;
  final num? amount, earnings;
  final bool running;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return HostFundCard(
      title: title,
      onTap: onTap,
      cells: [
        FundFieldPair(
          HostFundField(l.hostManageFundPeriod, period.isEmpty ? '—' : period),
          HostFundYield(yieldText),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              HostFundField(
                running
                    ? l.hostManageFundOperatingUnits
                    : l.hostManageFundApplyUnits,
                fundMoney(units, locale),
                unit: l.lotteryApplyStep1UnitSuffix,
                numeric: true,
              ),
              HostFundField(
                running ? l.myPageChartOperating : l.hostManageFundApplyAmount,
                fundMoney(amount, locale),
                unit: l.myPageChartYenUnit,
                numeric: true,
              ),
            ],
          ),
        ),
        if (running)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                HostFundField(
                  l.myPageAccumulatedDistributionLabel,
                  fundMoney(earnings ?? 0, locale),
                  unit: l.myPageChartYenUnit,
                  numeric: true,
                  color: context.appColors.primary,
                ),
                if ((earnings ?? 0) > 0 && onTap != null)
                  HostFundLink(l.hostManageFundDistribution, onTap!),
              ],
            ),
          ),
      ],
    );
  }
}
