import 'package:flutter/services.dart';

/// Mirrors native history without duplicating URLs, redirects or SPA entries.
class WebViewerHistory {
  WebViewerHistory({required this.canGoBack, required this.goBack});

  final Future<bool> Function() canGoBack;
  final Future<void> Function() goBack;
  int _revision = 0;
  bool _available = false;
  bool get available => _available;

  bool update(bool value) {
    _revision++;
    if (_available == value) return false;
    _available = value;
    return true;
  }

  Future<bool> refresh() async {
    final revision = ++_revision;
    try {
      final result = await canGoBack();
      return revision == _revision && update(result);
    } on PlatformException {
      // A transient platform error must not discard an existing back target.
      return false;
    }
  }

  /// Recheck at tap time, since URL notifications can precede history updates.
  Future<bool> tryBack() async {
    try {
      if (!await canGoBack()) return false;
      await goBack();
      return true;
    } on PlatformException {
      // Leave the explicit close action available if navigation failed.
      return available;
    }
  }
}
