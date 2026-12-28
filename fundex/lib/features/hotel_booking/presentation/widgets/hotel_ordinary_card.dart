import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/hotel_models.dart';
import '../support/hotel_booking_presenter.dart';
import '../support/hotel_list_region.dart';
import 'hotel_card_photo.dart';
import 'hotel_discount_badge.dart';
import 'hotel_remaining_rooms_label.dart';

class HotelOrdinaryCard extends StatelessWidget {
  const HotelOrdinaryCard({
    super.key,
    required this.hotel,
    required this.presenter,
    this.onTap,
    this.onMapTap,
    this.onDiscountTap,
    this.previewImageAsset,
  });
  final HotelSummary hotel;
  final HotelBookingPresenter presenter;
  final VoidCallback? onTap, onMapTap, onDiscountTap;
  final String? previewImageAsset;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final styles = Theme.of(context).textTheme;
    final region = hotelListRegion(context.l10n, hotel.area, hotel.address);
    final stock = hotel.isBookable ? hotel.remainingRooms : 0;
    final title = hotel.name.isEmpty
        ? context.l10n.hotelUnnamedProperty
        : hotel.name;
    final location = Text(
      region,
      style: styles.bodySmall?.copyWith(
        fontSize: 12,
        height: 1.5,
        color: onMapTap == null ? colors.textSecondary : colors.primary,
      ),
    );
    const radius = UiTokens.radius16;
    return AppCard(
      borderRadius: BorderRadius.circular(radius),
      onTap: onTap,
      borderColor: colors.border,
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HotelCardPhoto(
            cardRadius: radius,
            inset: 11,
            imageUrl: hotel.imageUrl,
            aspectRatio: 2,
            previewImageAsset: previewImageAsset,
            badge: HotelDiscountBadge(
              name: hotel.discountName,
              discount: hotel.discount,
              compact: true,
              onTap: onDiscountTap,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: styles.titleMedium?.copyWith(
                    fontSize: 16,
                    height: 1.5,
                    color: colors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (region.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  InkWell(onTap: onMapTap, child: location),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (stock == 0)
                      const HotelFullBadge()
                    else if (stock != null && stock > 0 && stock <= 3)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: ShapeDecoration(
                          color: colors.warningSubtle,
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          hotelRemainingUnitForHotelSummary(
                                    buildingCode: hotel.buildingCode,
                                  ) ==
                                  HotelRemainingUnit.building
                              ? context.l10n.hotelRemainingBuildingsFew(stock)
                              : context.l10n.hotelDetailRemainingRoomsShort(
                                  stock,
                                ),
                          style: styles.labelSmall?.copyWith(
                            fontSize: 11,
                            height: 16 / 11,
                            color: colors.warningForeground,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: _Price(hotel, presenter),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Price extends StatelessWidget {
  const _Price(this.hotel, this.presenter);
  final HotelSummary hotel;
  final HotelBookingPresenter presenter;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final price = hotel.lowestPrice;
    final style = context.appTextTheme.body.copyWith(color: colors.textPrimary);
    if (price == null) return Text(context.l10n.hotelPriceAsk, style: style);
    final original = hotel.beforeDiscountPrice;
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          if (original != null && original > price) ...[
            TextSpan(
              text: presenter.price(original),
              style: style.copyWith(
                fontFamily: 'Jost',
                fontSize: 13,
                decoration: TextDecoration.lineThrough,
                color: colors.textSecondary,
              ),
            ),
            const WidgetSpan(child: SizedBox(width: 6)),
          ],
          TextSpan(
            text: presenter.price(price),
            style: style.copyWith(
              fontFamily: 'Jost',
              fontSize: 22,
              height: 28 / 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          const WidgetSpan(child: SizedBox(width: 6)),
          TextSpan(
            text: context.l10n.hotelPricePerNight.trim(),
            style: style.copyWith(
              fontSize: 11,
              height: 16 / 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.end,
    );
  }
}
