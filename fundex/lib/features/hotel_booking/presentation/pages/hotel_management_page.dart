import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../controllers/hotel_today_checkin_controller.dart';
import '../providers/hotel_booking_providers.dart';
import '../providers/hotel_management_providers.dart';
import '../widgets/hotel_bookings_refresh_scope.dart';
import '../widgets/hotel_management_actions.dart';
import '../widgets/hotel_management_summary.dart';

class HotelManagementPage extends ConsumerStatefulWidget {
  const HotelManagementPage({super.key});
  @override
  ConsumerState<HotelManagementPage> createState() =>
      _HotelManagementPageState();
}

class _HotelManagementPageState extends ConsumerState<HotelManagementPage> {
  final _scrollController = ScrollController();
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refresh() => refreshHotelManagement(ref);
  Future<void> _open(String path) async {
    await context.push(path);
    if (mounted && !path.startsWith('/bookings/')) await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(hotelManagementIdentityProvider, (previous, next) {
      if (previous != null && previous != next) {
        ref.invalidate(hotelTodayCheckInControllerProvider);
      }
    });
    final checkIns = ref.watch(hotelManagementIdentityProvider) == null
        ? const HotelTodayCheckInState(isLoading: true)
        : ref.watch(hotelTodayCheckInControllerProvider);
    return HotelBookingsRefreshScope(
      onRefresh: _refresh,
      child: Scaffold(
        appBar: AppNavigationBar.standardBack(
          context,
          title: context.l10n.mainTabBookings,
          onBack: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/profile');
            }
          },
        ),
        body: SafeArea(
          top: false,
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              children: [
                HotelManagementActions(
                  onOrders: () => _open('/bookings/history'),
                  onContacts: () => _open('/hotel-booking/contacts'),
                ),
                const SizedBox(height: 20),
                HotelManagementCheckIns(
                  state: checkIns,
                  onRetry: _refresh,
                  onDetails: (id) => context.push(
                    '/hotel-booking/orders/${Uri.encodeComponent(id)}',
                  ),
                  onCheckIn: (id) => context.push(
                    '/hotel-booking/check-in/${Uri.encodeComponent(id)}',
                  ),
                  onSearch: () => context.go('/hotel-booking'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
