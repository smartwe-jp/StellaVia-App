import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../../../domain/entities/fund_project.dart';
import '../../support/fund_application_display.dart';
import '../../support/fund_project_gain_type_label.dart';
import '../../widgets/fund_application_layout.dart';

class FundLotteryApplyConfirmStep extends StatelessWidget {
  const FundLotteryApplyConfirmStep({
    super.key,
    required this.project,
    required this.units,
    required this.unitAmount,
    required this.isSubmitting,
    required this.onApply,
  });
  final FundProject project;
  final int units, unitAmount;
  final bool isSubmitting;
  final VoidCallback? onApply;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final first = isFirstComeFund(project);
    return FundApplicationLayout(
      action: l.fundApplySubmit,
      onPressed: onApply,
      busy: isSubmitting,
      children: [
        ApplicationHeading(l.fundApplyReviewTag, l.fundApplyReviewTitle),
        ApplicationProject(project),
        ApplicationPanel(
          child: Column(
            spacing: 14,
            children: [
              ApplicationValue(
                l.lotteryApplyStep1UnitCountLabel,
                '$units${l.lotteryApplyStep1UnitSuffix}',
              ),
              ApplicationValue(
                l.lotteryApplyStep1UnitPriceLabel,
                applicationYen(context, unitAmount),
              ),
              ApplicationValue(
                l.fundApplyAmount,
                applicationYen(context, units * unitAmount),
                highlight: true,
              ),
              ApplicationValue(
                l.simDividendType,
                resolveFundProjectGainTypeLabel(context, project.gainType),
              ),
              ApplicationValue(
                l.fundListMethodLabel,
                first ? l.fundApplyFirstCome : l.fundListMethodLottery,
              ),
              ApplicationValue(
                l.hostManageFundDepositDue,
                first ? l.fundApplyFirstDue : l.fundApplyDue,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l.fundApplyNote,
          style: context.appTextTheme.caption.copyWith(
            color: context.appColors.textSecondary,
            height: 1.65,
          ),
        ),
      ],
    );
  }
}
