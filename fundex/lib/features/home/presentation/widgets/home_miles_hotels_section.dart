import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../hotel_booking/presentation/support/hotel_booking_presenter.dart';
import '../../../hotel_booking/presentation/support/hotel_detail_route_args.dart';
import '../../../hotel_booking/presentation/widgets/hotel_home_card.dart';
import '../providers/home_featured_hotels_provider.dart';

import 'home_featured_section.dart';

class HomeMilesHotelsSection extends StatelessWidget {
  const HomeMilesHotelsSection({
    super.key,
    required this.state,
    required this.onViewAll,
  });

  final VoidCallback onViewAll;
  final AsyncValue<HomeFeaturedHotels> state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final presenter = HotelBookingPresenter(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final preview = state.valueOrNull;
    return HomeFeaturedSection(
      title: l.homeFeaturedHotelsTitle,
      actionLabel: l.homeFeaturedHotelsSearch,
      onActionTap: onViewAll,
      status: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state.hasError)
            Text(l.hotelRefreshFailed, style: context.appTextTheme.bodyMuted),
          if (state.isLoading && (preview?.hotels.isEmpty ?? true))
            const Center(child: CircularProgressIndicator.adaptive()),
          if (state.hasValue &&
              !state.isLoading &&
              !state.hasError &&
              preview?.hotels.isEmpty == true)
            Text(l.hotelEmptyResults, style: context.appTextTheme.bodyMuted),
        ],
      ),
      cards: [
        if (preview != null)
          for (final hotel in preview.hotels)
            HotelHomeCard(
              hotel: hotel,
              presenter: presenter,
              hostMilesMode: true,
              showNightlyMiles: preview.criteria.nights == 1,
              onTap: () => context.push(
                '/hotel-booking/${Uri.encodeComponent(hotel.id)}',
                extra: HotelDetailRouteArgs(
                  criteria: preview.criteria,
                  buildingCode: hotel.buildingCode,
                  mode: HotelBookingMode.hostMiles,
                ),
              ),
            ),
      ],
    );
  }
}
