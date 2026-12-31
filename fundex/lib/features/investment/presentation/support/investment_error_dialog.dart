import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

Future<void> showInvestmentErrorDialog(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  await AppDialogs.showAdaptiveAlert<void>(
    context: context,
    title: title,
    message: message,
    barrierDismissible: false,
    actions: [
      AppDialogAction<void>(
        label: context.l10n.commonConfirm,
        isDefaultAction: true,
      ),
    ],
  );
}
