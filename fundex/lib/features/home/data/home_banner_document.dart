import 'package:dio/dio.dart';

String validateAboutDocument(String? html) {
  // Missing OA assets can return a successful response containing the Web SPA.
  if (html == null ||
      !(html.contains('data-stellavia-page="about"') ||
          (html.contains('ABOUT US') && html.contains('STELLAVIA SCHEME')))) {
    throw const FormatException('Missing App about document');
  }
  return html;
}

Future<String> fetchHomeBannerDocument(
  Uri uri,
  String Function(String?) validate,
) async {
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
    return validate(response.data);
  } finally {
    client.close(force: true);
  }
}
