import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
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
    final orders = ref.watch(hotelUnpaidOrdersProvider);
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
                  onCheckIn: () => _open('/hotel-booking/check-in'),
                  onCoupons: () => _open('/hotel-booking/coupons'),
                  onContacts: () => _open('/hotel-booking/contacts'),
                ),
                const SizedBox(height: 20),
                HotelManagementUnpaidOrders(
                  orders: orders,
                  onRetry: _refresh,
                  onOrder: (id) =>
                      _open('/bookings/${Uri.encodeComponent(id)}'),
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
