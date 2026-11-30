import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../../investment/presentation/support/fund_project_detail_view_data.dart';
import '../../../investment/presentation/support/investment_verification_guard.dart';

Future<void> configureFundCampaign(
  WebViewController controller,
  BuildContext context,
  WidgetRef ref,
  String projectId,
) {
  var applying = false;
  bool currentRoute() => ModalRoute.of(context)?.isCurrent == true;
  return controller.addJavaScriptChannel(
    'StellaFundCampaign',
    onMessageReceived: (message) async {
      if (!context.mounted || !currentRoute() || applying) return;
      if (message.message == 'simulate') {
        await context.push('/home/simulation');
        return;
      }
      final apply = message.message == 'apply';
      if (!apply && message.message != 'status') return;
      if (apply) applying = true;
      try {
        final project = await ref.read(fetchFundProjectDetailUseCaseProvider)(
          id: projectId,
        );
        if (!context.mounted || !currentRoute()) return;
        final enabled = isFundDetailActionEnabled(project);
        await controller.runJavaScript(
          'window.updateFundCampaign?.({enabled: $enabled})',
        );
        if (!context.mounted || !apply || !currentRoute()) return;
        if (!enabled) {
          AppNotice.show(
            context,
            message: resolveFundDetailActionLabel(context, project),
          );
          return;
        }
        await openFundApplication(
          context,
          ref,
          projectId,
          isAuthenticated:
              ref.read(isAuthenticatedProvider).asData?.value ?? false,
        );
      } catch (_) {
        if (context.mounted && apply && currentRoute()) {
          AppNotice.show(context, message: context.l10n.uiErrorRequestFailed);
        }
      } finally {
        if (apply) applying = false;
      }
    },
  );
}
