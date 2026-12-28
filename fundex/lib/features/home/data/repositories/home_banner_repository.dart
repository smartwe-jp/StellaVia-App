import 'dart:convert';

import 'package:core_storage/core_storage.dart';

import '../../domain/entities/home_banner.dart';

class HomeBannerRepository {
  HomeBannerRepository({
    required this.manifest,
    required this.fetch,
    required this.storage,
    required this.loadBundled,
    this.useRemoteCacheOnFailure = true,
  });

  final Uri manifest;
  final bool useRemoteCacheOnFailure;
  final Future<String> Function(Uri) fetch;
  final KeyValueStorage storage;
  final Future<String> Function() loadBundled;
  Future<List<HomeBanner>>? _pending;
  List<HomeBanner>? _lastRemote;

  Future<List<HomeBanner>> load() =>
      _pending ??= _load().whenComplete(() => _pending = null);

  Future<List<HomeBanner>> _load() async {
    final key = 'home_banners.v1.$manifest';
    try {
      final raw = await fetch(manifest);
      final items = _parse(
        raw,
        revision: DateTime.now().microsecondsSinceEpoch,
      );
      if (!useRemoteCacheOnFailure) return items;
      _lastRemote = items;
      try {
        await storage.write(
          key,
          jsonEncode([
            for (final item in items)
              {
                'id': item.id,
                'image': item.image,
                'url': item.url,
                'action': item.action.name,
              },
          ]),
        );
      } on Exception {
        // The current response remains usable when persistence fails.
      }
      return items;
    } on Exception {
      if (!useRemoteCacheOnFailure) return _parse(await loadBundled());
      if (_lastRemote case final items?) return items;
      try {
        final saved = await storage.read(key);
        if (saved != null) return _lastRemote = _parse(saved);
      } on Exception {
        // An unavailable or outdated cache falls back to the bundled manifest.
      }
      return _parse(await loadBundled());
    }
  }

  List<HomeBanner> _parse(String raw, {int? revision}) {
    final rows = jsonDecode(raw);
    if (rows is! List) throw const FormatException('Expected a banner list.');
    final ids = <String>{};
    return [
      for (final row in rows)
        if (row case {
          'id': final String id,
          'image': final String image,
          'url': final String url,
        } when id.trim().isNotEmpty && ids.add(id))
          HomeBanner(
            id,
            _location(image, revision),
            _location(url, revision),
            action: row['action'] == 'register'
                ? HomeBannerAction.register
                : HomeBannerAction.page,
          )
        else
          throw const FormatException('Invalid or duplicate banner entry.'),
    ];
  }

  String _location(String raw, int? revision) {
    final value = raw.trim();
    if (value.startsWith('assets/')) return value;
    final target = manifest.resolve(value);
    if (value.isEmpty || !target.isScheme('https') || target.host.isEmpty) {
      throw const FormatException('Expected an HTTPS URL or bundled asset.');
    }
    // Update our hosted resources together. External destinations can be signed.
    if (revision != null && target.origin == manifest.origin) {
      final query = target.query;
      return target
          .replace(
            query: '${query.isEmpty ? '' : '$query&'}_bannerRev=$revision',
          )
          .toString();
    }
    return target.toString();
  }
}
