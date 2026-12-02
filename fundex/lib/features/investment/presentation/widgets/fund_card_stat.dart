import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class FundCardStat extends StatelessWidget {
  const FundCardStat(this.label, this.value, {super.key});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final text = context.appTextTheme;
    final units = text.body.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.bold,
      color: context.appColors.textPrimary,
    );
    final digits = units.copyWith(fontSize: 18, fontWeight: FontWeight.w500);
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: text.meta.copyWith(fontSize: 11),
        ),
        const SizedBox(height: 2),
        AppNumericText(
          value,
          numberStyle: digits,
          unitStyle: units,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
