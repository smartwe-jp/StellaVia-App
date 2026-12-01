import 'dart:async';
import 'dart:ui' as ui;

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/providers/home_banners_provider.dart';
import 'package:fundex/features/home/presentation/widgets/home_service_banners.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  testWidgets(
    'keeps banner pixels while the manifest and replacement image load',
    (tester) async {
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder);
      final picture = recorder.endRecording();
      final oldImage = picture.toImageSync(1, 1);
      final newImage = picture.toImageSync(2, 2);
      picture.dispose();
      final pending = Completer<ImageInfo>();
      final cache = PaintingBinding.instance.imageCache;
      for (final name in ['old.png', 'next.png']) {
        final key = NetworkImage('https://example.test/$name');
        cache.putIfAbsent(
          key,
          () => OneFrameImageStreamCompleter(
            name == 'old.png'
                ? Future.value(ImageInfo(image: oldImage))
                : pending.future,
          ),
        );
      }
      final nextManifest = Completer<List<HomeBanner>>();
      var requests = 0;
      final container = ProviderContainer(
        overrides: [
          homeBannersProvider.overrideWith(
            (_) async => ++requests == 1
                ? [
                    const HomeBanner(
                      'a',
                      'https://example.test/old.png',
                      '/old',
                    ),
                  ]
                : nextManifest.future,
          ),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: HomeServiceBanners()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final raw = find.byType(RawImage);
      final oldFrame = tester.widget<RawImage>(raw).image;
      expect(oldFrame, isNotNull);
      container.invalidate(homeBannersProvider);
      await tester.pump();
      expect(tester.widget<RawImage>(raw).image, same(oldFrame));
      nextManifest.complete([
        const HomeBanner('a', 'https://example.test/next.png', '/next'),
      ]);
      await tester.pump();
      await tester.pump();
      expect(tester.widget<RawImage>(raw).image, same(oldFrame));
      pending.complete(ImageInfo(image: newImage));
      await tester.pumpAndSettle();
      expect(tester.widget<RawImage>(raw).image?.width, 2);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
