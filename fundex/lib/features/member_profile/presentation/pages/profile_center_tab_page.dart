import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../home/presentation/support/home_member_profile_reminder_support.dart';
import '../../../home/presentation/widgets/home_verification_reminder.dart';
import '../../../../app/navigation/app_root_tab_refresh.dart';
import '../../../../app/network/app_network_connectivity_providers.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../../../notifications/presentation/providers/notifications_providers.dart';
import '../providers/member_profile_providers.dart';
import '../providers/verification_entry_provider.dart';
import '../support/member_profile_entry_navigation.dart';
import '../support/mypage_section_support.dart';
import '../widgets/my_page_identity_header.dart';
import '../widgets/my_page_shortcuts.dart';
import '../widgets/my_page_tab_scaffold.dart';
import '../widgets/my_page_chart_refresh_scope.dart';
import '../widgets/my_page_membership_section.dart';
import '../providers/mypage_membership_providers.dart';

class ProfileCenterTabPage extends ConsumerStatefulWidget {
  const ProfileCenterTabPage({super.key});

  @override
  ConsumerState<ProfileCenterTabPage> createState() =>
      _ProfileCenterTabPageState();
}

class _ProfileCenterTabPageState extends ConsumerState<ProfileCenterTabPage> {
  final ScrollController _scrollController = ScrollController();

  bool _openingMemberProfile = false;

  Future<void> _openMemberProfile() async {
    if (_openingMemberProfile) return;
    _openingMemberProfile = true;
    try {
      await openMemberProfileEntry(context, ref);
      if (mounted) ref.invalidate(homeVerificationReminderProvider);
    } finally {
      _openingMemberProfile = false;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void openSettings() => context.push('/profile/settings');
    final ref = this.ref;
    final card = homeMemberCard(
      ref.watch(homeVerificationReminderProvider).valueOrNull,
    );
    final unreadNotificationCount = ref.watch(
      notificationsControllerProvider.select((state) => state.unreadCount),
    );
    return MainShellTabRefreshScope(
      tabIndex: MainShellTab.profile.index,
      onRefresh: (_) => _refreshPage(),
      scrollController: _scrollController,
      child: MyPageTabScaffold(
        unread: unreadNotificationCount,
        onSettings: openSettings,
        onNotifications: () => context.push('/profile/notifications'),
        onRefresh: _refreshPage,
        scrollController: _scrollController,
        children: [
          const MyPageIdentityHeader(),
          if (card == HomeMemberCard.summary)
            const MyPageChartRefreshScope(child: MyPageMembershipSection())
          else if (card == HomeMemberCard.registration ||
              card == HomeMemberCard.review)
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: HomeVerificationReminder(compact: true),
            ),
          MyPageShortcuts(
            onSummary: () => context.push('/profile/summary'),
            onFunds: () => context.push(hostFundManagementLocation),
            onTrades: () => context.push('/profile/my/secondary-market'),
            onBankSettings: () => context.push('/profile/wallet/bank-settings'),
            onMiles: () => context.push('/profile/miles'),
            onBookings: () => context.push('/bookings'),
            onTwoFactor: () => context.push('/profile/settings/two-factor'),
            onFaq: () => context.push('/profile/settings/faq'),
            onMember: _openMemberProfile,
            onDocuments: () => context.push('/profile/settings/contracts'),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshPage() async {
    if (shouldSkipAppNetworkRefresh(ref)) {
      return;
    }
    ref.invalidate(homeVerificationReminderProvider);
    ref.invalidate(verificationEntryProvider);
    await Future.wait<void>([
      refreshMemberProfileVerificationState(ref, isMounted: () => mounted),
      refreshRootTabSharedData(ref),
      ref.read(myPageTierProvider.notifier).refresh(),
      ref
          .refresh(myPageMilesExpiryProvider.future)
          .then<void>((_) {}, onError: (Object _) {}),
      ref.read(myPageMilesAccountProvider.notifier).refresh(),
    ]);
  }
}
