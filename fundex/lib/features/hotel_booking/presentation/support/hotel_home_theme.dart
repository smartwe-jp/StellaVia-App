import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

abstract final class HotelHomeTheme {
  static Color searchRowSurface(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
      ? const Color(0xFFF7F5FA)
      : context.appColors.surfaceAlt;

  static Color searchRowBorder(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
      ? const Color(0xFFE8E3EF)
      : context.appColors.borderSoft;

  // Bronze summary palette for the host-miles design preview.
  static Color bronzeSurface(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
      ? const Color(0xFFF5F2EE)
      : context.appColors.surfaceAlt;
  static Color bronzeInk(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light
      ? const Color(0xFFA85A2A)
      : context.appColors.textPrimary;
}
