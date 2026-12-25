import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../../../main_shell/presentation/widgets/main_tab_navigation_bar.dart';
import '../providers/hotel_host_miles_provider.dart';
import 'hotel_host_miles_page.dart';

class HotelBookingTabPage extends ConsumerStatefulWidget {
  const HotelBookingTabPage({super.key});
  @override
  ConsumerState<HotelBookingTabPage> createState() =>
      _HotelBookingTabPageState();
}

class _HotelBookingTabPageState extends ConsumerState<HotelBookingTabPage> {
  final _milesScroll = ScrollController();

  @override
  void dispose() {
    _milesScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final signedIn = ref.watch(isAuthenticatedProvider).asData?.value;
    return MainShellTabRefreshScope(
      tabIndex: MainShellTab.hotel.index,
      scrollController: _milesScroll,
      onRefresh: (_) =>
          ref.read(hotelHostMilesProvider(null).notifier).refresh(),
      child: ColoredBox(
        color: colors.background,
        child: Column(
          children: [
            AppScrollNavigationBar(
              reveal: ref.watch(mainShellChromeRevealProvider),
              backgroundColor: colors.surface,
              navigationBar: MainTabNavigationBar(
                title: Text(context.l10n.homeFeaturedHotelsTitle),
                onBack: signedIn == false
                    ? () => context.go('/guest-guide/discover')
                    : null,
                actions: [
                  if (signedIn == true)
                    IconButton(
                      tooltip: context.l10n.mainTabBookings,
                      onPressed: () => context.push('/bookings'),
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        Symbols.event_available,
                        color: colors.primary,
                        size: 24,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(child: HotelHostMilesPage(scrollController: _milesScroll)),
          ],
        ),
      ),
    );
  }
}
