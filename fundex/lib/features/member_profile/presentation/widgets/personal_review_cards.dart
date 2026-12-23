import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/member_profile_edit_step.dart';
import '../support/personal_application_review.dart';

class PersonalReviewCards extends StatelessWidget {
  const PersonalReviewCards({
    super.key,
    required this.sections,
    required this.onEdit,
  });
  final List<ReviewSection> sections;
  final ValueChanged<MemberProfileEditStep>? onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final colors = context.appColors;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        for (final section in sections)
          AppCard(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
            borderRadius: BorderRadius.circular(8),
            borderColor: colors.borderSoft,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        section.title,
                        style: theme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: onEdit == null
                          ? null
                          : () => onEdit!(section.step),
                      child: Text(l.personalReviewEdit),
                    ),
                  ],
                ),
                for (final (index, row) in section.rows.indexed)
                  Padding(
                    padding: EdgeInsets.only(top: index == 0 ? 0 : 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            row.$1,
                            style: theme.bodySmall?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 3,
                          child: Text(
                            row.$2.isEmpty ? '—' : row.$2,
                            textAlign: TextAlign.end,
                            style: theme.bodySmall?.copyWith(
                              color: colors.textPrimary,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
