import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class RegistrationStepHeader extends StatelessWidget {
  const RegistrationStepHeader({
    super.key,
    required this.verification,
    required this.email,
  });

  final bool verification;
  final String email;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    final step = verification ? 1 : 0;
    final labels = [
      l.registerEmailAccountLabel,
      l.registerCodeLabel,
      l.signupProgressDone,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppStepProgressBar(
          stepCount: labels.length,
          currentStep: step,
          padding: EdgeInsets.zero,
          currentColor: colors.primary,
          completedColor: colors.primary,
          pendingColor: colors.borderSoft,
        ),
        const SizedBox(height: 8),
        Row(
          spacing: 4,
          children: [
            for (final (index, label) in labels.indexed)
              Expanded(
                child: Semantics(
                  selected: step == index,
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: type.labelSmall?.copyWith(
                      color: index <= step
                          ? colors.primary
                          : colors.textSecondary,
                      fontWeight: index == step
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          verification ? l.signupVerificationEyebrow : l.guestAccountEyebrow,
          style: type.labelMedium?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          verification ? l.guestGuideCheckEmail : l.signupEmailTitle,
          style: type.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          verification
              ? l.signupCodeInstructions(email)
              : l.signupEmailDescription,
          style: type.bodyMedium?.copyWith(
            color: colors.textSecondary,
            height: 1.7,
          ),
        ),
      ],
    );
  }
}
