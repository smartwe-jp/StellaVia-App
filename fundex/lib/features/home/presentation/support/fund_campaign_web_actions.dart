import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../domain/entities/home_simulation.dart';
import '../../../investment/presentation/support/investment_verification_guard.dart';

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

// Older hosted pages checked eligibility in JS. Redirect their two existing
// buttons without changing overview refresh or calculator behavior.
const campaignInvestmentBinding = r'''
(() => {
  if (!window.StellaFundCampaign || typeof requestApplicationContext !== 'function' ||
      typeof investButtons === 'undefined' || typeof campaignProjectId !== 'string') return;
  for (const button of investButtons) {
    button.onclick = () => window.StellaFundCampaign.postMessage('apply/' + campaignProjectId);
  }
})();
''';

String? campaignApplicationProjectId(String message) =>
    RegExp(r'^apply/([0-9]+)$').firstMatch(message)?.group(1);

Future<void> bindCampaignInvestment(
  WebViewController controller,
  Uri current,
  Uri campaign,
) async {
  if (!isFundCampaignDocument(current, campaign)) return;
  try {
    await controller.runJavaScript(campaignInvestmentBinding);
  } on PlatformException {
    // The WebView may have been dismissed during page initialization.
  }
}

Future<void> configureFundCampaign(
  WebViewController controller,
  BuildContext context,
  Uri campaign,
) async {
  bool navigating = false;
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
      if (message.message == 'simulate') return simulate();
      final id = campaignApplicationProjectId(message.message);
      if (id == null ||
          navigating ||
          !context.mounted ||
          ModalRoute.of(context)?.isCurrent != true) {
        return;
      }
      navigating = true;
      try {
        if (await isCampaignDocument() &&
            context.mounted &&
            ModalRoute.of(context)?.isCurrent == true) {
          await openFundApplication(context, id);
        }
      } finally {
        navigating = false;
      }
    },
  );
}
