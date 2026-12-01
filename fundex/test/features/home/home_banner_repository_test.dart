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
      expect(item.image, 'https://example.org/app/images/event.png');
      expect(item.url, 'https://example.org/summer');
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
