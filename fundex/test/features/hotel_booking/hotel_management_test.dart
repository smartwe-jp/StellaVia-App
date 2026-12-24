import 'dart:convert';
import 'package:fundex/features/hotel_booking/domain/usecases/fetch_hotel_today_checkins_usecase.dart';
import 'package:fundex/features/hotel_booking/domain/entities/hotel_models.dart';
import 'package:fundex/features/hotel_booking/domain/usecases/fetch_hotel_order_list_usecase.dart';
import 'package:fundex/features/hotel_booking/presentation/providers/hotel_booking_providers.dart';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_models.dart';
import 'package:fundex/features/host_miles/domain/repositories/host_miles_repository.dart';
import 'package:fundex/features/host_miles/presentation/providers/host_miles_providers.dart';
import 'package:fundex/features/hotel_booking/presentation/providers/hotel_management_providers.dart';
import 'package:fundex/features/hotel_booking/presentation/pages/hotel_management_page.dart';

class _TodayCheckIns implements FetchHotelTodayCheckInsUseCase {
  List<HotelTodayCheckIn> items = [];
  bool offline = false;
  @override
  Future<List<HotelTodayCheckIn>> call({required String languageCode}) async {
    if (offline) throw StateError('offline');
    return items;
  }
}

class FakeMiles extends HostMilesRepository {
  var calls = 0;
  var fail = false;
  @override
  Future<HostMilesTier> fetchTier() async {
    calls++;
    if (fail) throw StateError('offline');
    return HostMilesTier(currentBookingRooms: calls, maxRooms: 3);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _BookedOrders implements FetchHotelOrderListUseCase {
  final pages = <int>[];
  @override
  Future<HotelOrderListResult> call({
    required String languageCode,
    required HotelOrderStatusFilter status,
    int page = 1,
    int limit = 5,
  }) async {
    expect(status, HotelOrderStatusFilter.awaitingPayment);
    expect(limit, 5);
    pages.add(page);
    final dates = page == 1
        ? ['2000-01-01', '2098-01-01', '2098-02-01', '2099-12-01']
        : ['2099-01-01'];
    return HotelOrderListResult(
      page: page,
      limit: limit,
      totalCount: 5,
      orders: [
        for (final date in dates)
          HotelOrderSummary(
            id: date,
            hotelName: 'Test hotel',
            buildingName: '',
            hotelImageUrl: '',
            hotelAddress: '',
            checkIn: date,
            checkOut: date,
            bookingOrderTime: '',
            paymentStatus: '',
            paymentStatusCode: date == '2099-12-01' ? 45 : 40,
            orderStatus: '',
            orderStatusCode: switch (date) {
              '2098-01-01' => 5,
              '2098-02-01' => 1,
              '2099-01-01' => 3,
              _ => 2,
            },
            payCode: '',
            totalAmount: null,
            canPay: false,
            canRefund: false,
          ),
      ],
    );
  }
}

final account = StateProvider<(String?, int?, String)?>((ref) => null);
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final e in manifest) {
      final loader = FontLoader(e['family'] as String);
      for (final f in e['fonts']) {
        loader.addFont(rootBundle.load(f['asset'] as String));
      }
      await loader.load();
    }
  });
  test(
    'private tier data stays isolated and cached after transient failure',
    () async {
      final fake = FakeMiles();
      final c = ProviderContainer(
        overrides: [
          hotelManagementIdentityProvider.overrideWith(
            (ref) => ref.watch(account),
          ),
          hostMilesRepositoryProvider.overrideWithValue(fake),
        ],
      );
      addTearDown(c.dispose);
      c.listen(hotelManagementTierProvider, (_, __) {});
      await Future<void>.delayed(Duration.zero);
      expect(fake.calls, 0);
      c.read(account.notifier).state = ('A', 1, 'A');
      c.read(hotelManagementTierProvider);
      await c.read(hotelManagementTierResourceProvider(('A', 1, 'A')).future);
      expect(
        c.read(hotelManagementTierProvider).valueOrNull?.currentBookingRooms,
        1,
      );
      fake.fail = true;
      c.invalidate(hotelManagementTierResourceProvider(('A', 1, 'A')));
      await expectLater(
        c.read(hotelManagementTierResourceProvider(('A', 1, 'A')).future),
        throwsStateError,
      );
      expect(
        c.read(hotelManagementTierProvider).valueOrNull?.currentBookingRooms,
        1,
      );
      c.read(account.notifier).state = ('B', 2, 'B');
      expect(c.read(hotelManagementTierProvider).valueOrNull, isNull);
      c.read(account.notifier).state = null;
      expect(c.read(hotelManagementTierProvider).valueOrNull, isNull);
    },
  );
  test(
    'unpaid reservations exclude paid and cancelled orders across pages',
    () async {
      final orders = _BookedOrders();
      final c = ProviderContainer(
        overrides: [
          fetchHotelOrderListUseCaseProvider.overrideWithValue(orders),
          hotelLocaleLanguageCodeProvider.overrideWithValue('JP'),
        ],
      );
      addTearDown(c.dispose);
      final stay = await c.read(
        hotelUnpaidOrdersResourceProvider('member').future,
      );
      expect(stay.map((o) => o.id), ['2000-01-01', '2098-02-01', '2099-01-01']);
      expect(orders.pages, [1, 2]);
    },
  );
  test(
    'management check-ins survive a refresh failure and clear on retry',
    () async {
      final checkIns = _TodayCheckIns()
        ..items = [
          const HotelTodayCheckIn(
            id: 'stay',
            hotelName: 'Hotel',
            buildingName: '',
            hotelImageUrl: '',
            hotelAddress: '',
            checkIn: '',
            checkOut: '',
            orderStatus: '',
            orderStatusCode: null,
            paymentStatus: '',
            paymentStatusCode: null,
            totalAmount: null,
            roomNo: '',
            checkedIn: false,
          ),
        ];
      final c = ProviderContainer(
        overrides: [
          fetchHotelTodayCheckInsUseCaseProvider.overrideWithValue(checkIns),
          hotelLocaleLanguageCodeProvider.overrideWithValue('JP'),
        ],
      );
      addTearDown(c.dispose);
      final provider = hotelTodayCheckInControllerProvider;
      c.listen(provider, (_, __) {});
      await Future<void>.delayed(Duration.zero);
      expect(c.read(provider).items.single.id, 'stay');
      checkIns.offline = true;
      await c.read(provider.notifier).refresh();
      expect(c.read(provider).error, isNotNull);
      expect(c.read(provider).items.single.id, 'stay');
      checkIns.offline = false;
      checkIns.items = [];
      await c.read(provider.notifier).refresh();
      expect(c.read(provider).error, isNull);
      expect(c.read(provider).items, isEmpty);
    },
  );
  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('management layout and all entries $locale', (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final key = GlobalKey();
      final destinations = [
        '/bookings/history',
        '/hotel-booking/contacts',
        '/hotel-booking',
      ];
      final router = GoRouter(
        initialLocation: '/bookings',
        routes: [
          GoRoute(
            path: '/bookings',
            builder: (_, __) => const HotelManagementPage(),
          ),
          for (final path in destinations)
            GoRoute(
              path: path,
              builder: (_, __) => Scaffold(body: Text(path)),
            ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            hotelManagementIdentityProvider.overrideWithValue(('A', 1, 'A')),
            fetchHotelTodayCheckInsUseCaseProvider.overrideWithValue(
              _TodayCheckIns(),
            ),
            hotelLocaleLanguageCodeProvider.overrideWithValue('JP'),
            hotelManagementTierProvider.overrideWith(
              (ref) => const AsyncData(
                HostMilesTier(currentBookingRooms: 1, maxRooms: 3),
              ),
            ),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            locale: locale,
            theme: AppThemeFactory.light(locale: locale),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) =>
                RepaintBoundary(key: key, child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final l = AppLocalizations.of(
        tester.element(find.byType(HotelManagementPage)),
      );
      expect(find.text(l.hotelQuickActionCoupons), findsNothing);
      expect(find.text(l.hotelManagementUnpaidOrders), findsNothing);
      expect(find.text(l.hotelTodayCheckInTitle), findsOneWidget);
      expect(find.text(l.hotelTodayCheckInEmpty), findsOneWidget);
      final labels = [
        l.hotelQuickActionOrders,
        l.hotelOrderDetailGuestInfo,
        l.homeFindHotels,
      ];
      if (locale.languageCode == 'ja') {
        await tester.runAsync(() async {
          final img =
              await (key.currentContext!.findRenderObject()!
                      as RenderRepaintBoundary)
                  .toImage();
          final data = await img.toByteData(format: ui.ImageByteFormat.png);
          await File(
            '/tmp/hotel-management.png',
          ).writeAsBytes(data!.buffer.asUint8List());
          img.dispose();
        });
      }
      for (var i = 0; i < labels.length; i++) {
        await tester.tap(find.text(labels[i]));
        await tester.pumpAndSettle();
        expect(router.routerDelegate.state.uri.path, destinations[i]);
        if (i == labels.length - 1) {
          expect(
            router.routerDelegate.state.uri.queryParameters['mode'],
            isNull,
          );
          break;
        }
        router.pop();
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull);
    });
  }
}
