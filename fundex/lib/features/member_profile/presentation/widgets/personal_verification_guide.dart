import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/member_profile_edit_step.dart';
import '../support/member_profile_edit_step_presenter.dart';

class PersonalVerificationGuide extends StatelessWidget {
  const PersonalVerificationGuide({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.personalGuideEyebrow,
              style: type.labelMedium?.copyWith(
                color: colors.primary,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l.personalGuideTitle,
              style: type.titleLarge?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l.personalGuideBody,
              style: type.bodyMedium?.copyWith(
                color: colors.textSecondary,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 16),
            const _ApplicationSteps(),
            const SizedBox(height: 18),
            AppCard(
              backgroundColor: colors.surfaceAlt,
              borderColor: colors.surfaceAlt,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Text(
                    l.corporatePrepareTitle,
                    style: type.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  for (final item in [
                    l.signupPersonalId,
                    l.personalGuideCamera,
                    l.signupPersonalBank,
                  ])
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check_rounded,
                          color: colors.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item,
                            style: type.bodySmall?.copyWith(
                              color: colors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l.personalGuideSave,
              textAlign: TextAlign.center,
              style: type.bodySmall?.copyWith(
                color: colors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            AppButton(
              key: const Key('personal_guide_next'),
              label: l.profileNextStep,
              minHeight: 54,
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
              onPressed: onNext,
            ),
          ],
        ),
      ),
    );
  }
}

class _ApplicationSteps extends StatelessWidget {
  const _ApplicationSteps();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    final steps = [
      (
        memberProfileEditStepTitle(
          l,
          MemberProfileEditStep.basicInfo,
          plain: true,
        ),
        l.personalGuideBasicDetail,
        l.personalGuideMinute,
      ),
      (
        l.personalGuideExperience,
        l.personalGuideSuitability,
        l.personalGuideMinute,
      ),
      (
        memberProfileEditStepTitle(l, MemberProfileEditStep.ekyc, plain: true),
        l.personalGuidePhotos,
        l.personalGuideTwoMinutes,
      ),
      (l.personalGuideBank, l.personalGuideBankDetail, l.personalGuideMinute),
    ];
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          for (final (index, (title, detail, duration)) in steps.indexed) ...[
            if (index > 0) Divider(height: 1, color: colors.borderSoft),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: colors.primarySubtle,
                    child: Text(
                      '${index + 1}',
                      style: type.labelLarge?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: type.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          detail,
                          style: type.bodySmall?.copyWith(
                            color: colors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    duration,
                    style: type.labelMedium?.copyWith(color: colors.primary),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
