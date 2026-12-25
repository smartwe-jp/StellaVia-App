import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/home/presentation/widgets/home_redesign_header.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('home menu expands and returns to its button on close or back', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(top: 47);
    addTearDown(tester.view.resetPadding);
    const locale = Locale('ja');
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) =>
              const Scaffold(body: HomeTabHeader(isAuthenticated: false)),
        ),
        GoRoute(
          path: '/guest-guide/funds',
          builder: (_, _) => const Scaffold(body: Text('funds')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          isAuthenticatedProvider.overrideWithValue(const AsyncData(false)),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          locale: locale,
          theme: AppThemeFactory.light(locale: locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    final menu = find.byIcon(Icons.menu);
    final center = tester.getCenter(menu);
    final close = find.byIcon(Icons.close);
    Rect reveal() {
      final oval = find.ancestor(of: close, matching: find.byType(ClipOval));
      return tester
          .widget<ClipOval>(oval)
          .clipper!
          .getClip(tester.getSize(oval));
    }

    for (final systemBack in [false, true]) {
      await tester.tap(menu);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 190));
      final halfway = reveal();
      expect((halfway.center - center).distance, lessThan(0.01));
      expect(halfway.width, greaterThan(0));
      await tester.pumpAndSettle();
      expect(reveal().width, greaterThan(halfway.width));
      if (systemBack) {
        await tester.binding.handlePopRoute();
      } else {
        await tester.tap(close);
      }
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect((reveal().center - center).distance, lessThan(0.01));
      expect(reveal().width, closeTo(halfway.width, 1));
      await tester.pumpAndSettle();
      expect(close, findsNothing);
      expect(menu, findsOneWidget);
    }
    await tester.tap(menu);
    await tester.pumpAndSettle();
    final title = AppLocalizations.of(
      tester.element(close),
    ).homeMemberFundsTitle;
    await tester.tap(find.text(title));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.text('funds'), findsNothing);
    expect(close, findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('funds'), findsOneWidget);
    expect(close, findsNothing);
  });
}
