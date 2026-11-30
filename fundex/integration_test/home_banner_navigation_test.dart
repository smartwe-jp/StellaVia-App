import 'package:fundex/features/hotel_booking/presentation/support/hotel_detail_route_args.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/pages/home_banner_page.dart';
import 'package:fundex/features/home/presentation/widgets/home_service_banners.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/features/settings/presentation/pages/settings_faq_page.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'settings FAQ opens the bundled web page and returns to its caller',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/profile/settings',
        routes: [
          GoRoute(
            path: '/profile/settings',
            builder: (context, _) => Scaffold(
              body: TextButton(
                onPressed: () => context.push('/profile/settings/faq'),
                child: Text(AppLocalizations.of(context).menuItemFaqHelp),
              ),
            ),
            routes: [
              GoRoute(path: 'faq', builder: (_, _) => const SettingsFaqPage()),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('ja'),
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(TextButton));
      await tester.pumpAndSettle();
      final web = tester
          .widget<WebViewWidget>(find.byType(WebViewWidget))
          .platform
          .params
          .controller;
      final title = await web.runJavaScriptReturningResult(
        'document.querySelector("h1").textContent',
      );
      expect(title.toString(), contains('よくあるご質問'));
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      expect(router.state.uri.path, '/profile/settings');
      expect(find.byType(WebViewWidget), findsNothing);
    },
  );

  testWidgets('bundled banner H5 hands hotel links to the app router', (
    tester,
  ) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: HomeServiceBanners()),
        ),
        GoRoute(
          path: '/home/banner/:id',
          builder: (_, state) =>
              HomeBannerPage(id: state.pathParameters['id']!),
        ),
        GoRoute(
          path: '/hotel-booking',
          builder: (_, state) => Scaffold(body: Text(state.uri.path)),
          routes: [
            GoRoute(
              path: ':id',
              builder: (_, state) {
                final args = state.extra;
                final miles =
                    args is HotelDetailRouteArgs &&
                    args.mode == HotelBookingMode.hostMiles;
                return Scaffold(
                  body: Text(
                    miles ? '${state.uri.path} (miles)' : state.uri.path,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('ja'),
          theme: AppThemeFactory.light(locale: const Locale('ja')),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(HomeServiceBanners)),
    );
    Future<void> openBanner() async {
      if (find
          .bySemanticsLabel(l.featuresDetailTitle)
          .hitTestable()
          .evaluate()
          .isEmpty) {
        await tester.drag(find.byType(PageView), const Offset(-360, 0));
        await tester.pumpAndSettle();
      }
      await tester.tap(
        find.bySemanticsLabel(l.featuresDetailTitle).hitTestable(),
      );
      await tester.pumpAndSettle();
    }

    Future<void> click(String selector) async {
      final web = tester
          .widget<WebViewWidget>(find.byType(WebViewWidget))
          .platform
          .params
          .controller;
      for (var i = 0; i < 100; i++) {
        final clicked = await web.runJavaScriptReturningResult(
          "(() => { const link = document.querySelector('$selector'); if (!link) return false; link.click(); return true; })()",
        );
        if (clicked.toString() == 'true' || clicked.toString() == '1') return;
        await tester.pump(const Duration(milliseconds: 100));
      }
      fail('Missing link: $selector');
    }

    await openBanner();
    await click(r'a[href$="/hotels/39"]');
    await tester.pumpAndSettle();
    expect(find.text('/hotel-booking/39 (miles)'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('/hotel-booking'), findsOneWidget);
    expect(router.canPop(), isFalse);
    expect(find.byType(WebViewWidget, skipOffstage: false), findsNothing);
    router.go('/');
    await tester.pumpAndSettle();
    await openBanner();
    await click(r'a[href$="/hotels"]');
    await tester.pumpAndSettle();
    expect(find.text('/hotel-booking/host-miles'), findsOneWidget);
    expect(find.byType(WebViewWidget, skipOffstage: false), findsNothing);
  });
}
