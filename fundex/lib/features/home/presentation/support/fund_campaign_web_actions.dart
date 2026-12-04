import 'dart:convert';
import '../../../../app/localization/app_localizations_ext.dart';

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

const bundledFundCampaignAsset = 'assets/banner-h5/fund.html';

bool isHostedFundCampaign(Uri page) =>
    page.isScheme('https') &&
    page.host == 'stellavia.co.jp' &&
    page.port == 443 &&
    RegExp(
      r'^/c-assets/banners/pages/fund(?:-[0-9]+)?\.html$',
    ).hasMatch(page.path);

Future<void> _openCampaignSimulation(
  WebViewController controller,
  BuildContext context,
) async {
  // The current and previously deployed campaign pages expose the ID as a string.
  final raw = await controller.runJavaScriptReturningResult(
    "typeof campaignProjectId === 'string' ? 'fund/' + campaignProjectId : ''",
  );
  final id = RegExp(r'^"?fund/(\d+)"?$').firstMatch(raw.toString())?.group(1);
  if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) return;
  if (id == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.simFundTermsUnavailable)),
    );
    return;
  }
  await context.push('/home/simulation?projectId=$id');
}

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
          await _openCampaignSimulation(controller, context);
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
) {
  String? eligibleProjectId;
  bool navigating = false;
  int latestCheck = 0;
  Future<bool> isCampaignDocument() async {
    final url = Uri.tryParse(await controller.currentUrl() ?? '');
    return url != null &&
        (url.toString() == 'about:blank' ||
            (url.isScheme('file') &&
                url.path.endsWith('/$bundledFundCampaignAsset')));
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
        r'^applicationContext/(\d+)/(\d+)$',
      ).firstMatch(message.message);
      if (request != null) {
        final requestId = int.tryParse(request.group(1)!);
        if (requestId == null) return;
        final projectId = request.group(2)!;
        final check = ++latestCheck;
        eligibleProjectId = null;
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
            if (canProceedWithInvestment(
                  entry,
                  InvestmentAction.fundApplication,
                ) &&
                (detail.availableApplyTotal ?? 0) > 0) {
              eligibleProjectId = projectId;
            }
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
            await _openCampaignSimulation(controller, context);
          case 'login':
            await context.push('/login');
          case 'verify':
            await openMemberProfileEntry(context, ref);
          case 'applicationReady':
            final projectId = eligibleProjectId;
            if (projectId == null) return;
            eligibleProjectId = null;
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
