import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/support/home_member_profile_reminder_support.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/l10n/app_localizations_ja.dart';

void main() {
  final l = AppLocalizationsJa();
  VerificationEntry personal(int status) =>
      VerificationEntry(VerificationEntryKind.personal, personalStatus: status);
  VerificationEntry corporate(String status) =>
      VerificationEntry(VerificationEntryKind.corporate, status: status);
  test('show only known states and require full verification for summary', () {
    expect(homeMemberCard(null), isNull);
    expect(homeMemberCard(personal(99)), isNull);
    expect(homeMemberCard(corporate('UNKNOWN')), isNull);
    expect(
      homeMemberCard(const VerificationEntry(VerificationEntryKind.choice)),
      HomeMemberCard.registration,
    );
    for (final entry in [
      personal(0),
      personal(3),
      corporate('DRAFT'),
      corporate('REJECTED'),
      corporate('EXPIRED'),
    ]) {
      expect(homeMemberCard(entry), HomeMemberCard.registration);
    }
    for (final entry in [
      personal(2),
      personal(5),
      corporate('SUBMITTED'),
      corporate('APPROVED'),
      corporate('ADMIN_MAILED'),
      corporate('RECEIVED'),
    ]) {
      expect(homeMemberCard(entry), HomeMemberCard.review);
    }
    expect(homeMemberCard(personal(4)), HomeMemberCard.summary);
    expect(homeMemberCard(corporate('CONFIRMED')), HomeMemberCard.summary);
  });
  test('only pending personal applications use optional campaign copy', () {
    expect(homeRegistrationCopy(l, personal(2), null).body, l.homeReviewHint);
    expect(
      homeRegistrationCopy(l, personal(5), 'offer').body,
      contains('offer'),
    );
    expect(
      homeRegistrationCopy(l, personal(3), null).action,
      l.personalAuditRetryAction,
    );
    const mail = VerificationEntry(
      VerificationEntryKind.corporate,
      status: 'SUBMITTED',
      userOps: {'CUSTOMER_MAILED'},
    );
    expect(homeRegistrationCopy(l, mail, 'offer').title, l.corpMailPending);
    expect(homeRegistrationCopy(l, mail, 'offer').body, l.corpMailOverview);
  });
}
