import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class FundListInfoBanner extends StatelessWidget {
  const FundListInfoBanner({
    super.key,
    required this.label,
    required this.isOpeningDate,
    required this.ratio,
  });

  final String label;
  final bool isOpeningDate;
  final double? ratio;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final value = ratio;
    final fraction = value != null && value.isFinite
        ? value.clamp(0.0, 1.0)
        : 0.0;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 36),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: isOpeningDate
            ? Color.alphaBlend(
                colors.textPrimary.withValues(alpha: .05),
                colors.surface,
              )
            : colors.infoSubtle,
        shape: const StadiumBorder(),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (!isOpeningDate)
            Positioned.fill(
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: fraction,
                child: ColoredBox(
                  color: colors.infoForeground.withValues(alpha: .16),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: context.appTextTheme.body.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isOpeningDate
                    ? colors.textPrimary
                    : colors.infoForeground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
