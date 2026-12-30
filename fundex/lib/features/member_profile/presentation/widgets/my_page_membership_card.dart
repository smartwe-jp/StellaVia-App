import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';
import '../../../host_miles/presentation/support/host_miles_rank_theme.dart';
import '../../../host_miles/presentation/support/rank_card_finish.dart';
import '../../../host_miles/presentation/widgets/host_miles_rank_surface.dart';
import '../support/mypage_rank_display.dart';

class MyPageMembershipCard extends StatelessWidget {
  const MyPageMembershipCard({
    super.key,
    required this.tier,
    required this.onRankTap,
  });
  final HostMilesTier? tier;
  final VoidCallback onRankTap;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final rank = MyPageRankDisplay.name(tier);
    final palette = HostMilesRankTheme.of(rank);
    final regular = palette.lightMetal;
    final ink = palette.cardInk;
    final label = context.appTextTheme.caption.copyWith(
      color: ink.withValues(alpha: .9),
      fontSize: 12,
      height: 1.5,
    );
    final unit = label.copyWith(color: ink, fontWeight: FontWeight.w700);
    final number = context.appTextTheme.numericBody.copyWith(
      color: ink,
      fontWeight: FontWeight.w400,
    );
    final progress = MyPageRankDisplay.progress(tier);
    return HostMilesRankSurface(
      rank: palette,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.homeRankLabel, style: label)),
              InkWell(
                onTap: onRankTap,
                child: Row(
                  spacing: 2,
                  children: [
                    Text(l.myPageRankAbout, style: unit),
                    SvgPicture.asset(
                      regular
                          ? 'assets/images/mypage-regular-rank-link.svg'
                          : 'assets/images/mypage-rank-link.svg',
                      colorFilter: ColorFilter.mode(ink, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            overflowAlignment: OverflowBarAlignment.start,
            spacing: 8,
            children: [
              Text(
                rank,
                style: number.copyWith(
                  fontSize: 28,
                  height: 32 / 28,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.12,
                ),
              ),
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(l.myPageMembershipMonthlyRate, style: label),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    spacing: 2,
                    children: [
                      Text(
                        MyPageRankDisplay.rate(tier?.pointRate, locale),
                        style: number.copyWith(fontSize: 18, height: 24 / 18),
                      ),
                      Text('%', style: unit),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Divider(height: 1, thickness: 1, color: ink.withValues(alpha: .25)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              if (MyPageRankDisplay.isMax(tier))
                Text(l.myPageRankMax, style: unit)
              else
                OverflowBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  overflowAlignment: OverflowBarAlignment.end,
                  spacing: 4,
                  children: [
                    Text(l.myPageRankGap, style: label),
                    Wrap(
                      spacing: 3,
                      crossAxisAlignment: WrapCrossAlignment.end,
                      children: [
                        Text(
                          MyPageRankDisplay.number(tier?.nextTierGap, locale),
                          style: number.copyWith(fontSize: 24, height: 28 / 24),
                        ),
                        Text(l.myPageChartYenUnit, style: unit),
                      ],
                    ),
                  ],
                ),
              if (progress != null)
                AppProgressBar(
                  value: progress,
                  color: ink,
                  trackColor: ink.withValues(alpha: .25),
                  height: 6,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
