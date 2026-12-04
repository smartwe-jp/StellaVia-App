import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/mypage_membership_providers.dart';
import 'my_page_membership_card.dart';
import 'my_page_membership_rooms.dart';
import 'my_page_summary_rank_card.dart';
import 'my_page_miles_expiry_sheet.dart';

class MyPageMembershipSection extends ConsumerWidget {
  const MyPageMembershipSection({super.key, this.summary = false});
  final bool summary;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tier = ref.watch(myPageTierProvider);
    final account = ref.watch(myPageMilesAccountProvider);
    final expiring = ref.watch(myPageExpiringMilesTotalProvider);
    final expiry = ref.watch(myPageMilesExpiryProvider);
    void openRanks() => context.push('/home/ranks');
    void openExpiry() => AppBottomSheet.showAdaptive(
      context: context,
      useRootNavigator: true,
      builder: (_) => const MyPageMilesExpirySheet(),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Column(
        children: [
          if (summary)
            MyPageSummaryRankCard(
              tier: tier.valueOrNull,
              expiringMiles: expiring,
              onRankTap: openRanks,
              onExpiryTap: openExpiry,
            )
          else ...[
            MyPageMembershipCard(tier: tier.valueOrNull, onRankTap: openRanks),
            const SizedBox(height: 12),
            MyPageMembershipRooms(
              account: account.valueOrNull,
              onHistoryTap: () => context.push('/profile/miles-history'),
              tier: tier.valueOrNull,
              expiringMiles: expiring,
              onExpiryTap: openExpiry,
            ),
          ],
          if (summary && (tier.isLoading || account.isLoading))
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          if (tier.hasError || account.hasError || expiry.hasError)
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.myPageChartLoadFailed,
                    style: context.appTextTheme.caption,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (expiry.hasError) {
                      ref.invalidate(myPageMilesExpiryProvider);
                    }
                    if (tier.hasError) {
                      ref.read(myPageTierProvider.notifier).refresh();
                    }
                    if (account.hasError) {
                      ref.read(myPageMilesAccountProvider.notifier).refresh();
                    }
                  },
                  child: Text(context.l10n.commonRetry),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
