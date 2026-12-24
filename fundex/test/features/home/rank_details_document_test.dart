import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/data/rank_details_document.dart';

void main() {
  test('rank details accepts the bundled App HTML', () {
    final html = File('assets/banner-h5/ranks.html').readAsStringSync();
    expect(validateRankDetailsDocument(html), html);
  });

  test('rank details rejects the website shell even on HTTP 200', () {
    for (final html in [
      null,
      '<html><title>STELLAVIA</title></html>',
      'window.StellaRankDetails',
      'window.receiveRankDetails',
    ]) {
      expect(() => validateRankDetailsDocument(html), throwsFormatException);
    }
  });
}
