import 'dart:ui' as ui;
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'preview/hotel_preview.dart';
import 'preview/hotel_preview_repository.dart';

void main() {
  if (!kDebugMode) throw UnsupportedError('Debug preview only');
  _HotelBinding();
  const page = String.fromEnvironment('HOTEL_PAGE', defaultValue: 'home');
  runApp(HotelPreview(page: HotelPreviewPage.values.byName(page)));
}

class _HotelBinding extends WidgetsFlutterBinding {
  @override
  ImageCache createImageCache() => _HotelImages();
}

// Supply the bundled samples under the exact keys used by AppRemoteImage.
class _HotelImages extends ImageCache {
  final _assets = {
    for (final (index, asset) in previewHotelAssets.indexed)
      appCachedImageProvider(previewHotelImage(index))!: asset,
  };

  @override
  ImageStreamCompleter? putIfAbsent(
    Object key,
    ImageStreamCompleter Function() loader, {
    ImageErrorListener? onError,
  }) {
    final asset = _assets[key];
    if (asset == null) return super.putIfAbsent(key, loader, onError: onError);
    return super.putIfAbsent(
      key,
      () => MultiFrameImageStreamCompleter(
        codec: rootBundle
            .load(asset)
            .then(
              (data) => ui.instantiateImageCodec(Uint8List.sublistView(data)),
            ),
        scale: 1,
      ),
      onError: onError,
    );
  }
}
