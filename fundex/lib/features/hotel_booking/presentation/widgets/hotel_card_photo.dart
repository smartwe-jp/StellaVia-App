import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class HotelCardPhoto extends StatelessWidget {
  const HotelCardPhoto({
    super.key,
    required this.imageUrl,
    required this.aspectRatio,
    this.radius = 12,
    this.previewImageAsset,
    this.badge,
  });
  final String imageUrl;
  final double aspectRatio, radius;
  final String? previewImageAsset;
  final Widget? badge;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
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
    );
  }
}
