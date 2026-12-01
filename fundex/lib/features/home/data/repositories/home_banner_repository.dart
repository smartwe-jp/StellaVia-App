import 'dart:convert';

import 'package:core_storage/core_storage.dart';

import '../../domain/entities/home_banner.dart';

class HomeBannerRepository {
  HomeBannerRepository({
    required this.manifest,
    required this.fetch,
    required this.storage,
    required this.loadBundled,
  });

  final Uri manifest;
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
      final items = _parse(raw);
      _lastRemote = items;
      try {
        await storage.write(key, raw);
      } on Exception {
        // The current response remains usable when persistence fails.
      }
      return items;
    } on Exception {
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

  List<HomeBanner> _parse(String raw) {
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
          HomeBanner(id, _location(image), _location(url))
        else
          throw const FormatException('Invalid or duplicate banner entry.'),
    ];
  }

  String _location(String raw) {
    final value = raw.trim();
    if (value.startsWith('assets/')) return value;
    final target = manifest.resolve(value);
    if (value.isEmpty || !target.isScheme('https') || target.host.isEmpty) {
      throw const FormatException('Expected an HTTPS URL or bundled asset.');
    }
    return target.toString();
  }
}
