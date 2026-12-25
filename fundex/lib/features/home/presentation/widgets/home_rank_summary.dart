import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';
import '../../../host_miles/presentation/support/host_miles_rank_theme.dart';
import '../../../member_profile/presentation/support/mypage_rank_display.dart';

class HomeRankSummary extends StatelessWidget {
  const HomeRankSummary({
    super.key,
    required this.tier,
    required this.operatingBalance,
    required this.availableMiles,
  });
  final num? operatingBalance;
  final int? availableMiles;
  final HostMilesTier? tier;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final text = context.appTextTheme;
    final rank = MyPageRankDisplay.name(tier);
    final theme = HostMilesRankTheme.of(rank);
    const white = AppColorTokens.brandWhite;
    final caption = text.caption.copyWith(color: white, fontSize: 12);
    Widget metric(
      String title,
      String value,
      String unit, {
      bool main = false,
    }) {
      final content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: caption),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: value,
                style: text.numericTitle.copyWith(
                  color: white,
                  fontSize: main ? 26 : 20,
                  height: 1.2,
                ),
                children: [
                  if (value != '—') TextSpan(text: ' $unit', style: caption),
                ],
              ),
            ),
          ),
        ],
      );
      if (main) return content;
      return Container(
        decoration: BoxDecoration(
          color: white.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: content,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColorTokens.brandPurple,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  l.homeSummaryLabel,
                  style: text.chip.copyWith(
                    fontSize: 11,
                    color: white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              if (rank != '—')
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 12,
                    ),
                    decoration: ShapeDecoration(
                      color: theme.header,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      theme == HostMilesRankTheme.unknown
                          ? rank
                          : theme.name.toUpperCase(),
                      overflow: TextOverflow.ellipsis,
                      style: text.chip.copyWith(
                        color: theme.headerInk,
                        letterSpacing: .7,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          metric(
            l.homeRankInvestmentLabel,
            MyPageRankDisplay.number(operatingBalance, locale),
            l.myPageChartYenUnit,
            main: true,
          ),
          const SizedBox(height: 14),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: metric(
                    l.homeSummaryRate,
                    MyPageRankDisplay.rate(tier?.pointRate, locale),
                    '%',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: metric(
                    l.homeSummaryMiles,
                    MyPageRankDisplay.number(availableMiles, locale),
                    l.myPageChartMileUnit,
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
