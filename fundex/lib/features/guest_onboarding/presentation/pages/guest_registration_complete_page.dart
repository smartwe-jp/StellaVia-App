import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';
import '../../../auth/presentation/widgets/auth_entry_app_bar.dart';
import '../support/registration_completion.dart';
import '../widgets/guest_account_layout.dart';
import '../widgets/guest_welcome_campaign.dart';
import '../widgets/registration_timeline.dart';

class GuestRegistrationCompletePage extends StatelessWidget {
  const GuestRegistrationCompletePage({super.key, this.intent});
  final InvestorIntent? intent;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    final completion = registrationCompletion(l, intent);
    final colors = context.appColors;
    void browseFunds() => context.go('/funds');

    return GuestAccountLayout(
      appBar: AuthEntryAppBar(
        closeKey: const Key('registration_complete_close'),
        onClose: browseFunds,
      ),
      children: [
        Center(
          child: CircleAvatar(
            radius: 36,
            backgroundColor: colors.primary.withValues(alpha: .09),
            child: Icon(Icons.check_rounded, color: colors.primary, size: 42),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l.guestAccountEyebrow,
          textAlign: TextAlign.center,
          style: type.labelMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colors.primary,
            letterSpacing: 1.6,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l.guestGuideCreated,
          textAlign: TextAlign.center,
          style: type.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          completion.description,
          textAlign: TextAlign.center,
          style: type.bodyMedium?.copyWith(
            color: colors.textSecondary,
            height: 1.7,
          ),
        ),
        const GuestWelcomeCampaign(registrationComplete: true),
        const SizedBox(height: 16),
        RegistrationTimeline(title: completion.title, steps: completion.steps),
        const SizedBox(height: 24),
        const Spacer(),
        AppButton(
          label: completion.action,
          minHeight: 54,
          style: FilledButton.styleFrom(shape: const StadiumBorder()),
          onPressed: () => context.go('/home/verification', extra: intent),
        ),
        const SizedBox(height: 12),
        AppButton(
          label: l.guestGuideLater,
          minHeight: 54,
          variant: AppButtonVariant.secondary,
          style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
          onPressed: browseFunds,
        ),
      ],
    );
  }
}
