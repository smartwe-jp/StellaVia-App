import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/personal_review_status.dart';
import '../widgets/personal_review_progress.dart';

class PersonalReviewModal extends StatelessWidget {
  const PersonalReviewModal({
    super.key,
    required this.status,
    required this.onOpen,
    required this.onReapply,
    this.onDetails,
    this.registerTime,
    this.baseinfoTime,
    this.reasons = const [],
  }) : assert(status != PersonalReviewStatus.approved);

  final PersonalReviewStatus status;
  final void Function(String path, String label) onOpen;
  final VoidCallback onReapply;
  final VoidCallback? onDetails;
  final String? registerTime, baseinfoTime;
  final List<String> reasons;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final pending = status == PersonalReviewStatus.pending;
    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  tooltip: l.commonClose,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/home');
                    }
                  },
                ),
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    sliver: SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Center(
                            child: CircleAvatar(
                              radius: 36,
                              backgroundColor: pending
                                  ? colors.primarySubtle
                                  : colors.dangerSubtle,
                              child: Icon(
                                pending
                                    ? Icons.schedule_rounded
                                    : Icons.error_outline_rounded,
                                size: 34,
                                color: pending ? colors.primary : colors.danger,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            pending
                                ? l.personalAuditPendingTitle
                                : l.personalAuditRetryTitle,
                            textAlign: TextAlign.center,
                            style: text.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            pending
                                ? l.personalAuditPendingBody
                                : l.personalAuditRetryBody,
                            textAlign: TextAlign.center,
                            style: text.bodyMedium?.copyWith(
                              height: 1.65,
                              color: colors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 24),
                          if (pending) ...[
                            PersonalReviewProgress(
                              registerTime: registerTime,
                              baseinfoTime: baseinfoTime,
                              onDetails: onDetails,
                            ),
                            const SizedBox(height: 16),
                            PersonalReviewLinks(onOpen: onOpen),
                          ] else ...[
                            AppCard(
                              borderRadius: BorderRadius.circular(8),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 10,
                                children: [
                                  Text(
                                    l.personalAuditReasons,
                                    style: text.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (reasons.isEmpty)
                                    Text(
                                      l.personalAuditReasonNotice,
                                      style: text.bodyMedium?.copyWith(
                                        height: 1.6,
                                      ),
                                    ),
                                  for (final reason in reasons)
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('•  '),
                                        Expanded(
                                          child: Text(
                                            reason,
                                            style: text.bodyMedium?.copyWith(
                                              height: 1.6,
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
                              l.personalAuditRetryNote,
                              textAlign: TextAlign.center,
                              style: text.bodySmall?.copyWith(
                                color: colors.textSecondary,
                                height: 1.6,
                              ),
                            ),
                          ],
                          const SizedBox(height: 28),
                          const Spacer(),
                          if (!pending) ...[
                            AppButton(
                              label: l.personalAuditRetryAction,
                              onPressed: onReapply,
                              minHeight: 54,
                              style: FilledButton.styleFrom(
                                shape: const StadiumBorder(),
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                          AppButton(
                            variant: AppButtonVariant.secondary,
                            label: pending
                                ? l.personalReceivedHome
                                : l.settingsContactTitle,
                            style: OutlinedButton.styleFrom(
                              shape: const StadiumBorder(),
                            ),
                            minHeight: 54,
                            onPressed: () => pending
                                ? context.go('/home')
                                : onOpen(
                                    '/profile/settings/contact',
                                    l.settingsContactTitle,
                                  ),
                          ),
                        ],
                      ),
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
