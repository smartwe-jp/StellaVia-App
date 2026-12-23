import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/guest_onboarding/data/welcome_campaign.dart';

void main() {
  test('welcome campaign upload covers every app language', () {
    final content = File(
      '../exports/home-banners/welcome_campaign.json',
    ).readAsStringSync();
    final campaign = WelcomeCampaign.parse(content)!;
    expect(campaign.enabled, isTrue);
    expect(
      campaign.offers.keys,
      containsAll(['ja', 'zh-Hans', 'zh-Hant', 'en']),
    );
    expect(campaign.offers['ja']?.reward, '3,000 宿主マイル プレゼント');
  });

  test('an explicit opt-out is different from missing or invalid copy', () {
    expect(WelcomeCampaign.parse('{"enabled":false}')?.enabled, isFalse);
    expect(WelcomeCampaign.parse('<html>'), isNull);
    expect(WelcomeCampaign.parse('{"enabled":"yes"}'), isNull);
    final partial = WelcomeCampaign.parse(
      '{"enabled":true,"ja":{"intro":"only"}}',
    );
    expect(partial?.offers, isEmpty);
  });
}
