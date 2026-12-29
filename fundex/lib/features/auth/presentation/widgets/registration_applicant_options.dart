import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';
import 'registration_applicant_card.dart';

class RegistrationApplicantOptions extends StatelessWidget {
  const RegistrationApplicantOptions({
    super.key,
    required this.intent,
    required this.onIntentChanged,
    required this.includeEmail,
  });

  final InvestorIntent intent;
  final ValueChanged<InvestorIntent> onIntentChanged;
  final bool includeEmail;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.signupBeforeStart,
          style: type.labelMedium?.copyWith(
            color: colors.primary,
            letterSpacing: 1,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l.signupPrepare,
          style: type.titleLarge?.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        RegistrationApplicantCard(
          title: l.personalInvestor,
          summary: l.signupPersonalSummary,
          items: [
            if (includeEmail) l.registerEmailAccountLabel,
            l.signupPersonalBank,
            l.signupPersonalId,
            l.signupPersonalPhone,
          ],
          selected: intent == InvestorIntent.personal,
          onTap: () => onIntentChanged(InvestorIntent.personal),
        ),
        const SizedBox(height: 12),
        RegistrationApplicantCard(
          title: l.corporateInvestor,
          summary: l.signupCorporateSummary,
          items: [
            l.signupCorporateInfo,
            l.signupCorporateCertificate,
            l.signupCorporateId,
            l.signupCorporateMail,
          ],
          selected: intent == InvestorIntent.corporate,
          onTap: () => onIntentChanged(InvestorIntent.corporate),
        ),
      ],
    );
  }
}
