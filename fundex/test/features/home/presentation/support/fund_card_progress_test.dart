import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/support/home_featured_fund_card_mapper.dart';

void main() {
  test('upcoming and below 50% use violet on cream', () {
    for (final (status, rate) in [(0, 0.0), (1, .3), (1, .4999)]) {
      final bar = fundCardProgress(status, rate);
      expect(bar.fill, rate);
      expect(bar.track, AppColorTokens.brandBaseCream);
      expect(bar.color, AppColorTokens.brandViolet);
    }
  });

  test('50% through 99.99% use purple on violet', () {
    for (final rate in [.5, .62, .9999]) {
      final bar = fundCardProgress(1, rate);
      expect(bar.fill, rate);
      expect(bar.track, AppColorTokens.brandViolet);
      expect(bar.color, AppColorTokens.brandPurple);
    }
  });

  test('full, oversubscribed, closed and operating bars are solid purple', () {
    for (final (status, rate) in [(1, 1.0), (1, 1.16), (3, .3), (4, 0.0)]) {
      final bar = fundCardProgress(status, rate);
      expect(bar.fill, 1.0);
      expect(bar.color, AppColorTokens.brandPurple);
    }
  });
}
