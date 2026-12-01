import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'hotel_reservation_order_card.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_management_styles.dart';
import '../../domain/entities/hotel_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HotelManagementUnpaidOrders extends StatelessWidget {
  const HotelManagementUnpaidOrders({
    super.key,
    required this.orders,
    required this.onRetry,
    required this.onSearch,
    required this.onOrder,
  });
  final AsyncValue<List<HotelOrderSummary>> orders;
  final Future<void> Function() onRetry;
  final VoidCallback onSearch;
  final ValueChanged<String> onOrder;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final items = orders.valueOrNull ?? const <HotelOrderSummary>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.hotelManagementUnpaidOrders,
          style: HotelManagementStyles.nextTitle(context),
        ),
        const SizedBox(height: 12),
        if (items.isNotEmpty) ...[
          for (final order in items) ...[
            if (order != items.first) const SizedBox(height: 12),
            HotelReservationOrderCard(
              key: ValueKey(order.id),
              order: order,
              onTap: () => onOrder(order.id),
              onRefresh: onRetry,
              onExpired: onRetry,
            ),
          ],
        ] else if (!orders.hasError && orders.hasValue)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                colors.textPrimary.withValues(alpha: .045),
                colors.surface,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  l.hotelManagementNoUnpaidOrders,
                  style: context.appTextTheme.bodyMuted.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: onSearch,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    backgroundColor: colors.brandPrimaryDark,
                    foregroundColor: colors.brandWhite,
                  ),
                  child: Text(l.homeFindHotels),
                ),
              ],
            ),
          )
        else if (orders.isLoading && !orders.hasError)
          const Center(child: CircularProgressIndicator.adaptive()),
        if (orders.hasError)
          TextButton(
            onPressed: onRetry,
            child: Text('${l.hotelLoadFailed} · ${l.commonRetry}'),
          ),
      ],
    );
  }
}
