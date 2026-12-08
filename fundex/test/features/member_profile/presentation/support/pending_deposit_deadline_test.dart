import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/entities/mypage_models.dart';
import 'package:fundex/features/member_profile/presentation/support/host_fund_management.dart';

void main() {
  String? due(
    String? pass,
    String? start, {
    String? transfer,
    String? expiry,
  }) => pendingDepositDeadline(
    MyPageApplyRecord(
      projectName: 'Fund',
      passTime: pass,
      startDate: start,
      transferDeadline: transfer,
      paymentExpiryDate: expiry,
    ),
  );

  test('counts three weekdays after approval, including weekday holidays', () {
    // May 4–6 are weekdays in 2026.
    expect(
      due('2026-05-01 23:59:59', '2026-05-15', transfer: '2026-05-12'),
      '2026/05/06',
    );
    expect(due('2026-05-02', '2026-05-15'), '2026/05/06');
  });

  test('caps the deadline at the preceding calendar day, including Sunday', () {
    expect(due('2026-04-30', '2026-05-04'), '2026/05/03');
  });

  test('retains original deadline selection when either input is unusable', () {
    expect(
      due(null, '2026-05-04', transfer: '2026-05-01', expiry: '2026-05-02'),
      '2026/05/01',
    );
    expect(due('2026-05-01', null, expiry: '2026-05-02'), '2026/05/02');
    expect(
      due('2026-02-30', '2026-05-04', transfer: '2026-05-01'),
      '2026/05/01',
    );
    expect(due(null, null, transfer: ' ', expiry: '2026-05-02'), '2026/05/02');
    expect(due(null, null), isNull);
    expect(due(null, null, transfer: 'invalid', expiry: ' '), isNull);
  });
}
