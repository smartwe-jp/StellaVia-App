import 'package:core_storage/core_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/hotel_booking/data/datasources/points_hotel_search_cache.dart';
import 'package:fundex/features/hotel_booking/domain/entities/hotel_models.dart';

class _Store implements LargeDataStore {
  final values = <String, Object?>{};
  @override
  Future<T?> get<T>(String key) async => values[key] as T?;
  @override
  Future<void> put<T>(String key, T value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }

  @override
  Future<void> clear() async {
    values.clear();
  }
}

void main() {
  final start = DateTime.utc(2026, 12, 2);
  late DateTime now;
  late _Store store;
  late List<int> requests;
  PointsHotelSearchCache cache() =>
      PointsHotelSearchCache(store, scope: 'test:ja', now: () => now);
  Future<List<PointsHotel>> fetch(int points) async {
    requests.add(points);
    return [
      for (final cost in [63000, 50000, 32000])
        if (cost <= points)
          PointsHotel(
            id: '$cost',
            name: 'hotel',
            nightlyPoints: cost,
            buildingCode: 'b',
            referenceCheckIn: start,
            referenceCheckOut: null,
          ),
    ];
  }

  setUp(() {
    now = start;
    store = _Store();
    requests = [];
  });

  test(
    'concurrent smaller and equal queries use the larger response',
    () async {
      final c = cache();
      final results = await Future.wait([
        c.search(63000, fetch),
        c.search(50000, fetch),
        c.search(63000, fetch),
      ]);
      expect(requests, [63000]);
      expect(results[1].map((h) => h.nightlyPoints), [50000, 32000]);
      expect(results[2], hasLength(3));
    },
  );

  test(
    'persisted result expires exactly 12 hours after success despite hits',
    () async {
      await cache().search(63000, fetch);
      now = start.add(const Duration(hours: 12) - const Duration(seconds: 1));
      final hotels = await cache().search(50000, fetch);
      expect(hotels.first.referenceCheckIn, start);
      expect(requests, [63000]);
      now = start.add(const Duration(hours: 12));
      await cache().search(50000, fetch);
      expect(requests, [63000, 50000]);
    },
  );

  test(
    'empty results cover lower budgets and failed upgrades retain coverage',
    () async {
      final c = cache();
      await c.search(20000, fetch);
      expect(await cache().search(10000, fetch), isEmpty);
      await expectLater(
        c.search(63000, (_) async => throw StateError('failed')),
        throwsStateError,
      );
      expect(await c.search(15000, fetch), isEmpty);
      await c.search(63000, fetch);
      expect(requests, [20000, 63000]);
    },
  );
}
