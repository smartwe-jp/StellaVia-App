import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class CorporateVerificationGuide extends StatelessWidget {
  const CorporateVerificationGuide({super.key, required this.onStart});

  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    final steps = [
      l.corpGuideDetails,
      l.corpGuideUpload,
      l.corpGuideMail,
      l.corpGuideDone,
    ];
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.corpGuideTitle,
                  style: type.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l.corpGuideIntro,
                  style: type.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 20),
                AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Column(
                    children: [
                      for (final (index, label) in steps.indexed) ...[
                        if (index != 0)
                          Divider(height: 1, color: colors.borderSoft),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: colors.primarySubtle,
                                foregroundColor: colors.primary,
                                child: Text(
                                  '${index + 1}',
                                  style: type.labelLarge?.copyWith(
                                    color: colors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  label,
                                  style: type.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l.corporatePrepareBody,
                  style: type.bodySmall?.copyWith(
                    color: colors.textSecondary,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l.corporateProcessNote,
                  style: type.bodySmall?.copyWith(
                    color: colors.textSecondary,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 28),
                const Spacer(),
                AppButton(
                  label: l.corpGuideStart,
                  minHeight: 54,
                  style: FilledButton.styleFrom(shape: const StadiumBorder()),
                  onPressed: onStart,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
