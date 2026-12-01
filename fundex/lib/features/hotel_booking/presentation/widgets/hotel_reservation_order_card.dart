import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/hotel_models.dart';
import '../providers/hotel_booking_providers.dart';
import '../support/hotel_booking_presenter.dart';
import '../support/hotel_order_cancel_flow.dart';
import '../support/hotel_payment_route_args.dart';
import 'hotel_order_list_widgets.dart';
import 'hotel_payment_method_widgets.dart';

class HotelReservationOrderCard extends ConsumerWidget {
  const HotelReservationOrderCard({
    super.key,
    required this.order,
    required this.onTap,
    required this.onRefresh,
    required this.onExpired,
  });

  final HotelOrderSummary order;
  final VoidCallback onTap, onExpired;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return HotelOrderSummaryCard(
      order: order,
      presenter: HotelBookingPresenter(
        Localizations.localeOf(context).toLanguageTag(),
      ),
      onTap: onTap,
      onPaymentCountdownExpired: onExpired,
      onCancel: () => runHotelOrderCancelFlow(
        context: context,
        ref: ref,
        languageCode: ref.read(hotelLocaleLanguageCodeProvider),
        orderId: order.id,
        onCancelled: onRefresh,
      ),
      onPay: () async {
        if (order.id.isEmpty) return;
        final paid = await context.push<bool>(
          '/hotel-booking/payment',
          extra: HotelPaymentRouteArgs(
            orderId: order.id,
            totalAmount: order.totalAmount ?? 0,
            initialPaymentMethod: hotelPaymentMethodFromCode(order.payCode),
            redirectToOrderDetailOnSuccess: false,
          ),
        );
        if (paid == true && context.mounted) await onRefresh();
      },
    );
  }
}
