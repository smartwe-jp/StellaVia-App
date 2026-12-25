import 'home_banner_document.dart';

/// Some OA environments serve the website shell with HTTP 200 for missing H5 files.
String validateRankDetailsDocument(String? html) {
  if (html == null ||
      !html.contains('StellaRankDetails') ||
      !html.contains('receiveRankDetails')) {
    throw const FormatException('Missing app rank details bridge');
  }
  return html;
}

Future<String> fetchRankDetailsDocument(Uri uri) =>
    fetchHomeBannerDocument(uri, validateRankDetailsDocument);
