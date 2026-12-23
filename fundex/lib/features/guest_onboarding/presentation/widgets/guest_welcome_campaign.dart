import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_locale_providers.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/welcome_campaign_provider.dart';

class GuestWelcomeCampaign extends ConsumerWidget {
  const GuestWelcomeCampaign({super.key, this.registrationComplete = false});
  final bool registrationComplete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    const white = AppColorTokens.brandWhite;
    const purple = AppColorTokens.brandPurple;
    final campaign = ref.watch(welcomeCampaignProvider).asData?.value;
    final language = resolveApiLanguageTagForLocale(
      Localizations.localeOf(context),
    );
    final offer = campaign?.offers[language];
    if (campaign?.enabled == false) return const SizedBox.shrink();
    if (registrationComplete) {
      return Padding(
        padding: const EdgeInsets.only(top: 20),
        child: AppCard(
          backgroundColor: AppColorTokens.brandNavy,
          borderColor: AppColorTokens.brandNavy,
          child: Column(
            children: [
              Text(
                offer?.intro ?? l.guestWelcomeOfferIntro,
                textAlign: TextAlign.center,
                style: type.bodySmall?.copyWith(color: white),
              ),
              const SizedBox(height: 6),
              Text(
                offer?.reward ?? l.guestWelcomeOfferReward,
                textAlign: TextAlign.center,
                style: type.titleLarge?.copyWith(
                  color: white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.signupOfferNote,
                textAlign: TextAlign.center,
                style: type.labelSmall?.copyWith(
                  color: white.withValues(alpha: .8),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: purple,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              const Icon(Icons.card_giftcard_outlined, size: 22, color: white),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer?.intro ?? l.guestWelcomeOfferIntro,
                      style: type.bodySmall?.copyWith(
                        color: white,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      offer?.reward ?? l.guestWelcomeOfferReward,
                      style: type.titleSmall?.copyWith(
                        color: white,
                        height: 1.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
