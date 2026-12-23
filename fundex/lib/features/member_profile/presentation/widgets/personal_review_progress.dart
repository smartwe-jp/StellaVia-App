import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/personal_review_status.dart';

class PersonalReviewProgress extends StatelessWidget {
  const PersonalReviewProgress({
    super.key,
    this.registerTime,
    this.baseinfoTime,
    this.onDetails,
  });
  final String? registerTime, baseinfoTime;
  final VoidCallback? onDetails;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final steps = [
      (l.personalAuditRegistered, reviewTimeLabel(registerTime)),
      (l.personalAuditApplied, reviewTimeLabel(baseinfoTime)),
      (l.personalAuditReviewing, null),
      (l.personalAuditApproved, null),
    ];
    return AppCard(
      padding: const EdgeInsets.all(18),
      borderColor: colors.borderSoft,
      child: Column(
        children: [
          for (final (i, step) in steps.indexed)
            Stack(
              children: [
                if (i < 3)
                  Positioned(
                    top: 16,
                    bottom: 0,
                    left: 9,
                    child: SizedBox(
                      width: 2,
                      child: ColoredBox(
                        color: i < 2 ? colors.primary : colors.borderSoft,
                      ),
                    ),
                  ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        i < 2
                            ? Icons.check_circle_rounded
                            : i == 2
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        color: i < 3 ? colors.primary : colors.border,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: i == 3 ? 0 : 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              step.$1,
                              style: text.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: i == 2
                                    ? colors.primary
                                    : i == 3
                                    ? colors.textSecondary
                                    : colors.textPrimary,
                              ),
                            ),
                            if (step.$2 != null)
                              Text(
                                step.$2!,
                                style: text.bodySmall?.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    if (i == 1 && onDetails != null)
                      InkWell(
                        onTap: onDetails,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            l.memberProfileOverviewTitle,
                            style: text.labelMedium?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class PersonalReviewLinks extends StatelessWidget {
  const PersonalReviewLinks({super.key, required this.onOpen});
  final void Function(String path, String title) onOpen;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    return AppCard(
      backgroundColor: colors.surfaceAlt,
      borderColor: colors.surfaceAlt,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.personalAuditWaiting,
            style: text.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          for (final (label, path) in [
            (l.personalAuditFunds, '/funds'),
            (l.personalAuditSimulation, '/home/simulation'),
            (l.personalAuditHotels, '/hotel-booking?mode=miles'),
          ])
            InkWell(
              onTap: () => onOpen(path, label),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 46),
                child: Row(
                  children: [
                    Expanded(child: Text(label, style: text.bodyMedium)),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
