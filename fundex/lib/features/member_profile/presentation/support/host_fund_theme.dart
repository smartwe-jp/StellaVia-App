import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

/// Narrow Web fund panels use a lavender background distinct from other cards.
class HostFundTheme {
  HostFundTheme(BuildContext context)
    : colors = context.appColors,
      dark = Theme.of(context).brightness == Brightness.dark;
  final AppSemanticColorTheme colors;
  final bool dark;
  Color get background => dark ? colors.background : const Color(0xfff7f6f8);
  Color get panel => dark ? colors.surfaceAlt : const Color(0xffeee9f2);
  Color get outline => dark ? colors.border : const Color(0xffe0d8e8);
  Color get divider => colors.brandPrimaryBright.withValues(alpha: .14);
  Color get muted => dark ? colors.textSecondary : const Color(0xff777777);
  Color get accent => dark ? colors.primary : colors.brandPrimaryBright;
  BoxDecoration get card => BoxDecoration(
    color: colors.surface,
    border: Border.all(color: outline),
    borderRadius: BorderRadius.circular(12),
  );
}
