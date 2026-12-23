import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/guest_onboarding/data/tutorial_document.dart';
import 'package:fundex/features/guest_onboarding/presentation/support/tutorial_state.dart';

void main() {
  test('tutorial uses OA origin and rejects unrelated website responses', () {
    expect(
      tutorialDocumentUri('https://oa.example:8443/api/v1').toString(),
      'https://oa.example:8443/c-assets/banners/pages/tutorial.html',
    );
    expect(isTutorialDocument('<html><body>Homepage</body></html>'), isFalse);
  });

  test('upload and offline tutorial contain the same standalone document', () {
    final bundled = File('assets/banner-h5/tutorial.html').readAsStringSync();
    expect(isTutorialDocument(bundled), isTrue);
    expect(
      bundled ==
          File(
            '../exports/home-banners/banners/pages/tutorial.html',
          ).readAsStringSync(),
      isTrue,
    );
    expect(bundled.contains('window.StellaTutorial'), isTrue);
  });

  test('native controls follow the reported page count and skip flag', () {
    final middle = TutorialState.parse(
      '{"index":1,"count":4,"dark":false,"skip":true}',
    )!;
    expect(middle.skip, isTrue);
    expect(middle.last, isFalse);
    final last = TutorialState.parse(
      '{"index":3,"count":4,"dark":true,"skip":false}',
    )!;
    expect(last.last, isTrue);
    expect(last.dark, isTrue);
    expect(last.skip, isFalse);
  });

  test('ignore invalid pages and unexpected bridge requests', () {
    for (final message in [
      'invalid',
      '{"action":"finish"}',
      '{"index":-1,"count":3,"dark":false,"skip":true}',
      '{"index":3,"count":3,"dark":false,"skip":true}',
      '{"index":0,"count":1,"dark":false,"skip":1}',
    ]) {
      expect(TutorialState.parse(message), isNull);
    }
  });
}
