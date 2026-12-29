import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../member_profile/domain/entities/investor_intent.dart';
import '../../../../app/localization/app_localizations_ext.dart';

import 'register_policy_row.dart';
import 'registration_applicant_options.dart';

class RegistrationIntro extends StatelessWidget {
  const RegistrationIntro({
    super.key,
    required this.intent,
    required this.onIntentChanged,
    required this.onStart,
    required this.privacyRow,
  });

  final VoidCallback onStart;
  final RegisterPolicyRow privacyRow;
  final InvestorIntent intent;
  final ValueChanged<InvestorIntent> onIntentChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      children: [
        const _BenefitsBanner(),
        const SizedBox(height: 20),
        RegistrationApplicantOptions(
          intent: intent,
          onIntentChanged: onIntentChanged,
          includeEmail: true,
        ),
        const SizedBox(height: 20),
        AppCard(
          borderRadius: BorderRadius.circular(8),
          backgroundColor: colors.primarySubtle,
          borderColor: colors.primary,
          child: privacyRow,
        ),
        const SizedBox(height: 24),
        AppButton(
          label: l.signupStartEmail,
          minHeight: 54,
          style: FilledButton.styleFrom(shape: const StadiumBorder()),
          onPressed: privacyRow.checked ? onStart : null,
        ),
      ],
    );
  }
}

class _BenefitsBanner extends StatelessWidget {
  const _BenefitsBanner();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    const white = AppColorTokens.brandWhite;
    final steps = [
      l.signupIntroStepOne,
      l.signupIntroStepTwo,
      l.signupIntroStepThree,
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColorTokens.brandNavy,
        image: DecorationImage(
          image: const AssetImage('assets/images/hotel_miles_preview.png'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            AppColorTokens.brandNavy.withValues(alpha: .72),
            BlendMode.srcOver,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.guestGuideTagline.toUpperCase(),
              style: type.labelSmall?.copyWith(
                color: white,
                letterSpacing: 1,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.homeRankTitle,
              style: type.titleLarge?.copyWith(
                color: white,
                fontWeight: FontWeight.w700,
                fontSize: 19,
              ),
            ),
            for (final (index, label) in steps.indexed)
              Container(
                margin: const EdgeInsets.only(top: 9),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: white.withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  children: [
                    Text(
                      (index + 1).toString().padLeft(2, '0'),
                      style: type.labelMedium?.copyWith(
                        color: AppColorTokens.brandLilac,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        label,
                        style: type.labelLarge?.copyWith(color: white),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
