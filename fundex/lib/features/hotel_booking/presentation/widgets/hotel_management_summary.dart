import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_management_styles.dart';
import '../../domain/entities/hotel_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HotelManagementCapacity extends StatelessWidget {
  const HotelManagementCapacity({
    super.key,
    required this.current,
    required this.maximum,
    required this.loading,
    required this.hasError,
    required this.onRetry,
  });
  final int? current, maximum;
  final bool loading, hasError;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l = context.l10n;
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.hotelManagementNextStay,
                style: HotelManagementStyles.nextTitle(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${l.hotelManagementConcurrent}  ',
                      style: context.appTextTheme.meta.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    TextSpan(
                      text: l.hotelManagementRoomQuota(
                        current?.toString() ?? '—',
                        maximum?.toString() ?? '—',
                      ),
                      style: context.appTextTheme.numericBody.copyWith(
                        fontSize: 14,
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.end,
              ),
            ),
            if (loading && current == null && maximum == null)
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: SizedBox.square(
                  dimension: 12,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
          ],
        ),
        if (hasError)
          TextButton(
            onPressed: onRetry,
            child: Text('${l.hotelManagementLoadFailed} · ${l.commonRetry}'),
          ),
      ],
    );
  }
}

class HotelManagementStay extends StatelessWidget {
  const HotelManagementStay({
    super.key,
    required this.stay,
    required this.onRetry,
    required this.onSearch,
    required this.onOrder,
  });
  final AsyncValue<HotelOrderSummary?> stay;
  final VoidCallback onRetry, onSearch;
  final ValueChanged<String> onOrder;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final order = stay.valueOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (order != null) ...[
          AppCard(
            onTap: () => onOrder(order.id),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.hotelName.isEmpty
                            ? order.buildingName
                            : order.hotelName,
                        style: HotelManagementStyles.nextTitle(context),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${order.checkIn} – ${order.checkOut}',
                        style: HotelManagementStyles.caption(context),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: colors.textSecondary),
              ],
            ),
          ),
          const SizedBox(height: 12),
          HotelManagementNextTrip(onTap: onSearch),
        ] else if (!stay.hasError && stay.hasValue)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                colors.textPrimary.withValues(alpha: .045),
                colors.surface,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  l.hotelManagementNoStays,
                  style: context.appTextTheme.bodyMuted.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: onSearch,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    backgroundColor: colors.brandPrimaryDark,
                    foregroundColor: colors.brandWhite,
                  ),
                  child: Text(l.homeFindHotels),
                ),
              ],
            ),
          )
        else if (stay.isLoading && !stay.hasError)
          const Center(child: CircularProgressIndicator.adaptive()),
        if (stay.hasError)
          TextButton(
            onPressed: onRetry,
            child: Text('${l.hotelLoadFailed} · ${l.commonRetry}'),
          ),
      ],
    );
  }
}

class HotelManagementNextTrip extends StatelessWidget {
  const HotelManagementNextTrip({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(18),
    onTap: onTap,
    child: Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.appColors.primarySoft,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/images/hotel-management-next-trip.svg',
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(
              context.appColors.textPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.hotelManagementNextTrip,
                style: HotelManagementStyles.nextTitle(context),
              ),
              Text(
                context.l10n.hotelManagementNextTripHint,
                style: HotelManagementStyles.caption(context),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        SvgPicture.asset(
          'assets/images/hotel-management-chevron.svg',
          width: 8,
          height: 14,
          colorFilter: ColorFilter.mode(
            context.appColors.textSecondary,
            BlendMode.srcIn,
          ),
        ),
      ],
    ),
  );
}
