import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../investment/domain/entities/fund_project.dart';
import '../support/home_featured_fund_card_mapper.dart';

class HomeMemberFundCard extends StatelessWidget {
  const HomeMemberFundCard({super.key, required this.project});

  final FundProject project;

  @override
  Widget build(BuildContext context) {
    final data = buildHomeFeaturedFundCardData(context, project);
    final status = data.tags.first;
    final l = context.l10n;
    final text = context.appTextTheme;
    final colors = context.appColors;

    Widget metric(String label, String value, {bool prominent = false}) {
      return Row(
        spacing: 8,
        children: [
          Expanded(
            flex: 6,
            child: Text(
              label,
              style: text.body.copyWith(
                fontSize: 14,
                height: 20 / 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: text.numericBody.copyWith(
                fontSize: prominent ? 18 : 14,
                height: prominent ? 26 / 18 : 20 / 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      );
    }

    return AppCard(
      onTap: data.onTap,
      variant: AppCardVariant.elevated,
      borderRadius: BorderRadius.circular(20),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: 284 / 157,
              // Let the outer fund carousel own horizontal swipes over the cover.
              child: IgnorePointer(
                child: FundHeroMediaBackground(
                  gradientColors: data.artworkGradientColors,
                  imageUrls: data.imageUrls
                      .where((url) => url.trim().isNotEmpty)
                      .take(1)
                      .toList(growable: false),
                  showArtworkOverlay: false,
                  autoPlay: false,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    decoration: BoxDecoration(
                      color: status.backgroundColor,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    child: Text(
                      status.label,
                      style: text.bodyStrong.copyWith(
                        fontSize: 10,
                        height: 1.4,
                        letterSpacing: .2,
                        color: status.foregroundColor,
                      ),
                    ),
                  ),
                ),
                Text(
                  data.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyStrong.copyWith(
                    fontSize: 15,
                    height: 1.4,
                    letterSpacing: .3,
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: ColoredBox(
                    color: AppColorTokens.brandBaseCream,
                    child: FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: data.progress,
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColorTokens.brandPurple,
                              AppColorTokens.brandViolet,
                            ],
                          ),
                        ),
                        child: SizedBox(height: 4),
                      ),
                    ),
                  ),
                ),
                metric(
                  l.homeFundSubscriptionRate,
                  data.progressLabel ?? l.fundDetailUnknownValue,
                  prominent: true,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: colors.textPrimary.withValues(alpha: .1),
                  ),
                ),
                metric(l.fundDetailEstimatedYieldAnnualLabel, data.annualYield),
                metric(l.fundListPeriodLabel, data.periodValue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
