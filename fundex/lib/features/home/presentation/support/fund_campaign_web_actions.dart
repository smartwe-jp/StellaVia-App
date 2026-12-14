import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../domain/entities/home_simulation.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../../investment/presentation/support/investment_verification_guard.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../../../member_profile/presentation/providers/verification_entry_provider.dart';
import '../../../member_profile/presentation/support/member_profile_entry_navigation.dart';

const bundledFundCampaignAsset = 'assets/banner-h5/fund.html';

bool isHostedFundCampaign(Uri page, Uri trustedOrigin) =>
    page.isScheme('https') &&
    page.origin == trustedOrigin.origin &&
    RegExp(
      r'^/c-assets/banners/pages/fund(?:-[0-9]+)?\.html$',
    ).hasMatch(page.path);

const _manual = FundSimulationTerms(null, null, SimulationDividendType.income);

FundSimulationTerms decodeCampaignSimulation(Object raw) {
  Object? data = raw;
  for (var i = 0; i < 2 && data is String; i++) {
    data = jsonDecode(data);
  }
  if (data is! Map) return _manual;
  final percent = data['percent'], months = data['months'];
  final rate = percent is num && percent.isFinite && percent >= 0
      ? percent.toDouble()
      : null;
  final term = months is int && months > 0 ? months : null;
  return FundSimulationTerms(
    rate,
    term,
    data['capital'] == true
        ? SimulationDividendType.capital
        : SimulationDividendType.income,
  );
}

Future<void> _openCampaignSimulation(
  WebViewController controller,
  BuildContext context, [
  String? payload,
]) async {
  var terms = _manual;
  try {
    // Older hosted HTML sends only an action. Read its already-rendered overview.
    final raw =
        payload ??
        await controller.runJavaScriptReturningResult(
          r'''JSON.stringify((() => {
        if (window.campaignSimulationSnapshot) return window.campaignSimulationSnapshot();
        const id = typeof campaignProjectId === 'string' ? campaignProjectId : '';
        if (typeof fundDemoTerms === 'function' && typeof currentOverview !== 'undefined' && currentOverview) {
          const live = fundDemoTerms(currentOverview);
          if (live) return {id, ...live};
        }
        const specs = document.querySelectorAll('.fdv2-spec-val');
        const rate = specs[0]?.textContent.normalize('NFKC').trim().match(/^(\d+(?:\.\d+)?)(?:[～~〜–-]\d+(?:\.\d+)?)?\s*%/);
        const period = specs[1]?.textContent.normalize('NFKC').replace(/\s/g,'').match(/^(?:約)?(?:(\d+)年)?(?:(\d+)(?:[ヶケヵかカ箇个個]?月|months?)?)?間?$/i);
        const months = period && Number(period[1] || 0)*12 + Number(period[2] || 0);
        return {id, months, capital:specs[3]?.textContent.includes('キャピタル'), percent:rate ? Number(rate[1]) : null};
      })())''',
        );
    terms = decodeCampaignSimulation(raw);
  } on PlatformException {
    // Manual estimate when no page values can be read.
  } on FormatException {
    // Manual estimate for malformed legacy data.
  }
  if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) return;
  await context.push('/home/simulation', extra: terms);
}

// The controller survives navigation. Only the original campaign may use
// the bridge, even when another fund page is hosted on the same origin.
bool isFundCampaignDocument(Uri current, Uri campaign) {
  if (campaign.toString() == bundledFundCampaignAsset) {
    return current.toString() == 'about:blank' ||
        (current.isScheme('file') &&
            current.path.endsWith('/$bundledFundCampaignAsset'));
  }
  return campaign.isScheme('https') &&
      isHostedFundCampaign(current, campaign) &&
      current.path == campaign.path;
}

Future<void> configureFundCampaign(
  WebViewController controller,
  BuildContext context,
  WidgetRef ref,
  Uri campaign,
) async {
  String? eligibleProjectId;
  bool navigating = false;
  int latestCheck = 0;
  Future<bool> isCampaignDocument() async {
    if (!context.mounted) return false;
    final url = Uri.tryParse(await controller.currentUrl() ?? '');
    return url != null && isFundCampaignDocument(url, campaign);
  }

  Future<void> simulate([String? payload]) async {
    if (navigating ||
        !context.mounted ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    navigating = true;
    try {
      if (await isCampaignDocument() &&
          context.mounted &&
          ModalRoute.of(context)?.isCurrent == true) {
        await _openCampaignSimulation(controller, context, payload);
      }
    } finally {
      navigating = false;
    }
  }

  await controller.addJavaScriptChannel(
    'StellaSimulationTerms',
    onMessageReceived: (message) => simulate(message.message),
  );
  if (campaign.isScheme('https')) {
    // Older hosted pages send a bare action without the simulation terms.
    await controller.addJavaScriptChannel(
      'StellaCampaignCalculator',
      onMessageReceived: (message) async {
        if (message.message == 'simulate') await simulate();
      },
    );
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
          navigating ||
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
        var eligible = false;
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
            eligible =
                canProceedWithInvestment(
                  entry,
                  InvestmentAction.fundApplication,
                ) &&
                (detail.availableApplyTotal ?? 0) > 0;
          }
        } catch (_) {
          data['failed'] = true;
        }
        if (await isCampaignDocument() &&
            context.mounted &&
            check == latestCheck) {
          if (eligible) eligibleProjectId = projectId;
          try {
            await controller.runJavaScript(
              'window.receiveApplicationContext?.($requestId, ${jsonEncode(data)})',
            );
          } on PlatformException {
            // The user may have dismissed the WebView while the request completed.
            if (check == latestCheck) eligibleProjectId = null;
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
