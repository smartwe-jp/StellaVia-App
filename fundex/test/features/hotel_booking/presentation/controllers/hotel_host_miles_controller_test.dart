import 'package:fundex/features/auth/domain/entities/auth_user.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/host_miles/presentation/providers/host_miles_providers.dart';
import 'package:fundex/features/hotel_booking/presentation/providers/hotel_host_miles_provider.dart';
import 'package:fundex/features/hotel_booking/presentation/providers/hotel_booking_providers.dart';
import 'package:fundex/features/hotel_booking/domain/usecases/search_hotels_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/hotel_booking/domain/entities/hotel_models.dart';
import 'package:fundex/features/hotel_booking/domain/utils/hotel_search_limits.dart';
import '../../hotel_host_miles_fakes.dart';

final loggedIn = StateProvider<bool>((ref) => false);
final identity = StateProvider<String>((ref) => 'A');
Future<void> flush() => Future<void>.delayed(Duration.zero);
void main() {
  test(
    'miles search starts with two adults and respects the tier room limit',
    () async {
      final hotels = HotelsFake();
      final controller = milesController(hotels, MilesFake());
      addTearDown(controller.dispose);
      await controller.initialize();
      final initial = hotels.criteria.single;
      expect([initial.occupancy, initial.kids, initial.roomCount], [2, 0, 1]);
      await controller.applyCriteria(initial.copyWith(roomCount: 9));
      expect(hotels.criteria, hasLength(1));
      expect(controller.state.exceedsRoomQuota, isTrue);
      expect(controller.state.hotels.criteria.roomCount, 9);
      expect(controller.state.hotels.hotels, isEmpty);
      await controller.loadMore();
      await controller.refresh();
      expect(hotels.criteria, hasLength(1));
      await controller.applyCriteria(initial.copyWith(roomCount: 3));
      expect(controller.state.exceedsRoomQuota, isFalse);
      expect(hotels.criteria.last.roomCount, 3);
    },
  );

  test('guest can search up to the general room limit', () async {
    final h = HotelsFake();
    final c = milesController(h, MilesFake(), member: false);
    addTearDown(c.dispose);
    await c.applyCriteria(c.state.hotels.criteria.copyWith(roomCount: 15));
    expect(h.criteria.single.roomCount, hotelSearchRoomLimit);
    expect(c.state.exceedsRoomQuota, isFalse);
  });

  test(
    'first miles search uses the previous list criteria after loading the tier',
    () async {
      final hotels = HotelsFake();
      final criteria = HotelSearchCriteria(
        checkInDate: DateTime(2026, 11, 24),
        checkOutDate: DateTime(2026, 11, 27),
        occupancy: 3,
        kids: 2,
        roomCount: 2,
        area: 'kyoto',
        priceSort: HotelPriceSort.descending,
      );
      final controller = milesController(
        hotels,
        MilesFake(),
        initialCriteria: criteria,
      );
      addTearDown(controller.dispose);
      await controller.initialize();
      final request = hotels.criteria.single;
      expect(request.checkInDate, criteria.checkInDate);
      expect(request.checkOutDate, criteria.checkOutDate);
      expect([request.occupancy, request.kids, request.roomCount], [3, 2, 2]);
      expect(request.area, 'kyoto');
      expect(request.priceSort, HotelPriceSort.descending);
      expect(request.stayBenefit, true);
    },
  );
  test('provider clears membership when session changes', () async {
    final m = MilesFake();
    final container = ProviderContainer(
      overrides: [
        isAuthenticatedProvider.overrideWith(
          (ref) => AsyncData(ref.watch(loggedIn)),
        ),
        currentAuthUserProvider.overrideWith(
          (ref) async => AuthUser(username: ref.watch(identity)),
        ),
        hostMilesRepositoryProvider.overrideWithValue(m),
        searchHotelsUseCaseProvider.overrideWithValue(
          SearchHotelsUseCase(HotelsFake()),
        ),
        hotelLocaleLanguageCodeProvider.overrideWithValue('JP'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(hotelHostMilesProvider(null), (_, __) {});
    await flush();
    await flush();
    expect(m.calls, 0);
    container.read(loggedIn.notifier).state = true;
    await flush();
    await flush();
    expect(
      container
          .read(hotelHostMilesProvider(null))
          .account
          .valueOrNull
          ?.availablePoints,
      23456,
    );
    final previous = container.read(hotelHostMilesProvider(null).notifier);
    container.read(identity.notifier).state = 'B';
    await flush();
    await flush();
    expect(
      identical(
        previous,
        container.read(hotelHostMilesProvider(null).notifier),
      ),
      false,
    );
    expect(previous.mounted, false);
    container.read(loggedIn.notifier).state = false;
    await flush();
    expect(
      container.read(hotelHostMilesProvider(null)).account.valueOrNull,
      isNull,
    );
  });
  test(
    'real membership, multi-night search, pagination, refresh failure keeps data',
    () async {
      final h = HotelsFake();
      final m = MilesFake();
      final c = milesController(h, m);
      addTearDown(c.dispose);
      await c.refresh();
      expect(c.state.account.valueOrNull?.availablePoints, 23456);
      expect(c.state.tier.valueOrNull?.remainingBookingRooms, 3);
      expect(h.criteria.single.stayBenefit, true);
      await c.applyCriteria(
        c.state.hotels.criteria.copyWith(
          area: 'kyoto',
          checkOutDate: DateTime(2026, 11, 4),
          stayBenefit: false,
        ),
      );
      expect(h.criteria.last.nights, 3);
      expect(h.criteria.last.stayBenefit, true);
      await c.loadMore();
      expect(h.pages.last, 2);
      expect(c.state.hotels.hasMore, false);
      h.fail = true;
      m.fail = true;
      await c.refresh();
      expect(c.state.hotels.hotels.single.id, 'live-42');
      expect(c.state.hotels.error, isNotNull);
      expect(c.state.account.valueOrNull?.availablePoints, 23456);
      expect(c.state.account.hasError, true);
      expect(c.state.tier.hasError, false);
    },
  );
  test(
    'guest skips private endpoints; late queries and disposed results are ignored',
    () async {
      final h = HotelsFake()..deferred = true;
      final m = MilesFake();
      final c = milesController(h, m, member: false);
      final first = c.refresh();
      final second = c.applyCriteria(
        c.state.hotels.criteria.copyWith(area: 'kyoto'),
      );
      h.pending[1].complete(const HotelSearchResult(hotels: [], totalCount: 0));
      await second;
      h.pending[0].complete(
        HotelSearchResult(hotels: [liveHotel()], totalCount: 1),
      );
      await first;
      expect(c.state.hotels.hotels, isEmpty);
      expect(m.calls, 0);
      final late = c.refresh();
      c.dispose();
      h.pending[2].complete(
        HotelSearchResult(hotels: [liveHotel()], totalCount: 1),
      );
      await late;
    },
  );
}
