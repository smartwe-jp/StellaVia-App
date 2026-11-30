import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/network/app_network_connectivity_providers.dart';
import '../../../../app/navigation/app_root_tab_refresh.dart';
import '../providers/home_featured_hotels_provider.dart';
import '../widgets/home_miles_hotels_section.dart';
import '../widgets/home_featured_section.dart';
import '../support/home_featured_fund_card_mapper.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../investment/domain/entities/fund_project.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../../../member_profile/presentation/providers/member_profile_providers.dart';
import '../../../notifications/presentation/providers/notifications_providers.dart';

import '../widgets/home_redesign_header.dart';
import '../widgets/home_unverified_member.dart';
import '../support/home_member_profile_reminder_support.dart';
import '../widgets/home_service_banners.dart';
import '../widgets/home_quick_actions.dart';
import '../widgets/home_verification_reminder.dart';
import '../widgets/home_contact_verification_reminders.dart';
import '../../../settings/presentation/providers/settings_two_factor_providers.dart';
import '../widgets/home_miles_data_sections.dart';
import '../../../member_profile/presentation/providers/mypage_membership_providers.dart';
import '../widgets/home_miles_refresh_scope.dart';
import '../providers/home_miles_providers.dart';
import '../widgets/home_simulation_card.dart';
import '../support/home_design_theme.dart';

class HomeOverviewTabPage extends ConsumerStatefulWidget {
  const HomeOverviewTabPage({super.key}) : _guestGuide = false;
  const HomeOverviewTabPage.guestGuide({super.key}) : _guestGuide = true;

  final bool _guestGuide;

  @override
  ConsumerState<HomeOverviewTabPage> createState() =>
      _HomeOverviewTabPageState();
}

class _HomeOverviewTabPageState extends ConsumerState<HomeOverviewTabPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    final l10n = context.l10n;
    final authState = ref.watch(isAuthenticatedProvider);
    final networkAvailability =
        ref.watch(appNetworkAvailabilityProvider).asData?.value ??
        AppNetworkAvailability.online;
    final networkAccessState = ref.watch(appNetworkAccessStateProvider);
    final isAuthenticated = authState.asData?.value ?? false;
    final entry = isAuthenticated
        ? ref.watch(homeVerificationReminderProvider).valueOrNull
        : null;
    final beforeVerification =
        entry != null && !hasCompletedHomeIdentityVerification(entry);
    final unreadNotificationCount = isAuthenticated
        ? ref.watch(
            notificationsControllerProvider.select(
              (state) => state.unreadCount,
            ),
          )
        : 0;
    final featuredHotels = ref.watch(homeFeaturedHotelsProvider);
    final asyncProjects = ref.watch(fundProjectListProvider);
    final projects = asyncProjects.valueOrNull ?? const <FundProject>[];
    final featuredProjects = projects.take(4).toList(growable: false);
    final featuredFundCards = featuredProjects
        .map(
          (FundProject project) => FundFeaturedFundCard(
            shadowPadding: EdgeInsets.zero,
            data: buildHomeFeaturedFundCardData(context, project),
            yieldLabel: l10n.homeEstimatedYieldLabel,
            periodLabel: l10n.fundListPeriodLabel,
            minimumInvestmentLabel: l10n.fundDetailMinimumInvestmentLabel,
            fundDetailAchievementRateLabel: l10n.fundDetailAchievementRateLabel,
          ),
        )
        .toList(growable: false);
    final loadError = asyncProjects.asError;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return HomeMilesRefreshScope(
      onRefresh: () => _refreshHomeMiles(ref),
      child: ColoredBox(
        color: HomeDesignTheme.background(context),
        child: Column(
          children: [
            AppScrollNavigationBar(
              reveal: widget._guestGuide
                  ? 1
                  : ref.watch(mainShellChromeRevealProvider),
              backgroundColor: isAuthenticated
                  ? context.appColors.surface
                  : HomeDesignTheme.background(context),
              navigationBar: PreferredSize(
                preferredSize: Size.fromHeight(beforeVerification ? 52 : 56),
                child: HomeRedesignHeader(
                  isAuthenticated: isAuthenticated,
                  beforeVerification: beforeVerification,
                  unreadCount: unreadNotificationCount,
                  onLogin: () => context.push('/login'),
                  onSettings: () => context.push('/profile/settings'),
                  onNotifications: () => context.push('/profile/notifications'),
                ),
              ),
            ),
            if (networkAccessState == AppNetworkAccessState.denied ||
                (_isApplePlatform &&
                    networkAvailability == AppNetworkAvailability.offline))
              AppNetworkStatusBar(
                title: l10n.networkAccessDeniedBannerTitle,
                message: l10n.networkAccessDeniedBannerMessage,
                icon: Icons.wifi_find_outlined,
              )
            else if (networkAvailability == AppNetworkAvailability.offline)
              AppNetworkStatusBar(
                title: l10n.networkOfflineBannerTitle,
                message: l10n.networkOfflineBannerMessage,
              ),
            Expanded(
              child: _withTabRefresh(
                RefreshIndicator(
                  onRefresh: () =>
                      _refreshHomeOverviewTab(ref, refreshHotels: true),
                  child: ListView(
                    key: const Key('home_tab_content'),
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 24),
                    children: [
                      HomeServiceBanners(
                        key: ValueKey(beforeVerification),
                        beforeVerification: beforeVerification,
                      ),
                      if (beforeVerification)
                        const Padding(
                          padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                          child: HomeUnverifiedMember(),
                        ),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: UiTokens.spacing16,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: 12),
                            if (isAuthenticated && !beforeVerification) ...[
                              HomeMilesAccountSection(
                                onTap: () =>
                                    context.push('/hotel-booking/host-miles'),
                              ),
                              const SizedBox(height: 12),
                              HomeQuickActions(
                                onFunds: () => context.go('/funds'),
                                onHotels: () => context.go('/hotel-booking'),
                                onReservations: () =>
                                    context.push('/bookings/history'),
                                onHeldFunds: () => context.push(
                                  '/profile/my/section-list?type=active',
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            HomeSimulationCard(
                              onTap: () => context.push(
                                widget._guestGuide
                                    ? '/guest-guide/simulation'
                                    : '/home/simulation',
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (isAuthenticated) ...[
                              if (!beforeVerification)
                                const HomeVerificationReminder(),
                              const HomeContactVerificationReminders(),
                            ],
                            if (asyncProjects.isLoading && projects.isEmpty)
                              const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator.adaptive(),
                                ),
                              ),
                            if (loadError != null && projects.isEmpty)
                              Column(
                                children: [
                                  Text(
                                    l10n.fundListLoadError,
                                    textAlign: TextAlign.center,
                                    style: context.appTextTheme.bodyMuted,
                                  ),
                                  AppButton(
                                    label: l10n.fundListRetry,
                                    variant: AppButtonVariant.text,
                                    onPressed: () =>
                                        ref.invalidate(fundProjectListProvider),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      if (featuredFundCards.isNotEmpty) ...[
                        HomeFeaturedSection(
                          title: l10n.homeFeaturedFundsTitle,
                          actionLabel: l10n.homeViewAllAction,
                          onActionTap: () {
                            if (isAuthenticated) {
                              context.go('/funds');
                            } else {
                              context.push('/guest-guide/funds');
                            }
                          },
                          cards: featuredFundCards,
                        ),
                        const SizedBox(height: 20),
                      ],
                      HomeMilesHotelsSection(
                        state: featuredHotels,
                        onViewAll: () => context.push(
                          isAuthenticated
                              ? '/hotel-booking/host-miles'
                              : '/guest-guide/hotels',
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
            if (!isAuthenticated)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  18,
                  12,
                  18,
                  widget._guestGuide ? bottomInset : 12,
                ),
                child: AppButton(
                  label: l10n.homeRegisterFree,
                  onPressed: () => context.push('/guest-guide/register'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _withTabRefresh(Widget child) {
    if (widget._guestGuide) return child;
    return MainShellTabRefreshScope(
      tabIndex: MainShellTab.home.index,
      onRefresh: _refreshHomeOverviewTab,
      scrollController: _scrollController,
      child: child,
    );
  }
}

bool get _isApplePlatform =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS);

Future<void> _refreshHomeOverviewTab(
  WidgetRef ref, {
  bool refreshHotels = false,
}) async {
  if (shouldSkipAppNetworkRefresh(ref)) return;
  ref.invalidate(homeVerificationReminderProvider);
  if (ref.read(isAuthenticatedProvider).asData?.value == true) {
    ref.invalidate(settingsRemoteVerificationStatusProvider);
    ref.invalidate(settingsEmailVerifiedProvider);
  }
  ref.invalidate(fundProjectListProvider);
  ref.invalidate(memberProfileDetailsProvider);
  await Future.wait<void>([
    _refreshHomeMiles(ref),
    refreshRootTabSharedData(ref),
    ref.refresh(fundProjectListProvider.future).then((_) {}),
    if (refreshHotels)
      ref
          .refresh(homeFeaturedHotelsProvider.future)
          .then<void>((_) {}, onError: (Object _) {}),
    ref.refresh(memberProfileDetailsProvider.future).then((_) {}),
  ]);
}

Future<void> _refreshHomeMiles(WidgetRef ref) async {
  if (shouldSkipAppNetworkRefresh(ref)) return;
  await Future.wait<void>([
    ref.read(homeMilesRulesProvider.notifier).refresh(),
    if (ref.read(isAuthenticatedProvider).asData?.value == true)
      ref.read(homeMilesAccountProvider.notifier).refresh(),
    if (ref.read(myPageMembershipIdentityProvider) != null)
      ref.read(myPageTierProvider.notifier).refresh(),
  ]);
}
