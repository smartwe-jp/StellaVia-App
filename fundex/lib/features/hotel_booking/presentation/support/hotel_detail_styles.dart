import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

/// Typography for 04 ホテル詳細, derived from the app's locale-aware fonts.
abstract final class HotelDetailStyles {
  static TextStyle title(BuildContext c) =>
      c.appTextTheme.pageTitle.copyWith(fontSize: 20, height: 1.35);
  static TextStyle intro(BuildContext c) => c.appTextTheme.body.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );
  static TextStyle roomSectionTitle(BuildContext c) =>
      c.appTextTheme.bodyStrong.copyWith(fontSize: 14);
  static TextStyle stayLabel(BuildContext c) =>
      c.appTextTheme.body.copyWith(fontSize: 12, fontWeight: FontWeight.w500);
  static TextStyle stayValue(BuildContext c) => c.appTextTheme.body.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 1.35,
  );
  static TextStyle roomDetailAction(BuildContext c) =>
      c.appTextTheme.button.copyWith(fontSize: 14);
  static TextStyle heading(BuildContext c) =>
      c.appTextTheme.bodyStrong.copyWith(fontSize: 17);
  static TextStyle body(BuildContext c) => c.appTextTheme.body.copyWith(
    fontSize: 16,
    height: 1.75,
    color: c.appColors.textSecondary,
  );
  static TextStyle label(BuildContext c) =>
      c.appTextTheme.bodyStrong.copyWith(fontSize: 16);
  static TextStyle caption(BuildContext c) =>
      c.appTextTheme.caption.copyWith(fontSize: 12);
  static TextStyle spec(BuildContext c) =>
      c.appTextTheme.caption.copyWith(fontSize: 11);
  static TextStyle amount(BuildContext c) => c.appTextTheme.numericBody
      .copyWith(fontSize: 18, color: c.appColors.primary);
  static TextStyle roomMetadata(BuildContext c) => c.appTextTheme.caption
      .copyWith(fontSize: 14, fontWeight: FontWeight.w500);
  static TextStyle roomPrice(BuildContext c) => c.appTextTheme.numericBody
      .copyWith(fontSize: 20, color: c.appColors.primary);
  static TextStyle rooms(BuildContext c) => c.appTextTheme.numericBody.copyWith(
    fontSize: 28,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.68,
    color: c.appColors.primary,
  );
  static Color summary(BuildContext c) =>
      Theme.of(c).brightness == Brightness.light
      ? const Color(0xFFFAF7FF)
      : c.appColors.primarySubtle;
  static Color roomFactColor(BuildContext c) =>
      Theme.of(c).brightness == Brightness.light
      ? AppColorTokens.brandViolet
      : AppColorTokens.brandLilac;
}
