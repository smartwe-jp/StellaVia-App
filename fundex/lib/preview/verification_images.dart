import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'verification_scenario.dart';

class VerificationBinding extends WidgetsFlutterBinding {
  @override
  VerificationImages createImageCache() => VerificationImages();
}

class VerificationImages extends ImageCache {
  int _nextId = 0;
  final _photos = <String, Uint8List>{};

  String store(Uint8List bytes) {
    final url = '$previewImageBase${_nextId++}';
    _photos[url] = bytes;
    return url;
  }

  void discard(Iterable<String> urls) {
    for (final url in urls) {
      _photos.remove(url);
      evict(NetworkImage(url));
    }
  }

  Future<ui.Codec> _decode(String url) async {
    final bytes = _photos[url];
    if (bytes != null) return ui.instantiateImageCodec(bytes);
    final side = url.substring(previewImageBase.length);
    if (!const {'front', 'back', 'tilt'}.contains(side)) {
      throw StateError('Expired preview');
    }
    final data = await rootBundle.load(
      'assets/images/id-examples/license-$side.jpg',
    );
    return ui.instantiateImageCodec(Uint8List.sublistView(data));
  }

  // Keep the real upload tile and full-screen viewer, without an HTTP server.
  @override
  ImageStreamCompleter? putIfAbsent(
    Object key,
    ImageStreamCompleter Function() loader, {
    ImageErrorListener? onError,
  }) {
    if (key is NetworkImage && key.url.startsWith(previewImageBase)) {
      return super.putIfAbsent(
        key,
        () => MultiFrameImageStreamCompleter(
          codec: _decode(key.url),
          scale: key.scale,
        ),
        onError: onError,
      );
    }
    return super.putIfAbsent(key, loader, onError: onError);
  }
}
