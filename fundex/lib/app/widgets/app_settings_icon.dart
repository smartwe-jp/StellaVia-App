import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class AppSettingsIcon extends StatelessWidget {
  const AppSettingsIcon({super.key});

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/setting.png',
    width: 22,
    height: 22,
    color: Theme.of(context).brightness == Brightness.dark
        ? context.appColors.textPrimary
        : null,
    excludeFromSemantics: true,
  );
}
