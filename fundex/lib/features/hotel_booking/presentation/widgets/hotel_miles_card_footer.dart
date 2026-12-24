import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import 'hotel_remaining_rooms_label.dart';

class HotelMilesCardFooter extends StatelessWidget {
  const HotelMilesCardFooter({
    super.key,
    required this.count,
    required this.soldOut,
    required this.unit,
    required this.price,
    required this.onSelect,
  });

  final int? count;
  final bool soldOut;
  final HotelRemainingUnit unit;
  final String price;
  final VoidCallback? onSelect;

  @override
  Widget build(BuildContext context) {
    final remaining = count;
    final summary = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (remaining != null && remaining >= 0 && remaining <= 3) ...[
          if (remaining == 0)
            HotelRemainingRoomsLabel(
              count: remaining,
              unit: unit,
              showFullBadge: soldOut,
              textColor: context.appColors.warningForeground,
            )
          else
            DecoratedBox(
              decoration: ShapeDecoration(
                color: AppColorTokens.successStrong.withValues(alpha: 0.09),
                shape: const StadiumBorder(),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    const Icon(
                      Icons.circle,
                      size: 6,
                      color: AppColorTokens.successStrong,
                    ),
                    Flexible(
                      child: HotelRemainingRoomsLabel(
                        count: remaining,
                        unit: unit,
                        textColor: AppColorTokens.brandPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 5),
        ],
        AppNumericText(
          price,
          numberStyle: context.appTextTheme.numericBody.copyWith(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: AppColorTokens.brandViolet,
          ),
          unitStyle: Theme.of(context).textTheme.labelMedium!.copyWith(
            color: AppColorTokens.brandViolet,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
    final button = AppButton(
      label: context.l10n.hotelMilesSelectHotel,
      onPressed: onSelect,
      minHeight: 44,
      style: FilledButton.styleFrom(
        backgroundColor: AppColorTokens.brandPurple,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
        textStyle: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth <
              20 * MediaQuery.textScalerOf(context).scale(14)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [summary, button],
            );
          }
          return Row(
            spacing: 10,
            children: [
              Expanded(child: summary),
              SizedBox(width: constraints.maxWidth * 0.47, child: button),
            ],
          );
        },
      ),
    );
  }
}
