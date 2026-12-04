import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/home_miles_providers.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/presentation/support/host_miles_rank_theme.dart';
import '../support/home_rank_content.dart';
import '../support/home_text_styles.dart';

class HomeRankDetailCard extends ConsumerWidget {
  const HomeRankDetailCard({
    super.key,
    required this.rank,
    this.rankTextScaler,
  });
  final TextScaler? rankTextScaler;
  final HomeRankContent rank;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final palette = HostMilesRankTheme.of(rank.name);
    final months = rank.validityMonths;
    final validity = months == null ? '—' : l.homeRankMonths(months);
    return AppCard(
      backgroundColor: palette.surface,
      variant: AppCardVariant.filled,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: palette.headerDecoration,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  palette.number == null
                      ? l.homeRankEyebrow
                      : '${l.homeRankEyebrow} ${palette.number}',
                  style: HomeTextStyles.rankEyebrow(
                    context,
                  ).copyWith(color: palette.headerInk.withValues(alpha: .75)),
                ),
                const SizedBox(height: 4),
                Text(
                  rank.name,
                  textScaler: rankTextScaler,
                  style: HomeTextStyles.rankName(
                    context,
                  ).copyWith(color: palette.headerInk),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                _Metric(
                  label: l.homeRankInvestmentLabel,
                  value: rank.investmentRange,
                ),
                _GroupHeading(marker: palette.marker, label: l.homeHostMiles),
                _Metric(
                  label: l.homeRankRateLabel,
                  value: rank.rate,
                  prominent: true,
                  valueTextScaler: rankTextScaler,
                ),
                _Metric(
                  label: l.homeRankValidityLabel,
                  value: ref.watch(showPermanentMilesNoticeProvider)
                      ? '$validity\n${l.hostMilesNoExpiry}'
                      : validity,
                ),
                _GroupHeading(
                  marker: palette.marker,
                  label: l.homeRankBookingLabel,
                ),
                _Metric(
                  label: l.homeRankAdvanceLabel,
                  value: rank.advanceMonths == null
                      ? '—'
                      : l.homeRankAdvanceMonths(rank.advanceMonths!),
                ),
                _Metric(
                  label: l.homeRankRoomsLabel,
                  value: rank.rooms == null
                      ? '—'
                      : l.homeRankRooms(rank.rooms!),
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
  const _Metric({
    required this.label,
    required this.value,
    this.prominent = false,
    this.valueTextScaler,
  });
  final String label, value;
  final bool prominent;
  final TextScaler? valueTextScaler;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: HomeTextStyles.rankMetricLabel(
          context,
        ).copyWith(color: HostMilesRankTheme.muted),
      ),
      const SizedBox(height: 4),
      Text(
        value,
        textScaler: valueTextScaler,
        style: prominent
            ? HomeTextStyles.rankRate(
                context,
              ).copyWith(color: HostMilesRankTheme.ink)
            : HomeTextStyles.rankMetricValue(
                context,
              ).copyWith(color: HostMilesRankTheme.ink),
      ),
    ],
  );
}

class _GroupHeading extends StatelessWidget {
  const _GroupHeading({required this.label, required this.marker});
  final Color marker;
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: marker,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                label,
                style: HomeTextStyles.groupTitle(
                  context,
                ).copyWith(color: HostMilesRankTheme.muted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Divider(height: 1, color: marker.withValues(alpha: .30)),
      ],
    ),
  );
}
