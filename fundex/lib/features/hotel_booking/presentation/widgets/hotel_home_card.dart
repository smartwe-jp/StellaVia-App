import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../support/hotel_list_region.dart';
import '../support/hotel_reference_miles_display.dart';
import '../support/hotel_miles_display.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/hotel_models.dart';
import '../support/hotel_booking_presenter.dart';
import 'hotel_ordinary_card.dart';
import 'hotel_property_card.dart';
import 'hotel_remaining_rooms_label.dart';
import 'hotel_miles_card_footer.dart';

/// Hotel list and home preview card.
class HotelHomeCard extends StatelessWidget {
  const HotelHomeCard({
    super.key,
    required this.hotel,
    required this.presenter,
    this.onTap,
    this.onMapTap,
    this.onDiscountTap,
    this.requiredMiles,
    this.hostMilesMode = false,
    this.showNightlyMiles = false,
    this.memberRoomLimit,
    this.previewImageAsset,
  });
  final HotelSummary hotel;
  final HotelBookingPresenter presenter;
  final VoidCallback? onTap;
  final VoidCallback? onMapTap;
  final VoidCallback? onDiscountTap;
  final int? requiredMiles;
  final bool hostMilesMode;
  final bool showNightlyMiles;
  final int? memberRoomLimit;
  final String? previewImageAsset;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final miles =
        requiredMiles ?? (hostMilesMode ? hotel.startingPoints : null);
    final isMiles = hostMilesMode || miles != null;
    if (!isMiles) {
      return HotelOrdinaryCard(
        hotel: hotel,
        presenter: presenter,
        onTap: onTap,
        onMapTap: onMapTap,
        onDiscountTap: onDiscountTap,
        previewImageAsset: previewImageAsset,
      );
    }
    final disabled = !hotel.stayBenefitParticipate;
    final stock = hotel.isBookable ? hotel.remainingRooms : 0;
    final count = milesBookableRoomCount(stock, memberRoomLimit);
    final radius = BorderRadius.circular(20);
    final select = disabled ? null : onTap;
    final region = hotelListRegion(context.l10n, hotel.area, hotel.address);
    final card = HotelPropertyCard(
      name: hotel.name,
      location: region.isEmpty ? hotel.address.trim() : region,
      bookingList: true,
      imageUrl: hotel.imageUrl,
      previewImageAsset: previewImageAsset,
      onTap: select,
      details: [
        if (disabled) ...[
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              context.l10n.hotelMilesDateIneligible,
              textAlign: TextAlign.right,
              style: text.labelSmall?.copyWith(color: colors.textSecondary),
            ),
          ),
        ],
        const SizedBox(height: 14),
        HotelMilesCardFooter(
          count: count,
          soldOut: stock == 0,
          unit: hotelRemainingUnitForHotelSummary(
            buildingCode: hotel.buildingCode,
          ),
          price: miles == null
              ? context.l10n.hotelMilesRequiredUnknown
              : showNightlyMiles
              ? context.l10n.hotelMilesPerNight(miles)
              : hotelReferenceMilesLabel(context, miles, starting: true),
          onSelect: select,
        ),
      ],
    );
    if (!disabled) return card;
    return Semantics(
      enabled: false,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          color: colors.surface.withValues(alpha: 0.32),
          borderRadius: radius,
        ),
        child: card,
      ),
    );
  }
}
