import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/entities/mypage_models.dart';
import 'package:fundex/features/member_profile/presentation/support/host_fund_management.dart';

void main() {
  String? due(String? deadline) => pendingDepositDeadline(
    MyPageApplyRecord(
      projectName: 'Fund',
      passTime: '2026-05-01',
      startDate: '2026-05-05',
      paymentExpiryDate: '2026-05-02',
      paymentDeadlineDate: deadline,
    ),
  );

  test('uses only the API deadline even when operation starts earlier', () {
    expect(due('2026-05-12 15:00:00'), '2026/05/12');
  });

  test('unavailable API deadline stays pending despite other dates', () {
    for (final value in [null, '', 'invalid', '2026-02-30']) {
      expect(due(value), isNull);
    }
  });
}
