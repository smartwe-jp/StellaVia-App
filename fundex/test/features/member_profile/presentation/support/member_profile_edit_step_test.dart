import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_edit_step.dart';

void main() {
  group('MemberProfileEditStep', () {
    test('documents and bank are adjacent in both directions', () {
      expect(
        MemberProfileEditStep.ekyc.next,
        MemberProfileEditStep.bankAccount,
      );
      expect(
        MemberProfileEditStep.bankAccount.previous,
        MemberProfileEditStep.ekyc,
      );
      expect(
        MemberProfileEditStep.bankAccount.next,
        MemberProfileEditStep.consent,
      );
    });

    test('legacy routes and drafts cannot reopen face verification', () {
      expect(
        memberProfileEditStepFromRouteValue('real-person-auth'),
        MemberProfileEditStep.ekyc,
      );
      expect(
        MemberProfileEditStep.values[4].resumeStep,
        MemberProfileEditStep.bankAccount,
      );
      expect(
        MemberProfileEditStep.values[5].resumeStep,
        MemberProfileEditStep.bankAccount,
      );
      expect(
        MemberProfileEditStep.values[6].resumeStep,
        MemberProfileEditStep.consent,
      );
    });

    test('excludes bank account from overview steps', () {
      expect(
        memberProfileOverviewSteps,
        isNot(contains(MemberProfileEditStep.bankAccount)),
      );
      expect(MemberProfileEditStep.bankAccount.appearsInOverview, isFalse);
    });
  });
}
