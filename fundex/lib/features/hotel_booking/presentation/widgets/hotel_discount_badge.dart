import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class HotelDiscountBadge extends StatelessWidget {
  const HotelDiscountBadge({
    super.key,
    required this.name,
    required this.discount,
    this.onTap,
    this.compact = false,
  });

  final bool compact;
  final String name;
  final num? discount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).appColors;
    final label = name.trim();
    final value = _formatDiscount(context, discount);
    if ((!compact && label.isEmpty) || value.isEmpty) {
      return const SizedBox.shrink();
    }

    final badge = compact
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: colors.brandAlert,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: context.appTextTheme.chip.copyWith(
                fontFamily: 'Jost',
                color: colors.brandWhite,
                fontSize: 14,
                height: 18 / 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        : ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 240),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(UiTokens.radius8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.brandWhite,
                  border: Border.all(color: colors.brandAlert),
                  borderRadius: BorderRadius.circular(UiTokens.radius8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: colors.brandAlert,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(color: colors.brandAlert),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Text(
                          value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: colors.brandWhite,
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
    if (onTap == null) {
      return badge;
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: badge,
    );
  }

  String _formatDiscount(BuildContext context, num? raw) {
    if (raw == null || raw <= 0) {
      return '';
    }
    final text = raw % 1 == 0 ? raw.toInt().toString() : raw.toString();
    return context.l10n.hotelDiscountBadgeValue(text);
  }
}
