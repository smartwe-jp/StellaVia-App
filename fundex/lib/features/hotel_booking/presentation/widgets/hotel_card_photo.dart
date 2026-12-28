import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class HotelCardPhoto extends StatelessWidget {
  const HotelCardPhoto({
    super.key,
    required this.imageUrl,
    required this.aspectRatio,
    required this.cardRadius,
    required this.inset,
    this.previewImageAsset,
    this.badge,
  });
  final String imageUrl;
  final double aspectRatio;
  final double cardRadius, inset;
  final String? previewImageAsset;
  final Widget? badge;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: EdgeInsets.fromLTRB(inset, inset, inset, 0),
      child: ClipRRect(
        // Keep the photo and card corners concentric.
        borderRadius: BorderRadius.circular(cardRadius - inset),
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              previewImageAsset != null
                  ? Image.asset(previewImageAsset!, fit: BoxFit.cover)
                  : AppRemoteImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      errorWidget: ColoredBox(
                        color: colors.surfaceAlt,
                        child: Icon(
                          Icons.hotel_outlined,
                          color: colors.textTertiary,
                        ),
                      ),
                    ),
              if (badge != null) Positioned(left: 8, top: 8, child: badge!),
            ],
          ),
        ),
      ),
    );
  }
}
