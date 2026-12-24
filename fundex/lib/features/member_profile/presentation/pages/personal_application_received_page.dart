import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_locale_providers.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../guest_onboarding/presentation/providers/welcome_campaign_provider.dart';
import '../providers/verification_entry_provider.dart';

class PersonalApplicationReceivedPage extends ConsumerWidget {
  const PersonalApplicationReceivedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final campaign = ref.watch(welcomeCampaignProvider).asData?.value;
    final offer =
        campaign?.offers[resolveApiLanguageTagForLocale(
          Localizations.localeOf(context),
        )];
    void home() => context.go('/home');
    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) home();
      },
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppNavigationBar.standardBack(
          context,
          title: l.memberProfileFlowTitle,
          onBack: home,
        ),
        body: SafeArea(
          top: false,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 36,
                          backgroundColor: colors.primarySubtle,
                          child: Transform.rotate(
                            angle: -.75,
                            child: Icon(
                              Icons.send_outlined,
                              size: 34,
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l.personalReceivedTitle,
                        textAlign: TextAlign.center,
                        style: text.headlineSmall?.copyWith(
                          height: 1.45,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l.personalReceivedBody,
                        textAlign: TextAlign.center,
                        style: text.bodyMedium?.copyWith(
                          height: 1.65,
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppCard(
                        backgroundColor: colors.surfaceAlt,
                        borderColor: colors.surfaceAlt,
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 43,
                              child: Text(
                                l.personalReceivedStatus,
                                style: text.bodySmall?.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              flex: 57,
                              child: FittedBox(
                                alignment: AlignmentDirectional.centerEnd,
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  l.personalReceivedPending,
                                  maxLines: 1,
                                  softWrap: false,
                                  style: text.labelLarge?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (campaign?.enabled == true && offer != null) ...[
                        const SizedBox(height: 14),
                        AppCard(
                          backgroundColor: colors.primarySubtle,
                          borderColor: colors.primarySubtle,
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Icon(
                                Icons.star_border_rounded,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${offer.intro} ${offer.reward}\n${l.signupOfferNote}',
                                  style: text.labelMedium?.copyWith(
                                    height: 1.55,
                                    color: colors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      const Spacer(),
                      AppButton(
                        variant: AppButtonVariant.secondary,
                        minHeight: 54,
                        label: l.personalReceivedCheck,
                        style: OutlinedButton.styleFrom(
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          ref.invalidate(verificationEntryProvider);
                          context.push('/home/verification');
                        },
                      ),
                      const SizedBox(height: 14),
                      AppButton(
                        minHeight: 54,
                        label: l.personalReceivedHome,
                        style: FilledButton.styleFrom(
                          shape: const StadiumBorder(),
                        ),
                        onPressed: home,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
