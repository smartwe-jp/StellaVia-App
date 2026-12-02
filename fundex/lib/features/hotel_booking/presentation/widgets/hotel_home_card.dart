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
import '../support/hotel_home_text_styles.dart';

/// Home-only composition; legacy detail/map/stay-benefit cards remain intact.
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
    final card = HotelPropertyCard(
      name: hotel.name,
      location: hotelListRegion(context.l10n, hotel.area, hotel.address),
      bookingList: true,
      imageUrl: hotel.imageUrl,
      previewImageAsset: previewImageAsset,
      onTap: disabled ? null : onTap,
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
        const Divider(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            if (count != null && count >= 0 && count <= 3)
              HotelRemainingRoomsLabel(
                count: count,
                textColor: colors.warningForeground,
                showFullBadge: stock == 0,
                unit: hotelRemainingUnitForHotelSummary(
                  buildingCode: hotel.buildingCode,
                ),
              ),
            Expanded(
              child: showNightlyMiles && miles != null
                  ? AppNumericText(
                      context.l10n.hotelMilesPerNight(miles),
                      numberStyle: context.appTextTheme.numericBody.copyWith(
                        fontSize: 18,
                        color: colors.textPrimary,
                      ),
                      unitStyle: context.appTextTheme.micro.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.textPrimary,
                      ),
                      textAlign: TextAlign.end,
                    )
                  : Text(
                      miles == null
                          ? context.l10n.hotelMilesRequiredUnknown
                          : hotelReferenceMilesLabel(
                              context,
                              miles,
                              starting: true,
                            ),
                      textAlign: TextAlign.end,
                      style: HotelHomeTextStyles.sectionTitle(context),
                    ),
            ),
          ],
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
