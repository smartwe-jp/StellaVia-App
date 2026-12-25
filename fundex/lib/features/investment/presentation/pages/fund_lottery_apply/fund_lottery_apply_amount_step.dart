import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../home/domain/entities/home_simulation.dart';
import '../../../../home/presentation/providers/home_miles_providers.dart';
import '../../../../home/presentation/support/fund_simulation_terms.dart';
import '../../../domain/entities/fund_project.dart';
import '../../support/fund_application_display.dart';
import '../../widgets/fund_application_layout.dart';

class FundLotteryApplyAmountStep extends StatelessWidget {
  const FundLotteryApplyAmountStep({
    super.key,
    required this.project,
    required this.units,
    required this.unitAmount,
    required this.maximum,
    required this.controller,
    required this.onDecrease,
    required this.onIncrease,
    required this.onSelect,
    required this.onNext,
  });
  final FundProject project;
  final int units, unitAmount, maximum;
  final TextEditingController controller;
  final VoidCallback onDecrease, onIncrease;
  final ValueChanged<int> onSelect;
  final VoidCallback? onNext;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n, c = context.appColors, t = context.appTextTheme;
    final amount = units * unitAmount;
    Widget button(IconData icon, VoidCallback onPressed) => IconButton.outlined(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        foregroundColor: c.primary,
        side: BorderSide(color: c.primary),
        minimumSize: const Size.square(44),
      ),
    );
    return FundApplicationLayout(
      action: l.fundApplyToReview,
      onPressed: onNext,
      children: [
        ApplicationProject(project),
        ApplicationPanel(
          child: Column(
            children: [
              Text(
                l.lotteryApplyStep1AmountLabelWithRules(
                  applicationYen(context, unitAmount),
                  '$maximum${l.lotteryApplyStep1UnitSuffix}',
                ),
                textAlign: TextAlign.center,
                style: t.bodyMuted.copyWith(fontSize: 13),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  button(Icons.remove, onDecrease),
                  Flexible(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 150),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: IntrinsicWidth(
                              child: TextField(
                                controller: controller,
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                decoration: InputDecoration(
                                  isCollapsed: true,
                                  border: InputBorder.none,
                                  filled: false,
                                  hintText: '0',
                                  hintStyle: t.numericTitle,
                                  semanticCounterText:
                                      l.lotteryApplyStep1UnitCountLabel,
                                ),
                                style: t.numericTitle.copyWith(
                                  fontSize: 40,
                                  height: 1.25,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l.lotteryApplyStep1UnitSuffix,
                            style: t.bodyStrong,
                          ),
                        ],
                      ),
                    ),
                  ),
                  button(Icons.add, onIncrease),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                applicationYen(context, amount),
                style: t.numericTitle.copyWith(fontSize: 21, color: c.primary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              Row(
                spacing: 6,
                children: [
                  for (final n in [1, 10, 50, 100])
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, 34),
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          shape: const StadiumBorder(),
                          side: BorderSide(
                            color: n == units ? c.primary : c.borderSoft,
                          ),
                          backgroundColor: n == units
                              ? c.primarySubtle
                              : c.surface,
                          foregroundColor: n == units
                              ? c.primary
                              : c.textPrimary,
                        ),
                        onPressed: n <= maximum ? () => onSelect(n) : null,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '$n${l.lotteryApplyStep1UnitSuffix}',
                            style: t.caption.copyWith(
                              color: n > maximum
                                  ? c.disabled
                                  : n == units
                                  ? c.primary
                                  : c.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              if (units > maximum)
                Text(
                  l.lotteryApplyStep1MaximumUnitsNotice(maximum.toString()),
                  style: t.caption.copyWith(color: c.danger),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _Estimate(project: project, amount: amount),
      ],
    );
  }
}

class _Estimate extends ConsumerWidget {
  const _Estimate({required this.project, required this.amount});
  final FundProject project;
  final int amount;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final terms = simulationTermsFor(project);
    final months = terms.months;
    final l = context.l10n, t = context.appTextTheme;
    if (months == null) {
      return ApplicationPanel(
        muted: true,
        child: Text(l.simFundTermsUnavailable, style: t.bodyMuted),
      );
    }
    final rules = ref.watch(homeMilesRulesProvider).data;
    final result = const CalculateHomeSimulation().estimate(
      principal: amount,
      annualPercent: terms.annualPercent ?? 0,
      months: months,
      rules: rules ?? const [],
    );
    final rate = result.monthlyPointRate;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final percent = NumberFormat.decimalPercentPattern(
      locale: locale,
      decimalDigits: 2,
    )..minimumFractionDigits = 0;
    final miles = result.miles;
    return ApplicationPanel(
      muted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(
            l.fundApplyEstimate(project.investmentPeriod!.trim()),
            style: t.bodyStrong,
          ),
          ApplicationValue(
            l.lotteryApplyStep1EstimatedDistributionLabel,
            terms.annualPercent == null
                ? '—'
                : applicationYen(context, result.termDividend),
          ),
          ApplicationValue(
            [
              l.simEarnedMiles,
              if (rate != null)
                '(${result.tierCode ?? ''} ${percent.format(rate)})',
            ].join(' '),
            miles == null
                ? '—'
                : l.simMiles(NumberFormat.decimalPattern(locale).format(miles)),
          ),
          Text(
            l.fundApplyEstimateNote,
            style: t.caption.copyWith(
              color: context.appColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
