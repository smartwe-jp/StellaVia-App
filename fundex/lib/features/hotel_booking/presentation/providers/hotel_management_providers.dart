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
final hotelNextStayResourceProvider = FutureProvider.autoDispose
    .family<HotelOrderSummary?, Object>((ref, identity) async {
      final fetch = ref.watch(fetchHotelOrderListUseCaseProvider);
      final language = ref.watch(hotelLocaleLanguageCodeProvider);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      var active = true;
      ref.onDispose(() => active = false);
      HotelOrderSummary? nearest;
      DateTime? nearestDate;
      var seen = 0;
      for (var page = 1; active; page++) {
        final result = await fetch(
          languageCode: language,
          status: HotelOrderStatusFilter.all,
          page: page,
          limit: 5,
        );
        for (final order in result.orders) {
          if (order.orderStatusCode != 2 && order.orderStatusCode != 3) {
            continue;
          }
          final date = DateTime.tryParse(
            order.checkIn.trim().replaceAll('/', '-'),
          );
          if (date == null || date.isBefore(today) || order.id.trim().isEmpty) {
            continue;
          }
          if (nearestDate == null || date.isBefore(nearestDate)) {
            nearest = order;
            nearestDate = date;
          }
        }
        seen += result.orders.length;
        if (result.orders.isEmpty || seen >= result.totalCount) break;
      }
      return nearest;
    });

final hotelNextStayProvider =
    Provider.autoDispose<AsyncValue<HotelOrderSummary?>>((ref) {
      final identity = ref.watch(hotelManagementIdentityProvider);
      if (identity == null) return const AsyncLoading();
      return ref.watch(hotelNextStayResourceProvider(identity));
    });

Future<void> refreshHotelManagement(WidgetRef ref) async {
  final identity = ref.read(hotelManagementIdentityProvider);
  if (identity == null) return;
  try {
    await Future.wait<Object?>([
      ref.refresh(hotelManagementTierResourceProvider(identity).future),
      ref.refresh(hotelNextStayResourceProvider(identity).future),
    ]);
  } catch (_) {
    // Each resource exposes its own error alongside its last successful value.
  }
}
