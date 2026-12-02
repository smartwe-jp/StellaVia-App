import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class FundCardStat extends StatelessWidget {
  const FundCardStat(
    this.label,
    this.value, {
    super.key,
    this.singleLineLabel = false,
  });
  final String label, value;
  final bool singleLineLabel;

  @override
  Widget build(BuildContext context) {
    final text = context.appTextTheme;
    final units = text.body.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.bold,
      color: context.appColors.textPrimary,
    );
    final digits = units.copyWith(fontSize: 18, fontWeight: FontWeight.w500);
    final heading = Text(
      label,
      textAlign: TextAlign.center,
      maxLines: singleLineLabel ? 1 : null,
      softWrap: !singleLineLabel,
      style: text.meta.copyWith(fontSize: 11),
    );
    return Column(
      children: [
        if (singleLineLabel)
          FittedBox(fit: BoxFit.scaleDown, child: heading)
        else
          heading,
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
