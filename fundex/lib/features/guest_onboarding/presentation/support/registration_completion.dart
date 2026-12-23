import '../../../../l10n/app_localizations.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';

typedef RegistrationCompletion = ({
  String description,
  String title,
  String action,
  List<(String, String)> steps,
});

RegistrationCompletion registrationCompletion(
  AppLocalizations l,
  InvestorIntent? intent,
) {
  final start = (l.signupProvisional, l.signupProgressDone);
  final review = (l.signupReview, '');
  final invest = (l.signupInvest, l.signupMinimum);
  return switch (intent) {
    InvestorIntent.personal => (
      description: l.signupPersonalNext,
      title: l.signupPersonalTimeline,
      action: l.signupPersonalContinue,
      steps: [
        start,
        (l.memberProfileFlowTitle, ''),
        (l.signupPersonalIdentity, ''),
        (l.signupPersonalApply, ''),
        review,
        invest,
      ],
    ),
    InvestorIntent.corporate => (
      description: l.signupCorporateNext,
      title: l.corpGuideTitle,
      action: l.signupCorporateContinue,
      steps: [
        start,
        (l.corpGuideDetails, ''),
        (l.corpGuideUpload, ''),
        (l.corpGuideMail, ''),
        review,
        invest,
      ],
    ),
    null => (
      description: l.guestNextSteps,
      title: l.signupTimelineTitle,
      action: l.guestGuideVerify,
      steps: [start, (l.signupApply, l.signupDuration), review, invest],
    ),
  };
}
