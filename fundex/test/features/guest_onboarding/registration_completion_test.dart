import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/guest_onboarding/presentation/support/registration_completion.dart';
import 'package:fundex/features/member_profile/domain/entities/investor_intent.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  for (final locale in AppLocalizations.supportedLocales) {
    test('completion follows registration intent in $locale', () async {
      final l = await AppLocalizations.delegate.load(locale);
      final personal = registrationCompletion(l, InvestorIntent.personal);
      final corporate = registrationCompletion(l, InvestorIntent.corporate);
      final generic = registrationCompletion(l, null);
      expect(personal.action, l.signupPersonalContinue);
      expect(corporate.action, l.signupCorporateContinue);
      expect(personal.description, isNot(corporate.description));
      expect(personal.steps.map((s) => s.$1), [
        l.signupProvisional,
        l.memberProfileFlowTitle,
        l.signupPersonalIdentity,
        l.signupPersonalApply,
        l.signupReview,
        l.signupInvest,
      ]);
      expect(corporate.steps.map((s) => s.$1), [
        l.signupProvisional,
        l.corpGuideDetails,
        l.corpGuideUpload,
        l.corpGuideMail,
        l.signupReview,
        l.signupInvest,
      ]);
      expect(generic.action, l.guestGuideVerify);
      expect(generic.title, l.signupTimelineTitle);
      expect(generic.description, l.guestNextSteps);
    });
  }
}
