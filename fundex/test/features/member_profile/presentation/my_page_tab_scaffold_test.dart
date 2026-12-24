import 'dart:async';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/widgets/my_page_tab_scaffold.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  testWidgets('My Page keeps navigation fixed during refresh and scrolling', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    tester.view.padding = const FakeViewPadding(top: 47);
    addTearDown(tester.view.reset);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    final pending = Completer<void>();
    int refreshes = 0, notifications = 0, settings = 0;
    const locale = Locale('ja');
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        theme: AppThemeFactory.light(
          locale: locale,
        ).copyWith(platform: TargetPlatform.iOS),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: MyPageTabScaffold(
          unread: 48,
          onNotifications: () => notifications++,
          onSettings: () => settings++,
          onRefresh: () {
            refreshes++;
            return pending.future;
          },
          scrollController: controller,
          children: const [SizedBox(height: 1400)],
        ),
      ),
    );
    await tester.pumpAndSettle();
    final list = find.byKey(const Key('profile_tab_content'));
    final l = AppLocalizations.of(tester.element(list));
    final bell = find.byTooltip(l.notificationsTitle);
    final gear = find.byTooltip(l.mainTabSettings);
    final controls = [find.text(l.mainTabProfile), bell, find.text('48'), gear];
    final initial = controls.map(tester.getCenter).toList();
    expect(tester.getTopLeft(list).dy, 47 + 52);
    final gesture = await tester.startGesture(tester.getCenter(list));
    await gesture.moveBy(const Offset(0, 40));
    await tester.pump();
    await gesture.moveBy(const Offset(0, 300));
    await tester.pump();
    expect(controls.map(tester.getCenter), initial);
    await gesture.up();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(refreshes, 1);
    expect(
      tester.getTopLeft(find.byType(RefreshProgressIndicator)).dy,
      greaterThanOrEqualTo(99),
    );
    pending.complete();
    await tester.pumpAndSettle();
    await tester.drag(list, const Offset(0, -240));
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
    expect(controls.map(tester.getCenter), initial);
    await tester.tap(bell);
    await tester.tap(gear);
    expect([notifications, settings], [1, 1]);
  });
}
