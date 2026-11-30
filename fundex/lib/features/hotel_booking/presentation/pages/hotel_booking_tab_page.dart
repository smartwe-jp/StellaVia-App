import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../../domain/entities/hotel_models.dart';
import '../providers/hotel_booking_providers.dart';
import '../providers/hotel_host_miles_provider.dart';
import '../support/hotel_detail_route_args.dart';
import '../widgets/hotel_home_header.dart';
import '../widgets/hotel_regular_list.dart';
import 'hotel_host_miles_page.dart';

class HotelBookingTabPage extends ConsumerStatefulWidget {
  const HotelBookingTabPage({super.key, this.miles = false});
  final bool miles;
  @override
  ConsumerState<HotelBookingTabPage> createState() =>
      _HotelBookingTabPageState();
}

class _HotelBookingTabPageState extends ConsumerState<HotelBookingTabPage> {
  final _regularScroll = ScrollController();
  final _milesScroll = ScrollController();
  HotelSearchCriteria? _milesSeed;
  late bool _visitedRegular;
  late bool _visitedMiles;
  @override
  void initState() {
    super.initState();
    _visitedRegular = !widget.miles;
    _visitedMiles = widget.miles;
  }

  @override
  void didUpdateWidget(HotelBookingTabPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.miles && !_visitedMiles) {
      _milesSeed = ref.read(hotelBookingControllerProvider).criteria;
      _visitedMiles = true;
    }
    if (!widget.miles) _visitedRegular = true;
  }

  @override
  void dispose() {
    _regularScroll.dispose();
    _milesScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final label = Theme.of(context).textTheme.labelLarge;
    return MainShellTabRefreshScope(
      tabIndex: MainShellTab.hotel.index,
      scrollController: widget.miles ? _milesScroll : _regularScroll,
      onRefresh: (_) => widget.miles
          ? ref.read(hotelHostMilesProvider(_milesSeed).notifier).refresh()
          : ref.read(hotelBookingControllerProvider.notifier).refresh(),
      child: ColoredBox(
        color: colors.background,
        child: Column(
          children: [
            AppScrollNavigationBar(
              reveal: ref.watch(mainShellChromeRevealProvider),
              backgroundColor: colors.surface,
              navigationBar: HotelHomeNavigationBar(
                onBack:
                    ref.watch(isAuthenticatedProvider).asData?.value == false
                    ? () => context.go('/guest-guide/discover')
                    : null,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: AppDualSegmentedControl<bool>(
                value: widget.miles,
                height: 36,
                radius: 24,
                style: AppSegmentedControlStyle(
                  padding: const EdgeInsets.all(3),
                  itemPadding: EdgeInsets.zero,
                  selectedBackgroundColor: colors.surface,
                  border: const Border(),
                  shadows: const [],
                  selectedTextStyle: label?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedTextStyle: label?.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                first: AppDualSegmentItem(
                  value: false,
                  label: context.l10n.hotelDetailOrdinaryBookNow,
                ),
                second: AppDualSegmentItem(
                  value: true,
                  label: context.l10n.hotelMilesTabLabel,
                ),
                onChanged: (miles) {
                  if (miles != widget.miles) {
                    context.go(
                      miles ? hotelMilesTabLocation : '/hotel-booking',
                    );
                  }
                },
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: widget.miles ? 1 : 0,
                children: [
                  if (_visitedRegular)
                    HotelRegularList(
                      scrollController: _regularScroll,
                      active: !widget.miles,
                    )
                  else
                    const SizedBox.shrink(),
                  if (_visitedMiles)
                    HotelHostMilesPage(
                      initialCriteria: _milesSeed,
                      scrollController: _milesScroll,
                      active: widget.miles,
                    )
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
