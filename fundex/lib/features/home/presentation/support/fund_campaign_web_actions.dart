import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../../investment/presentation/support/investment_verification_guard.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../../../member_profile/presentation/providers/verification_entry_provider.dart';
import '../../../member_profile/presentation/support/member_profile_entry_navigation.dart';

/// Only the bundled fund document implements the native application bridge.
String? bundledCampaignProjectId(Uri page) {
  if (page.hasScheme || page.hasAuthority) return null;
  return RegExp(
    r'^assets/banner-h5/fund-([0-9]+)\.html$',
  ).firstMatch(page.path)?.group(1);
}

bool isHostedFundCampaign(Uri page) =>
    page.isScheme('https') &&
    page.host == 'stellavia.co.jp' &&
    page.port == 443 &&
    RegExp(r'^/c-assets/banners/pages/fund-[0-9]+\.html$').hasMatch(page.path);

Future<void> configureHostedCampaignCalculator(
  WebViewController controller,
  BuildContext context,
  Uri campaign,
) {
  bool opening = false;
  return controller.addJavaScriptChannel(
    'StellaCampaignCalculator',
    onMessageReceived: (message) async {
      if (opening || message.message != 'simulate') return;
      opening = true;
      try {
        final current = Uri.tryParse(await controller.currentUrl() ?? '');
        if (current != null &&
            isHostedFundCampaign(current) &&
            current.path == campaign.path &&
            context.mounted &&
            ModalRoute.of(context)?.isCurrent == true) {
          await context.push('/home/simulation');
        }
      } finally {
        opening = false;
      }
    },
  );
}

Future<void> configureFundCampaign(
  WebViewController controller,
  BuildContext context,
  WidgetRef ref,
  String projectId,
) {
  bool canOpenApplication = false;
  bool navigating = false;
  int latestCheck = 0;
  Future<bool> isCampaignDocument() async {
    final url = Uri.tryParse(await controller.currentUrl() ?? '');
    return url != null &&
        (url.toString() == 'about:blank' ||
            (url.isScheme('file') &&
                url.path.endsWith('/assets/banner-h5/fund-$projectId.html')) ||
            (url.isScheme('https') &&
                url.host == 'staging.stellavia.co.jp' &&
                url.path == '/fund/$projectId'));
  }

  return controller.addJavaScriptChannel(
    'StellaFundCampaign',
    onMessageReceived: (message) async {
      if (!context.mounted ||
          ModalRoute.of(context)?.isCurrent != true ||
          navigating) {
        return;
      }
      if (!await isCampaignDocument() ||
          !context.mounted ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }
      final request = RegExp(
        r'^applicationContext/(\d+)$',
      ).firstMatch(message.message);
      if (request != null) {
        final requestId = int.tryParse(request.group(1)!);
        if (requestId == null) return;
        final check = ++latestCheck;
        canOpenApplication = false;
        final data = <String, Object?>{};
        try {
          final signedIn = ref.read(isAuthenticatedProvider).requireValue;
          data['signedIn'] = signedIn;
          if (signedIn) {
            final (entry, detail) = await (
              ref.read(verificationEntryRepositoryProvider).load(),
              ref.read(fetchFundProjectApplyDetailUseCaseProvider)(
                projectId: projectId,
              ),
            ).wait;
            if (check != latestCheck) return;
            data['corporate'] = entry.kind == VerificationEntryKind.corporate;
            data['memberStatus'] = entry.personalStatus;
            data['corporateStatus'] = entry.status;
            data['available'] = detail.availableApplyTotal;
            canOpenApplication =
                canProceedWithInvestment(
                  entry,
                  InvestmentAction.fundApplication,
                ) &&
                (detail.availableApplyTotal ?? 0) > 0;
          }
        } catch (_) {
          data['failed'] = true;
        }
        if (context.mounted &&
            check == latestCheck &&
            await isCampaignDocument()) {
          try {
            await controller.runJavaScript(
              'window.receiveApplicationContext?.($requestId, ${jsonEncode(data)})',
            );
          } on PlatformException {
            // The user may have dismissed the WebView while the request completed.
          }
        }
        return;
      }
      navigating = true;
      try {
        switch (message.message) {
          case 'simulate':
            await context.push('/home/simulation');
          case 'login':
            await context.push('/login');
          case 'verify':
            await openMemberProfileEntry(context, ref);
          case 'applicationReady':
            if (!canOpenApplication) return;
            canOpenApplication = false;
            await openFundApplication(
              context,
              ref,
              projectId,
              isAuthenticated:
                  ref.read(isAuthenticatedProvider).valueOrNull == true,
            );
        }
      } finally {
        navigating = false;
      }
    },
  );
}
