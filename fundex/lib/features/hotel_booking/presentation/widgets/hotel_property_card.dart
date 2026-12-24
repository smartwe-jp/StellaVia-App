import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_home_text_styles.dart';
import 'hotel_card_photo.dart';

class HotelPropertyCard extends StatelessWidget {
  const HotelPropertyCard({
    super.key,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.details,
    this.onTap,
    this.onMapTap,
    this.bookingList = false,
    this.previewImageAsset,
  });

  final String name, location, imageUrl;
  final List<Widget> details;
  final VoidCallback? onTap, onMapTap;
  final String? previewImageAsset;
  final bool bookingList;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final nameStyle = HotelHomeTextStyles.hotelName(context);
    return AppCard(
      variant: bookingList ? AppCardVariant.filled : AppCardVariant.outlined,
      backgroundColor: colors.surface,
      borderColor: colors.borderSoft,
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HotelCardPhoto(
            imageUrl: imageUrl,
            previewImageAsset: previewImageAsset,
            aspectRatio: bookingList ? 2 : 334 / 164,
          ),
          const SizedBox(height: 8),
          if (bookingList && location.isNotEmpty)
            GestureDetector(
              // An address without a map target must not open hotel details.
              excludeFromSemantics: onMapTap == null,
              onTap: onMapTap ?? () {},
              child: Text(
                location,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.titleSmall?.copyWith(
                  color: AppColorTokens.brandViolet,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          else if (location.isNotEmpty)
            InkWell(
              onTap: onMapTap,
              child: Text(
                location,
                style: text.labelMedium?.copyWith(color: colors.brandSecondary),
              ),
            ),
          const SizedBox(height: 6),
          Text(
            name.isEmpty ? context.l10n.hotelUnnamedProperty : name,
            style: bookingList
                ? nameStyle.copyWith(fontSize: 18, fontWeight: FontWeight.w800)
                : nameStyle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          ...details,
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
