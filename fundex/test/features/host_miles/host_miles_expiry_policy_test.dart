import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_expiry_policy.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_models.dart';
import 'package:fundex/features/member_profile/presentation/support/mypage_miles_history.dart';

void main() {
  test('midnight in Japan and permanent expiry dates', () {
    expect(
      HostMilesExpiryPolicy.cutoff,
      DateTime.parse('2028-01-01T00:00:00+09:00'),
    );
    expect(
      HostMilesExpiryPolicy.isPermanent(DateTime.utc(2199, 12, 31, 14, 59, 59)),
      false,
    );
    expect(
      HostMilesExpiryPolicy.isPermanent(DateTime.utc(2199, 12, 31, 15)),
      true,
    );
    expect(HostMilesExpiryPolicy.isPermanent(DateTime(2200)), true);
    expect(HostMilesExpiryPolicy.isPermanent(null), false);
  });
  test('totals exclude permanent miles and preserve unknown amounts', () {
    final permanent = HostMilesExpiry(expireDate: DateTime(2200));
    expect(HostMilesExpiryPolicy.total([permanent]), 0);
    expect(
      HostMilesExpiryPolicy.total([
        permanent,
        const HostMilesExpiry(amount: 18),
      ]),
      18,
    );
    expect(HostMilesExpiryPolicy.total([const HostMilesExpiry()]), isNull);
    expect(HostMilesExpiryPolicy.total(null), isNull);
  });
  test('only issuance types use permanent expiry labels', () {
    for (final type in [
      'EARN',
      'ISSUE',
      'EARN_FIRST_INVEST',
      'EARN_FIRST_IDENTIFY',
      'CONSUME',
      'CANCEL_CONSUMED',
      'EXPIRE',
      'UNKNOWN',
    ]) {
      expect(
        MilesHistoryKind.of(HostMilesTransaction(bizType: type)).isEarned,
        [
          'EARN',
          'ISSUE',
          'EARN_FIRST_INVEST',
          'EARN_FIRST_IDENTIFY',
        ].contains(type),
      );
    }
  });
}
