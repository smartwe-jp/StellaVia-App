import 'dart:convert';

import 'package:core_storage/core_storage.dart';

import '../../domain/entities/hotel_models.dart';

class PointsHotelSearchCache {
  PointsHotelSearchCache(
    this._store, {
    required String scope,
    DateTime Function()? now,
  }) : _key = 'points-hotels-v1:$scope',
       _now = now ?? DateTime.now;

  final LargeDataStore _store;
  final String _key;
  final DateTime Function() _now;
  Future<void> _pending = Future.value();
  _Snapshot? _snapshot;

  Future<List<PointsHotel>> search(
    int points,
    Future<List<PointsHotel>> Function(int) fetch,
  ) {
    // A larger request may cover a smaller one queued while it is in flight.
    final result = _pending.then((_) => _search(points, fetch));
    _pending = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  Future<List<PointsHotel>> _search(
    int points,
    Future<List<PointsHotel>> Function(int) fetch,
  ) async {
    var snapshot = _snapshot;
    if (snapshot == null) {
      try {
        final raw = await _store.get<String>(_key);
        if (raw != null) snapshot = _snapshot = _Snapshot.decode(raw);
      } catch (_) {
        // A missing or unreadable local cache must not block a public search.
      }
    }
    if (snapshot != null && snapshot.covers(points, _now())) {
      return snapshot.hotels
          .where((hotel) => hotel.nightlyPoints <= points)
          .toList();
    }
    final hotels = await fetch(points);
    final fresh = _Snapshot(points, _now().toUtc(), List.unmodifiable(hotels));
    _snapshot = fresh;
    try {
      await _store.put(_key, fresh.encode());
    } catch (_) {
      // Keep the successful result available for this session.
    }
    return hotels;
  }
}

class _Snapshot {
  const _Snapshot(this.points, this.fetchedAt, this.hotels);
  final int points;
  final DateTime fetchedAt;
  final List<PointsHotel> hotels;

  bool covers(int requestedPoints, DateTime now) {
    final age = now.difference(fetchedAt);
    return requestedPoints <= points &&
        !age.isNegative &&
        age < const Duration(hours: 12);
  }

  String encode() => jsonEncode({
    'points': points,
    'fetchedAt': fetchedAt.toIso8601String(),
    'hotels': [
      for (final hotel in hotels)
        {
          'id': hotel.id,
          'name': hotel.name,
          'imageUrl': hotel.imageUrl,
          'location': hotel.location,
          'buildingCode': hotel.buildingCode,
          'nightlyPoints': hotel.nightlyPoints,
          'checkIn': hotel.referenceCheckIn?.toIso8601String(),
          'checkOut': hotel.referenceCheckOut?.toIso8601String(),
        },
    ],
  });

  factory _Snapshot.decode(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return _Snapshot(
      json['points'] as int,
      DateTime.parse(json['fetchedAt'] as String),
      [
        for (final row in (json['hotels'] as List).cast<Map<String, dynamic>>())
          PointsHotel(
            id: row['id'] as String,
            name: row['name'] as String,
            imageUrl: row['imageUrl'] as String,
            location: row['location'] as String,
            buildingCode: row['buildingCode'] as String,
            nightlyPoints: row['nightlyPoints'] as int,
            referenceCheckIn: row['checkIn'] == null
                ? null
                : DateTime.parse(row['checkIn'] as String),
            referenceCheckOut: row['checkOut'] == null
                ? null
                : DateTime.parse(row['checkOut'] as String),
          ),
      ],
    );
  }
}
