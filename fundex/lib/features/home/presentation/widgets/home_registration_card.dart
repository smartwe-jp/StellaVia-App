import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_locale_providers.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../guest_onboarding/presentation/providers/welcome_campaign_provider.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../support/home_member_profile_reminder_support.dart';

class HomeRegistrationCard extends ConsumerWidget {
  const HomeRegistrationCard({
    super.key,
    required this.entry,
    required this.reviewing,
    required this.onTap,
  });

  final VerificationEntry entry;
  final bool reviewing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final text = context.appTextTheme;
    final colors = context.appColors;
    const purple = AppColorTokens.brandPurple;
    const violet = AppColorTokens.brandViolet;
    const white = AppColorTokens.brandWhite;
    final campaign = reviewing && entry.kind == VerificationEntryKind.personal
        ? ref.watch(welcomeCampaignProvider).valueOrNull
        : null;
    final offer = campaign?.enabled == true
        ? campaign?.offers[resolveApiLanguageTagForLocale(
            Localizations.localeOf(context),
          )]
        : null;
    final copy = homeRegistrationCopy(
      l,
      entry,
      offer == null ? null : '${offer.intro} ${offer.reward}',
    );
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.homeRegistrationStep(reviewing ? 3 : 2),
          style: text.chip.copyWith(
            fontSize: 11,
            letterSpacing: 1.1,
            color: reviewing ? violet : white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          copy.title,
          style: text.bodyStrong.copyWith(
            fontSize: reviewing ? 16 : 18,
            height: 1.4,
            color: reviewing ? colors.textPrimary : white,
          ),
        ),
      ],
    );
    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: Text(copy.action, textAlign: TextAlign.center)),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right, size: 18),
      ],
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: reviewing ? Border.all(color: purple) : null,
        color: reviewing ? colors.surface : null,
        gradient: reviewing
            ? null
            : const LinearGradient(colors: [purple, violet]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (reviewing)
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: colors.primarySubtle,
                  child: const Icon(
                    Icons.schedule_rounded,
                    color: purple,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: heading),
              ],
            )
          else
            heading,
          AppStepProgressBar(
            stepCount: 4,
            currentStep: reviewing ? 2 : 1,
            padding: const EdgeInsets.symmetric(vertical: 14),
            spacing: 5,
            completedColor: reviewing ? purple : white,
            currentColor: reviewing ? violet : white,
            pendingColor: reviewing
                ? colors.textSecondary.withValues(alpha: .16)
                : white.withValues(alpha: .3),
          ),
          Text(
            copy.body,
            style: text.caption.copyWith(
              fontSize: 12,
              height: 1.55,
              color: reviewing ? colors.textSecondary : white,
            ),
          ),
          if (reviewing)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: onTap,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  foregroundColor: purple,
                  textStyle: text.bodyStrong.copyWith(fontSize: 14),
                ),
                child: label,
              ),
            )
          else ...[
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: white,
                foregroundColor: purple,
                minimumSize: const Size(0, 46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: text.bodyStrong.copyWith(fontSize: 15),
              ),
              child: label,
            ),
          ],
        ],
      ),
    );
  }
}
