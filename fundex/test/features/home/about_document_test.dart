import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/data/home_banner_document.dart';

void main() {
  test('accepts the App About page and rejects an OA website shell', () {
    final html = File('assets/banner-h5/about.html').readAsStringSync();
    expect(validateAboutDocument(html), html);
    expect(
      () => validateAboutDocument(
        '<html><body><div id="app"></div></body></html>',
      ),
      throwsFormatException,
    );
  });
}
