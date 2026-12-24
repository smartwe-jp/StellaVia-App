import 'package:dio/dio.dart';

/// Some OA environments serve the website shell with HTTP 200 for missing H5 files.
String validateRankDetailsDocument(String? html) {
  if (html == null ||
      !html.contains('StellaRankDetails') ||
      !html.contains('receiveRankDetails')) {
    throw const FormatException('Missing app rank details bridge');
  }
  return html;
}

Future<String> fetchRankDetailsDocument(Uri uri) async {
  final client = Dio(
    BaseOptions(
      responseType: ResponseType.plain,
      followRedirects: false,
      validateStatus: (status) => status == 200,
      headers: {'Cache-Control': 'no-cache'},
    ),
  );
  try {
    final response = await client
        .getUri<String>(uri)
        .timeout(const Duration(seconds: 4));
    return validateRankDetailsDocument(response.data);
  } finally {
    client.close(force: true);
  }
}
