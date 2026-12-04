import 'host_miles_models.dart';

abstract final class HostMilesExpiryPolicy {
  // Midnight on January 1 in Japan.
  static final cutoff = DateTime.utc(2027, 12, 31, 15);
  static final _permanentFrom = DateTime.utc(2199, 12, 31, 15);

  static bool isPermanent(DateTime? date) =>
      date != null &&
      (date.isUtc ? !date.isBefore(_permanentFrom) : date.year >= 2200);

  static int? total(List<HostMilesExpiry>? alerts) {
    if (alerts == null) return null;
    var sum = 0;
    for (final row in alerts) {
      if (isPermanent(row.expireDate)) continue;
      final amount = row.amount;
      if (amount == null) return null;
      sum += amount;
    }
    return sum;
  }
}
