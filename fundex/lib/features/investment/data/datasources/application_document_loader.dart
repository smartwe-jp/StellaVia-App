import 'dart:typed_data';
import 'package:dio/dio.dart';

Future<Uint8List> loadApplicationDocument(String url) async {
  final uri = Uri.parse(url);
  if (!uri.isScheme('https') && !uri.isScheme('http')) {
    throw const FormatException('Invalid PDF URL');
  }
  final client = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  try {
    final response = await client.getUri<List<int>>(
      uri,
      options: Options(responseType: ResponseType.bytes),
    );
    final bytes = response.data;
    if (bytes == null || bytes.isEmpty) {
      throw const FormatException('Empty PDF');
    }
    return bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
  } finally {
    client.close();
  }
}
