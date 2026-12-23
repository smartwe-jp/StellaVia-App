import 'package:dio/dio.dart';

Uri tutorialDocumentUri(String oaBaseUrl) =>
    Uri.parse(oaBaseUrl).resolve('/c-assets/banners/pages/tutorial.html');

bool isTutorialDocument(String html) =>
    html.contains('<meta name="stellavia-tutorial" content="1">');

// Public document fetch. Keep session headers and API interceptors out of H5.
Future<String?> fetchTutorialDocument(Uri uri) async {
  if (!uri.isScheme('https')) return null;
  final client = Dio(
    BaseOptions(
      responseType: ResponseType.plain,
      followRedirects: false,
      headers: {'Cache-Control': 'no-cache'},
    ),
  );
  try {
    final response = await client
        .getUri<String>(
          uri.replace(
            queryParameters: {
              'v': DateTime.now().millisecondsSinceEpoch.toString(),
            },
          ),
        )
        .timeout(const Duration(seconds: 4));
    final html = response.data;
    return response.statusCode == 200 &&
            html != null &&
            isTutorialDocument(html)
        ? html
        : null;
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}
