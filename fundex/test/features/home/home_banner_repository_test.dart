import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fundex/app/config/environment_provider.dart';
import 'package:fundex/features/home/presentation/providers/home_banners_provider.dart';
import 'package:core_storage/core_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/data/repositories/home_banner_repository.dart';

void main() {
  const bundled =
      '[{"id":"base","image":"assets/images/base.png","url":"assets/banner-h5/base.html"}]';
  const remote =
      '[{"id":"event","image":"images/event.png","url":"/summer","showOnHome":false}]';
  final uri = Uri.parse('https://example.org/app/home_banners.json');
  late InMemoryKeyValueStorage storage;
  setUp(() => storage = InMemoryKeyValueStorage());
  HomeBannerRepository repository(Future<String> Function(Uri) fetch) =>
      HomeBannerRepository(
        manifest: uri,
        fetch: fetch,
        storage: storage,
        loadBundled: () async => bundled,
      );

  test(
    'exported images and pages resolve on each configured OA origin',
    () async {
      final export = await File(
        '../exports/home-banners/home_banners.json',
      ).readAsString();
      for (final base in [
        'https://testoa.gutingjun.com/api',
        'https://stellavia.co.jp/api',
        'https://example.org:8443/custom/api',
      ]) {
        final scope = ProviderContainer(
          overrides: [oaApiBaseUrlProvider.overrideWithValue(base)],
        );
        addTearDown(scope.dispose);
        final manifest = scope.read(homeBannerManifestProvider);
        expect(
          manifest.toString(),
          '${Uri.parse(base).origin}/c-assets/home_banners.json',
        );
        final items = await HomeBannerRepository(
          manifest: manifest,
          storage: storage,
          fetch: (_) async => export,
          loadBundled: () async => bundled,
        ).load();
        expect(items.length, 3);
        expect(items.first.action, HomeBannerAction.register);
        for (final item in items) {
          for (final (url, dir) in [
            (item.image, 'images'),
            (item.url, 'pages'),
          ]) {
            final target = Uri.parse(url);
            expect(target.origin, manifest.origin);
            expect(target.path, startsWith('/c-assets/banners/$dir/'));
          }
        }
      }
    },
  );
  test(
    'shares an in-flight request and resolves hosted media and links',
    () async {
      final response = Completer<String>();
      var calls = 0;
      final repo = repository((target) {
        expect(target, uri);
        calls++;
        return response.future;
      });
      final first = repo.load();
      final second = repo.load();
      response.complete(remote);
      final item = (await first).single;
      expect((await second).single.id, 'event');
      expect(calls, 1);
      expect(Uri.parse(item.image).path, '/app/images/event.png');
      expect(Uri.parse(item.url).path, '/summer');
    },
  );
  test(
    'registration survives cached config and other actions use the URL',
    () async {
      const config =
          '[{"id":"a","image":"a.png","url":"a.html","action":"register"},'
          '{"id":"b","image":"b.png","url":"b.html","action":"unknown"}]';
      await repository((_) async => config).load();
      final cached = await repository(
        (_) async => throw TimeoutException('offline'),
      ).load();
      expect(cached.first.action, HomeBannerAction.register);
      expect(cached.last.action, HomeBannerAction.page);
      expect(Uri.parse(cached.first.url).path, '/app/a.html');
      expect(
        (await repository((_) async => remote).load()).single.action,
        HomeBannerAction.page,
      );
    },
  );

  test(
    'each successful manifest refresh versions hosted files together',
    () async {
      const config =
          '[{"id":"a","image":"image.png?v=3","url":"page.html#details"},{"id":"b","image":"assets/image.png","url":"https://other.org/event?sig=abc"}]';
      final repo = repository((_) async => config);
      final first = (await repo.load()).first;
      final next = await repo.load();
      final image = Uri.parse(next.first.image);
      final page = Uri.parse(next.first.url);
      expect(image.queryParameters['v'], '3');
      expect(page.fragment, 'details');
      expect(image.queryParameters['_bannerRev'], isNotNull);
      expect(
        page.queryParameters['_bannerRev'],
        image.queryParameters['_bannerRev'],
      );
      expect(first.image, isNot(next.first.image));
      expect(next.last.image, 'assets/image.png');
      expect(next.last.url, 'https://other.org/event?sig=abc');
      final cached = await repository(
        (_) async => throw TimeoutException('offline'),
      ).load();
      expect(cached.first.image, next.first.image);
    },
  );
  test(
    'network failure uses bundled first, then disk cache on next launch',
    () async {
      Future<String> offline(Uri _) async => throw TimeoutException('offline');
      expect(
        (await repository(offline).load()).single.url,
        'assets/banner-h5/base.html',
      );
      await repository((_) async => remote).load();
      expect((await repository(offline).load()).single.id, 'event');
    },
  );
  test(
    'test environments fall back to bundled images and HTML even after remote success',
    () async {
      final local = await File(
        'assets/content/home_banners.json',
      ).readAsString();
      var reply = remote;
      final repo = HomeBannerRepository(
        manifest: uri,
        storage: storage,
        useRemoteCacheOnFailure: false,
        fetch: (_) async {
          if (reply.isEmpty) throw TimeoutException('offline');
          return reply;
        },
        loadBundled: () async => local,
      );
      await repository((_) async => remote).load(); // Existing disk cache.
      expect((await repo.load()).single.id, 'event');
      for (final failure in ['', '<html>404 Not Found</html>']) {
        reply = failure;
        final items = await repo.load();
        expect(items.map((item) => item.id), ['campaign', 'features', 'miles']);
        expect(items.first.action, HomeBannerAction.register);
        for (final item in items) {
          expect(item.image, startsWith('assets/images/'));
          expect(item.url, startsWith('assets/banner-h5/'));
          expect(
            File(item.image).existsSync() && File(item.url).existsSync(),
            isTrue,
          );
        }
      }
    },
  );
  test(
    'keeps every entry in manifest order including legacy hidden entries',
    () async {
      final ids = ['z', 'faq', 'new', 'fund-campaign', 'a', 'event', 'more'];
      final raw = jsonEncode([
        for (final id in ids)
          {
            'id': id,
            'image': 'image.png',
            'url': 'page.html',
            'showOnHome': false,
          },
      ]);
      expect(
        (await repository((_) async => raw).load()).map((item) => item.id),
        ids,
      );
    },
  );
  test('rejects malformed updates; a valid empty list persists', () async {
    var raw = remote;
    final repo = repository((_) async => raw);
    await repo.load();
    for (final invalid in [
      '<html>',
      '{}',
      '[{}]',
      '[{"id":"x","image":"x","url":"javascript:bad"}]',
    ]) {
      raw = invalid;
      expect((await repo.load()).single.id, 'event');
    }
    raw = '[]';
    expect(await repo.load(), isEmpty);
    expect(await repository((_) async => '<html>').load(), isEmpty);
  });
}
