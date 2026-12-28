import 'dart:async';

import 'package:core_ui_kit/src/web_viewer_history.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'article back visits the previous article and list before exiting',
    () async {
      final pages = ['list', 'article', 'related'];
      final history = WebViewerHistory(
        canGoBack: () async => pages.length > 1,
        goBack: () async {
          pages.removeLast();
        },
      );
      expect(await history.refresh(), isTrue);
      expect(await history.tryBack(), isTrue);
      expect(pages.last, 'article');
      expect(await history.refresh(), isFalse);
      expect(history.available, isTrue);
      expect(await history.tryBack(), isTrue);
      expect(pages.last, 'list');
      expect(await history.refresh(), isTrue);
      expect(history.available, isFalse);
      expect(await history.tryBack(), isFalse);
    },
  );

  test('a late query cannot undo a WebKit history update', () async {
    final pending = Completer<bool>();
    final history = WebViewerHistory(
      canGoBack: () => pending.future,
      goBack: () async {},
    );
    final stale = history.refresh();
    history.update(true);
    pending.complete(false);
    expect(await stale, isFalse);
    expect(history.available, isTrue);
  });

  test('the latest native history wins across redirects', () async {
    final pending = Completer<bool>();
    var first = true;
    final history = WebViewerHistory(
      canGoBack: () => first ? pending.future : Future.value(false),
      goBack: () async => fail('no history'),
    );
    final stale = history.refresh();
    first = false;
    await history.refresh();
    pending.complete(true);
    expect(await stale, isFalse);
    expect(history.available, isFalse);
    expect(await history.tryBack(), isFalse);
  });

  test('a failed back action does not close an article', () async {
    final history = WebViewerHistory(
      canGoBack: () async => true,
      goBack: () async => throw PlatformException(code: 'navigation'),
    );
    await history.refresh();
    expect(await history.tryBack(), isTrue);
    expect(history.available, isTrue);
  });
}
