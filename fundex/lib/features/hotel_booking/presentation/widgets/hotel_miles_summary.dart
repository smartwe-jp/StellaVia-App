import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_home_text_styles.dart';
import '../../../host_miles/presentation/support/host_miles_rank_theme.dart';

class HotelMilesSummary extends StatelessWidget {
  const HotelMilesSummary({
    super.key,
    required this.rank,
    required this.balance,
    required this.rooms,
  });
  final String rank, balance, rooms;
  @override
  Widget build(BuildContext context) {
    final palette = HostMilesRankTheme.of(rank);
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      padding: EdgeInsets.zero,
      variant: AppCardVariant.outlined,
      borderColor: context.appColors.borderSoft,
      backgroundColor: palette.surface,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.homeRankLabel,
                    style: textTheme.labelMedium?.copyWith(
                      color: HostMilesRankTheme.muted,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    rank,
                    textAlign: TextAlign.end,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: HostMilesRankTheme.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            indent: 16,
            endIndent: 16,
            color: palette.marker.withValues(alpha: .2),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _Metric(
                    label: context.l10n.myPageChartMilesBalance,
                    value: balance,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _Metric(
                    label: context.l10n.hotelMilesRooms,
                    value: rooms,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: HostMilesRankTheme.muted),
      ),
      const SizedBox(height: 2),
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(
          value,
          style: HotelHomeTextStyles.milesValue(
            context,
          ).copyWith(color: HostMilesRankTheme.ink),
        ),
      ),
    ],
  );
}
