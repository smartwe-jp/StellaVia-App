import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/support/fund_campaign_web_actions.dart';
import 'package:webview_flutter/webview_flutter.dart';

class _Controller extends Fake implements WebViewController {
  final channels = <String>[];

  @override
  Future<void> addJavaScriptChannel(
    String name, {
    required void Function(JavaScriptMessage) onMessageReceived,
  }) async {
    channels.add(name);
  }
}

class _Context extends Fake implements BuildContext {}

void main() {
  final manifest = Uri.parse(
    'https://stellavia.co.jp/c-assets/home_banners.json',
  );
  final hosted = manifest.resolve('banners/pages/fund.html?_bannerRev=123');
  final legacy = hosted.resolve('fund-470699310157004800.html');
  final bundled = Uri.parse(bundledFundCampaignAsset);
  final file = Uri.parse('file:///flutter_assets/$bundledFundCampaignAsset');

  test('only accepts navigation with a numeric project ID', () {
    expect(
      campaignApplicationProjectId('apply/470699310157004800'),
      '470699310157004800',
    );
    for (final message in [
      'apply/',
      'apply/42?step=submitted',
      'apply/../1',
      'applicationReady',
      'applicationContext/1/42',
      'login',
      'verify',
    ]) {
      expect(campaignApplicationProjectId(message), isNull);
    }
  });

  test(
    'hosted and bundled campaigns register the native application bridge',
    () async {
      for (final page in [hosted, legacy, bundled]) {
        final controller = _Controller();
        await configureFundCampaign(controller, _Context(), page);
        expect(
          controller.channels,
          unorderedEquals([
            'StellaFundCampaign',
            'StellaSimulationTerms',
            if (page != bundled) 'StellaCampaignCalculator',
          ]),
        );
      }
    },
  );

  test('hosted campaigns require the manifest HTTPS origin and fund path', () {
    for (final page in [hosted, legacy]) {
      expect(isHostedFundCampaign(page, manifest), isTrue);
      expect(
        isFundCampaignDocument(page.replace(fragment: 'overview'), page),
        isTrue,
      );
    }
    for (final page in [
      hosted.replace(scheme: 'http'),
      hosted.replace(host: 'example.com'),
      hosted.replace(port: 8443),
      hosted.resolve('features.html'),
      hosted.resolve('/fund/123?apply=1'),
      file,
      Uri.parse('about:blank'),
    ]) {
      expect(isHostedFundCampaign(page, manifest), isFalse);
      expect(isFundCampaignDocument(page, hosted), isFalse);
    }
    expect(isFundCampaignDocument(legacy, hosted), isFalse);
    expect(isFundCampaignDocument(hosted, legacy), isFalse);
  });

  test('bundled campaign keeps its own document checks', () {
    expect(isFundCampaignDocument(file, bundled), isTrue);
    expect(isFundCampaignDocument(Uri.parse('about:blank'), bundled), isTrue);
    expect(
      isFundCampaignDocument(file.resolve('miles.html'), bundled),
      isFalse,
    );
    expect(isFundCampaignDocument(hosted, bundled), isFalse);
  });
}
