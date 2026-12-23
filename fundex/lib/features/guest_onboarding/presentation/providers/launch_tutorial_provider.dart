import 'package:core_storage/core_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/storage/app_storage_providers.dart';

final launchTutorialProvider = Provider(
  (ref) => LaunchTutorial(ref.watch(sharedPrefsStorageProvider)),
);

class LaunchTutorial {
  LaunchTutorial(this._storage);

  static const _key = 'launch_tutorial_seen';
  final KeyValueStorage _storage;
  bool _shown = false;

  Future<bool> shouldShow() async {
    if (_shown) return false;
    try {
      final seen = await _storage
          .read(_key)
          .timeout(const Duration(seconds: 1));
      return !_shown && seen == null;
    } catch (_) {
      // A preferences failure must never block startup.
      return false;
    }
  }

  Future<void> markShown() async {
    if (_shown) return;
    _shown = true;
    try {
      await _storage.write(_key, '1');
    } catch (_) {
      // Keep the in-memory guard even when the device cannot persist it.
    }
  }
}
