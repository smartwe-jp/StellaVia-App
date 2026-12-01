import 'dart:async';
import 'dart:convert';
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
