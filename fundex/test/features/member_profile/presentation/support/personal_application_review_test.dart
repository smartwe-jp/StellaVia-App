import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/entities/member_profile_details.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_edit_step.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_option_item.dart';
import 'package:fundex/features/member_profile/presentation/support/personal_application_review.dart';
import 'package:fundex/l10n/app_localizations_ja.dart';
import 'package:fundex/preview/verification_scenario.dart';

void main() {
  final l = AppLocalizationsJa();
  final profile = VerificationScenario.consent.seed();
  List<ReviewSection> review(MemberProfileDetails data, {String? phone}) =>
      personalApplicationReview(
        l,
        data,
        verifiedPhone: phone,
        occupations: const [
          MemberProfileOptionItem(value: 'employee', label: '会社員'),
        ],
        experiences: const [],
        risks: const [],
        documents: const [],
        accounts: const [],
      );
  test(
    'review uses entered values and each group targets an existing step',
    () {
      final groups = review(
        profile.copyWith(nameKanji: '山田 太郎'),
        phone: '09012345678',
      );
      expect(groups.map((g) => g.step), [
        MemberProfileEditStep.basicInfo,
        MemberProfileEditStep.suitability,
        MemberProfileEditStep.ekyc,
        MemberProfileEditStep.bankAccount,
      ]);
      expect(groups.first.rows.first.$2, '山田 太郎');
      expect(
        groups.first.rows[2].$2,
        contains(l.memberProfileOverviewStatusVerified),
      );
      expect(groups[1].rows.first.$2, '会社員');
      expect(groups[2].rows.last.$2, contains(l.documentCameraBack));
      expect(groups.last.rows.single.$2, contains(profile.bankNumber));
    },
  );
  test(
    'skip, unverified phone and My Number card never show stale status or details',
    () {
      final groups = review(
        profile.copyWith(skipBankAccount: true, ekycDocumentType: 'my_number'),
        phone: ' ',
      );
      expect(groups.first.rows[2].$2, profile.phone);
      expect(groups[2].rows.last.$2, isNot(contains(l.documentCameraBack)));
      expect(groups.last.rows.single.$2, l.personalReviewSkipped);
    },
  );
  test('preview keeps old launch aliases and all seven form steps', () {
    expect(
      VerificationScenario.parse('bank'),
      VerificationScenario.parse('03-08'),
    );
    expect(
      VerificationScenario.parse('consent'),
      VerificationScenario.parse('03-09'),
    );
    expect(VerificationScenario.parse('03-10'), VerificationScenario.received);
    expect(MemberProfileEditStep.values, hasLength(7));
  });
}
