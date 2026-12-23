import '../../../../l10n/app_localizations.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../../../member_profile/presentation/support/corporate_progress.dart';
import '../../../member_profile/presentation/support/personal_review_status.dart';

enum HomeMemberCard { registration, review, summary }

HomeMemberCard? homeMemberCard(VerificationEntry? entry) {
  if (entry == null) return null;
  if (hasCompletedHomeIdentityVerification(entry)) {
    return HomeMemberCard.summary;
  }
  if (shouldShowHomeMemberProfileReminder(entry)) {
    return HomeMemberCard.registration;
  }
  if (personalReviewStatus(entry) == PersonalReviewStatus.pending ||
      (entry.kind == VerificationEntryKind.corporate &&
          CorporateProgress.fromEntry(entry) != null)) {
    return HomeMemberCard.review;
  }
  return null;
}

bool shouldShowHomeMemberProfileReminder(VerificationEntry entry) =>
    switch (entry.kind) {
      VerificationEntryKind.choice => true,
      VerificationEntryKind.personal =>
        entry.personalStatus == 0 || entry.personalStatus == 3,
      VerificationEntryKind.corporate => const <String?>{
        null,
        '',
        'DRAFT',
        'REJECTED',
        'EXPIRED',
      }.contains(entry.status),
    };

bool hasCompletedHomeIdentityVerification(VerificationEntry? entry) =>
    switch (entry?.kind) {
      VerificationEntryKind.personal => entry?.personalStatus == 4,
      VerificationEntryKind.corporate => entry?.status == 'CONFIRMED',
      VerificationEntryKind.choice || null => false,
    };

({String title, String body, String action}) homeRegistrationCopy(
  AppLocalizations l,
  VerificationEntry entry,
  String? reward,
) {
  if (entry.kind == VerificationEntryKind.corporate) {
    final (title, description) = corporateStatusSummary(
      l,
      entry,
      overview: true,
    );
    final reviewing = homeMemberCard(entry) == HomeMemberCard.review;
    return (
      title: reviewing ? title : l.homeRegistrationTitle,
      body:
          description ??
          (reviewing ? l.corpProgressNext : l.homeReminderProfileBody),
      action: reviewing ? l.corporateStatusTitle : l.guestGuideVerify,
    );
  }
  return switch (personalReviewStatus(entry)) {
    PersonalReviewStatus.rejected => (
      title: l.personalAuditRetryTitle.replaceAll('\n', ' '),
      body: l.personalAuditRetryNote,
      action: l.personalAuditRetryAction,
    ),
    PersonalReviewStatus.pending => (
      title: l.homeReviewTitle,
      body: reward == null ? l.homeReviewHint : '${l.homeReviewHint} $reward',
      action: l.personalReceivedCheck,
    ),
    _ => (
      title: l.homeRegistrationTitle,
      body: l.homeRegistrationHint,
      action: l.guestGuideVerify,
    ),
  };
}
