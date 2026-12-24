import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/auth_providers.dart';

Future<bool> confirmLogout(BuildContext context) async {
  final l10n = context.l10n;
  final confirmed = await AppDialogs.showAdaptiveAlert<bool>(
    context: context,
    title: l10n.settingsLogoutConfirmTitle,
    message: l10n.settingsLogoutConfirmBody,
    actions: <AppDialogAction<bool>>[
      AppDialogAction<bool>(label: l10n.profileGuardCancel, value: false),
      AppDialogAction<bool>(
        label: l10n.homeLogout,
        value: true,
        isDefaultAction: true,
      ),
    ],
  );

  return confirmed == true;
}

Future<void> performLogout(BuildContext context, WidgetRef ref) async {
  final session = ref.read(authSessionProvider.notifier);
  await ref.read(logoutUseCaseProvider).call();
  await session.markUnauthenticated();
  if (context.mounted) context.go('/login');
}
