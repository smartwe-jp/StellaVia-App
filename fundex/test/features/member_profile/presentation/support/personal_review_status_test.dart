import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/features/member_profile/presentation/support/personal_review_status.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_entry_navigation.dart';

void main() {
  for (final status in [null, 0, 1, 2, 3, 4, 5, 9]) {
    test('personal review modal matches the verification status ($status)', () {
      final entry = VerificationEntry(
        VerificationEntryKind.personal,
        personalStatus: status,
      );
      final expected = const {
        2: PersonalReviewStatus.pending,
        5: PersonalReviewStatus.pending,
        3: PersonalReviewStatus.rejected,
        4: PersonalReviewStatus.approved,
      }[status];
      expect(personalReviewStatus(entry), expected);
      expect(
        shouldPresentMemberProfileEntry(entry),
        const [2, 3, 5].contains(status),
      );
    });
  }
  test('other applicant kinds do not enter personal review', () {
    for (final kind in [
      VerificationEntryKind.corporate,
      VerificationEntryKind.choice,
    ]) {
      expect(
        personalReviewStatus(VerificationEntry(kind, personalStatus: 4)),
        isNull,
      );
    }
  });
  test('timeline omits missing values and keeps actual dates', () {
    expect(reviewTimeLabel(null), isNull);
    expect(reviewTimeLabel('bad value'), isNull);
    expect(reviewTimeLabel('2026-12-12 14:20:00'), '12/12 14:20');
    expect(reviewTimeLabel('2026-12-12'), '12/12');
  });
}
