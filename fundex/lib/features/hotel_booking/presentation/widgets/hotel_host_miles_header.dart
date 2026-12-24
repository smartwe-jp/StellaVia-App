import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../controllers/hotel_host_miles_controller.dart';
import '../../domain/entities/hotel_models.dart';
import 'hotel_home_search.dart';
import 'hotel_search_feedback.dart';

class HotelHostMilesHeader extends ConsumerWidget {
  const HotelHostMilesHeader({
    super.key,
    required this.state,
    required this.authenticated,
    required this.onLogin,
    required this.onRetry,
    required this.onApply,
  });
  final HotelHostMilesState state;
  final bool authenticated;
  final VoidCallback onLogin, onRetry;
  final Future<void> Function(HotelSearchCriteria) onApply;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final empty =
        !state.hotels.isLoading &&
        state.hotels.error == null &&
        state.hotels.hotels.isEmpty;
    final results = empty
        ? l.hotelNoRoomsCount
        : l.hotelHomeResults(state.hotels.totalCount);
    final countStart =
        RegExp(r'\d').firstMatch(results)?.start ?? results.length;
    final search = HotelHomeSearch(
      criteria: state.hotels.criteria,
      onApply: onApply,
      allowMultiNightBenefits: true,
      leadTimeMonths: state.tier.valueOrNull?.leadTimeMonths,
      remainingBookingRooms: state.tier.valueOrNull?.remainingBookingRooms,
      showRoomCount: state.searchSubmitted,
      hints: [
        if (state.tier.valueOrNull?.leadTimeMonths case final months?)
          l.hotelMilesAdvanceMonths(months),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!authenticated)
          AppButton(
            label: l.hotelMilesLogin,
            onPressed: onLogin,
            variant: AppButtonVariant.text,
          ),
        if (state.tier.isLoading) const LinearProgressIndicator(),
        if (state.tier.hasError)
          AppButton(
            label: '${l.homeDataLoadError} ${l.commonRetry}',
            onPressed: onRetry,
            variant: AppButtonVariant.text,
          ),
        if (!authenticated || state.tier.isLoading || state.tier.hasError)
          const SizedBox(height: 18),
        search,
        if (state.exceedsRoomQuota) ...[
          const SizedBox(height: 16),
          HotelQuotaNotice(
            criteria: state.hotels.criteria,
            tier: state.tier.valueOrNull!,
            onChange: () => search.open(context, ref),
          ),
        ] else ...[
          const SizedBox(height: 10),
          if (!empty)
            HotelHomeFilters(
              criteria: state.hotels.criteria,
              onApply: onApply,
              sortByMiles: true,
            ),
          const SizedBox(height: 8),
          if (!state.hotels.isLoading && state.hotels.error == null)
            Text.rich(
              TextSpan(
                text: results.substring(0, countStart),
                children: [
                  TextSpan(
                    text: results.substring(countStart),
                    style: TextStyle(color: context.appColors.textSecondary),
                  ),
                ],
              ),
              style: Theme.of(context).textTheme.labelLarge,
            ),
          const SizedBox(height: 10),
          if (empty) HotelNoRooms(onChange: () => search.open(context, ref)),
        ],
      ],
    );
  }
}
