import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class PersonalProfileHeader extends StatelessWidget {
  const PersonalProfileHeader({super.key, this.eyebrow, this.currentStage = 0});
  final int currentStage;
  final String? eyebrow;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    final stages = [
      l.personalStageBasic,
      l.personalStageSuitability,
      l.personalStageIdentity,
      l.personalStageBank,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppStepProgressBar(
          stepCount: stages.length,
          currentStep: currentStage,
          completedColor: colors.primary,
          padding: EdgeInsets.zero,
          currentColor: colors.primary,
          pendingColor: colors.borderSoft,
          spacing: 6,
        ),
        const SizedBox(height: 6),
        Row(
          spacing: 6,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (index, label) in stages.indexed)
              Expanded(
                child: Semantics(
                  selected: index == currentStage,
                  child: Text(
                    label,
                    style: type.labelSmall?.copyWith(
                      color: index <= currentStage
                          ? colors.primary
                          : colors.textSecondary,
                      fontWeight: index == currentStage
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (eyebrow case final label?) ...[
          const SizedBox(height: 16),
          Text(
            label,
            style: type.labelMedium?.copyWith(
              color: colors.primary,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class PersonalIdentityProgress extends StatelessWidget {
  const PersonalIdentityProgress({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.appColors.surface,
    child: const Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: PersonalProfileHeader(currentStage: 2),
    ),
  );
}

class PersonalProfileActions extends StatelessWidget {
  const PersonalProfileActions({
    super.key,
    required this.primaryLabel,
    required this.onPrimaryPressed,
    this.secondaryLabel,
    this.onSecondaryPressed,
  });
  final String primaryLabel;
  final String? secondaryLabel;
  final VoidCallback? onPrimaryPressed, onSecondaryPressed;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 24),
      AppButton(
        label: primaryLabel,
        minHeight: 54,
        style: FilledButton.styleFrom(shape: const StadiumBorder()),
        onPressed: onPrimaryPressed,
      ),
      if (secondaryLabel != null) ...[
        const SizedBox(height: 12),
        AppButton(
          label: secondaryLabel!,
          variant: AppButtonVariant.secondary,
          minHeight: 50,
          style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
          onPressed: onSecondaryPressed,
        ),
      ],
    ],
  );
}
