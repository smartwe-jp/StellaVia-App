import 'package:flutter/material.dart';

import 'app_theme_extensions.dart';
import 'ui_tokens.dart';

/// Normalized visual progress. Thresholds and status-dependent colors belong
/// to the feature; values above 1 fill the bar without changing supplied text.
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    required this.value,
    this.height = UiTokens.progressHeight,
    this.color,
    this.trackColor,
    this.showMinimumDot = false,
    this.semanticLabel,
    this.semanticValue,
  });
  final double? value;
  final double height;

  /// Makes a positive fill at least as wide as the bar is tall.
  final bool showMinimumDot;
  final Color? color, trackColor;
  final String? semanticLabel, semanticValue;

  @override
  Widget build(BuildContext context) {
    final raw = value;
    final progress = raw == null
        ? null
        : raw.isFinite
        ? raw.clamp(0.0, 1.0).toDouble()
        : 0.0;
    Widget bar(double? fill) => LinearProgressIndicator(
      value: fill,
      minHeight: height,
      borderRadius: BorderRadius.circular(UiTokens.circle),
      color: color ?? context.appColors.primaryAlt,
      backgroundColor: trackColor ?? context.appColors.surfaceAlt,
      semanticsLabel: semanticLabel,
      semanticsValue: fill != progress && progress != null
          ? '${(progress * 100).round()}%'
          : null,
      stopIndicatorRadius: 0,
      trackGap: 0,
    );
    final indicator = showMinimumDot && progress != null && progress > 0
        ? SizedBox(
            height: height,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final minimum = width > 0
                    ? (height / width).clamp(0.0, 1.0)
                    : 0.0;
                return bar(progress.clamp(minimum, 1.0).toDouble());
              },
            ),
          )
        : bar(progress);
    if (semanticValue == null) return indicator;
    // Domain values may exceed 100% or contain localized units. Keep them out
    // of the native progressBar numeric range (0..100) semantics role.
    return Semantics(
      label: semanticLabel,
      value: semanticValue,
      child: ExcludeSemantics(child: indicator),
    );
  }
}
