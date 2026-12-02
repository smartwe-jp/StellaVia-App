import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

/// Home page surface.
abstract final class HomeDesignTheme {
  static const simulationSurface = Color(0xFFF5E2FF);
  static const verificationNotice = Color(0xFFFDF1DC);
  static const campaignBonus = Color(0xFF63209C);
  static const campaignCaption = Color(0xFFE3CCF5);

  static Color background(BuildContext context) => context.appColors.background;
}
