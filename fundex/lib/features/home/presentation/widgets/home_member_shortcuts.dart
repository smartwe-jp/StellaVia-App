import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/presentation/support/host_miles_rank_theme.dart';
import '../../../member_profile/presentation/providers/member_profile_providers.dart';
import '../../../member_profile/presentation/providers/mypage_chart_providers.dart';
import '../../../member_profile/presentation/providers/mypage_membership_providers.dart';
import '../../../member_profile/presentation/support/my_page_identity_display.dart';
import '../support/home_member_profile_reminder_support.dart';
import 'home_verification_reminder.dart';
import 'home_rank_summary.dart';

class HomeMemberShortcuts extends ConsumerWidget {
  const HomeMemberShortcuts({
    super.key,
    this.showIdentity = true,
    this.showQuickActions = true,
  });

  final bool showIdentity;
  final bool showQuickActions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final profile = showIdentity ? ref.watch(memberBasicProfileProvider) : null;
    final locale = Localizations.localeOf(context);
    final name = profile == null ? '—' : myPageDisplayName(locale, profile);
    final japaneseName = [profile?.familyName, profile?.givenName]
        .whereType<String>()
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .join(' ');
    final tier = ref.watch(myPageTierProvider).valueOrNull;
    final rank = tier?.currentTier?.trim();
    final rankTheme = HostMilesRankTheme.of(rank ?? '');
    final entry = ref.watch(homeVerificationReminderProvider).valueOrNull;
    final card = homeMemberCard(entry);
    final colors = context.appColors;
    final actions = [
      ('funds', l.homeFindFunds, () => context.go('/funds')),
      ('hotels', l.homeFindHotels, () => context.go('/hotel-booking')),
      (
        'reservations',
        l.homeViewReservations,
        () => context.push('/bookings/history'),
      ),
      (
        'holdings',
        l.homeViewHeldFunds,
        () => context.push('/profile/my/section-list?type=active'),
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (card == HomeMemberCard.summary)
          HomeRankSummary(
            tier: tier,
            operatingBalance: ref.watch(myPageOperatingBalanceProvider),
            availableMiles: ref.watch(myPageAvailableMilesProvider),
          )
        else if (card != null)
          const HomeVerificationReminder(compact: true),
        if (showIdentity && card != null) const SizedBox(height: 12),
        if (showIdentity)
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 36),
            child: Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          locale.languageCode == 'ja' && japaneseName.isNotEmpty
                              ? l.homeAccountName(japaneseName)
                              : name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.appTextTheme.bodyStrong.copyWith(
                            fontSize: 15,
                          ),
                        ),
                        if (card != HomeMemberCard.summary &&
                            rank != null &&
                            rank.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 3,
                            ),
                            decoration: ShapeDecoration(
                              shape: const StadiumBorder(),
                              color: rankTheme == HostMilesRankTheme.regular
                                  ? colors.surfaceAlt
                                  : rankTheme.header,
                            ),
                            child: Text(
                              rank,
                              style: context.appTextTheme.chip.copyWith(
                                fontFamily: 'Jost',
                                fontSize: 12,
                                height: 16 / 12,
                                fontWeight: FontWeight.w500,
                                letterSpacing: .72,
                                color: rankTheme.headerInk,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/profile'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 36),
                      textStyle: context.appTextTheme.bodyStrong.copyWith(
                        fontSize: 12,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(l.mainTabProfile),
                        const Icon(Icons.chevron_right, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (showQuickActions) ...[
          const SizedBox(height: 12),
          for (var row = 0; row < 2; row++) ...[
            if (row != 0) const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (icon, label, open)
                      in actions.skip(row * 2).take(2))
                    Expanded(
                      child: AppCard(
                        onTap: open,
                        borderRadius: BorderRadius.circular(14),
                        padding: const EdgeInsets.fromLTRB(15, 13, 11, 13),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(
                              'assets/images/home-unverified-$icon.svg',
                              width: 22,
                              height: 22,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    label,
                                    style: context.appTextTheme.bodyStrong
                                        .copyWith(
                                          fontSize: 13,
                                          height: 20 / 13,
                                        ),
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/images/home-unverified-chevron.svg',
                                  width: 14,
                                  height: 14,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ],
    );
  }
}
