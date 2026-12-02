import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../investment/domain/entities/fund_project.dart';
import '../../../investment/presentation/widgets/fund_card_stat.dart';
import '../../../investment/presentation/widgets/fund_list_info_banner.dart';
import '../support/home_featured_fund_card_mapper.dart';

class HomeFeaturedFundCard extends StatelessWidget {
  const HomeFeaturedFundCard({super.key, required this.project});
  final FundProject project;

  @override
  Widget build(BuildContext context) {
    final data = buildHomeFeaturedFundCardData(context, project);
    final opening = homeFundOpeningLabel(context, project);
    final l = context.l10n;
    final text = context.appTextTheme;
    return AppCard(
      onTap: data.onTap,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 26 / 10,
            child: Stack(
              fit: StackFit.expand,
              children: [
                FundHeroMediaBackground(
                  gradientColors: data.artworkGradientColors,
                  imageUrls: data.imageUrls,
                  showArtworkOverlay: false,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: Wrap(
                    spacing: 6,
                    children: [
                      for (final tag in data.tags)
                        DecoratedBox(
                          decoration: ShapeDecoration(
                            color: tag.backgroundColor,
                            shape: const StadiumBorder(),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 2,
                            ),
                            child: Text(
                              tag.label,
                              style: text.micro.copyWith(
                                color: tag.foregroundColor,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                Text(
                  data.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.sectionTitle,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 8,
                  children: [
                    Flexible(
                      child: Text(l.fundDetailFundTotalLabel, style: text.meta),
                    ),
                    Flexible(
                      child: Text(
                        homeFundFundingTarget(context, project),
                        textAlign: TextAlign.end,
                        style: text.numericBody.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                if (opening != null)
                  FundListInfoBanner(
                    label: opening,
                    isOpeningDate: true,
                    ratio: null,
                  )
                else ...[
                  AppProgressBar(
                    showMinimumDot: true,
                    value: data.progress,
                    semanticLabel: l.fundDetailAchievementRateLabel,
                    semanticValue: data.progressLabel,
                  ),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      Text(
                        '${l.fundDetailAchievementRateLabel} ${data.progressLabel}',
                        style: text.meta,
                      ),
                      if (data.daysRemaining.isNotEmpty)
                        Text(data.daysRemaining, style: text.meta),
                    ],
                  ),
                ],
                const Divider(height: 1),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Expanded(
                      flex: 5,
                      child: FundCardStat(
                        l.fundDetailEstimatedYieldAnnualLabel,
                        data.annualYield,
                        singleLineLabel: true,
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: FundCardStat(
                        l.fundListPeriodLabel,
                        data.periodValue,
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: FundCardStat(
                        l.fundDetailMinimumInvestmentLabel,
                        data.minimumInvestmentValue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
