import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/hotel_models.dart';
import 'hotel_booking_providers.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';
import '../../../host_miles/domain/usecases/load_host_miles_home_usecase.dart';
import '../../../host_miles/presentation/providers/host_miles_providers.dart';

final hotelManagementIdentityProvider = Provider((ref) {
  if (ref.watch(isAuthenticatedProvider).asData?.value != true) return null;
  return ref.watch(
    currentAuthUserProvider.select((state) {
      final user = state.valueOrNull;
      return user == null ? null : (user.id, user.userId, user.username);
    }),
  );
});
// Account-specific family prevents a previous user's room counts being reused.
final hotelManagementTierResourceProvider = FutureProvider.autoDispose
    .family<HostMilesTier, Object>((ref, identity) {
      return LoadHostMilesHomeUseCase(
        ref.watch(hostMilesRepositoryProvider),
      ).loadTier();
    });
final hotelManagementTierProvider =
    Provider.autoDispose<AsyncValue<HostMilesTier>>((ref) {
      final identity = ref.watch(hotelManagementIdentityProvider);
      if (identity == null) return const AsyncLoading();
      return ref.watch(hotelManagementTierResourceProvider(identity));
    });
final hotelUnpaidOrdersResourceProvider = FutureProvider.autoDispose
    .family<List<HotelOrderSummary>, Object>((ref, identity) async {
      final fetch = ref.watch(fetchHotelOrderListUseCaseProvider);
      final language = ref.watch(hotelLocaleLanguageCodeProvider);
      var active = true;
      ref.onDispose(() => active = false);
      final orders = <HotelOrderSummary>[];
      final ids = <String>{};
      var seen = 0;
      for (var page = 1; active; page++) {
        final result = await fetch(
          languageCode: language,
          status: HotelOrderStatusFilter.awaitingPayment,
          page: page,
          limit: 5,
        );
        for (final order in result.orders) {
          final closed = switch (order.orderStatusCode) {
            5 || 6 || 70 || 80 || 98 => true,
            _ => false,
          };
          final unpaid =
              order.paymentStatusCode == 40 ||
              (order.paymentStatusCode == null && order.orderStatusCode == 1);
          if (unpaid && !closed && order.id.isNotEmpty && ids.add(order.id)) {
            orders.add(order);
          }
        }
        seen += result.orders.length;
        if (result.orders.isEmpty || seen >= result.totalCount) break;
      }
      return orders;
    });

final hotelUnpaidOrdersProvider =
    Provider.autoDispose<AsyncValue<List<HotelOrderSummary>>>((ref) {
      final identity = ref.watch(hotelManagementIdentityProvider);
      if (identity == null) return const AsyncLoading();
      return ref.watch(hotelUnpaidOrdersResourceProvider(identity));
    });

Future<void> refreshHotelManagement(WidgetRef ref) async {
  final identity = ref.read(hotelManagementIdentityProvider);
  if (identity == null) return;
  try {
    final orders = hotelUnpaidOrdersResourceProvider(identity);
    ref.invalidate(orders);
    await ref.read(orders.future);
  } catch (_) {
    // The orders provider exposes the error alongside its last successful value.
  }
}
