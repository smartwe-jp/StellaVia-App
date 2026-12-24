import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';
import '../../domain/entities/hotel_models.dart';

class HotelNoRooms extends StatelessWidget {
  const HotelNoRooms({super.key, required this.onChange});
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 8),
      child: Column(
        children: [
          Icon(
            Icons.bed_outlined,
            size: 54,
            color: context.appColors.brandPrimaryBright,
          ),
          const SizedBox(height: 14),
          Text(
            l.hotelNoRoomsTitle,
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(
            l.hotelNoRoomsHint,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 18),
          AppButton(
            label: l.hotelChangeCriteria,
            onPressed: onChange,
            fullWidth: false,
            style: FilledButton.styleFrom(
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class HotelQuotaNotice extends StatelessWidget {
  const HotelQuotaNotice({
    super.key,
    required this.criteria,
    required this.tier,
    required this.onChange,
  });
  final HotelSearchCriteria criteria;
  final HostMilesTier tier;
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.appColors;
    final accent = c.brandPrimaryBright;
    final text = Theme.of(context).textTheme;
    final rank = tier.currentTier?.trim().toUpperCase() ?? '';
    final rows = [
      (
        l.hotelQuotaCriteria,
        l.hotelQuotaRequest(
          l.hotelSearchNights(criteria.nights),
          l.hotelSummaryRooms(criteria.roomCount),
          criteria.nights * criteria.roomCount,
        ),
      ),
      (
        rank.isEmpty
            ? l.hotelManagementCapacity
            : '${l.hotelManagementCapacity}（$rank）',
        l.hotelQuotaMaximum(tier.maxRooms!),
      ),
      (l.hotelQuotaBooked, l.hotelSummaryRooms(tier.currentBookingRooms!)),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.primarySubtle,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent, width: 1.4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.error, size: 36, color: accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.hotelQuotaTitle,
                    style: text.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l.hotelQuotaBody,
              style: text.bodyMedium?.copyWith(height: 1.6),
            ),
            const SizedBox(height: 16),
            DecoratedBox(
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final (i, row) in rows.indexed) ...[
                      if (i > 0) Divider(height: 32, color: c.borderSoft),
                      Text(
                        row.$1,
                        style: text.labelMedium?.copyWith(
                          color: c.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        row.$2,
                        style: text.titleMedium?.copyWith(
                          color: i == 0 ? accent : c.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l.hotelQuotaNote,
              style: text.bodySmall?.copyWith(
                color: c.textSecondary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 18),
            AppButton(
              label: l.hotelQuotaManagement,
              onPressed: () => context.push('/profile/miles'),
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
            ),
            const SizedBox(height: 12),
            AppButton(
              label: l.hotelChangeCriteria,
              onPressed: onChange,
              variant: AppButtonVariant.secondary,
              style: OutlinedButton.styleFrom(
                backgroundColor: c.surface,
                foregroundColor: c.primary,
                side: BorderSide(color: c.primary),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
