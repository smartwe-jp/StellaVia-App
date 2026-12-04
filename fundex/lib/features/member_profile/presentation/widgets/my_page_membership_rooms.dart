import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';
import '../support/mypage_rank_display.dart';
import '../support/mypage_rank_theme.dart';

class MyPageMembershipRooms extends StatelessWidget {
  const MyPageMembershipRooms({
    super.key,
    required this.tier,
    required this.account,
    required this.expiringMiles,
    required this.onExpiryTap,
    required this.onHistoryTap,
  });
  final HostMilesTier? tier;
  final int? expiringMiles;
  final HostMilesAccount? account;
  final VoidCallback onExpiryTap, onHistoryTap;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final colors = context.appColors;
    final label = context.appTextTheme.bodyStrong.copyWith(
      fontSize: 13,
      height: 20 / 13,
      color: colors.textPrimary,
    );
    final unit = label.copyWith(fontSize: 12, height: 1.5);
    final number = context.appTextTheme.numericBody.copyWith(
      color: colors.textPrimary,
      fontWeight: FontWeight.w400,
    );
    final expiring = expiringMiles;
    final warning = MyPageRankTheme.expiryForeground(context);
    return AppCard(
      padding: const EdgeInsets.all(16),
      borderColor: colors.borderSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 8,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.myPageChartMiles,
                      style: label.copyWith(
                        color: colors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.end,
                      children: [
                        Text(
                          MyPageRankDisplay.number(
                            account?.availablePoints,
                            locale,
                          ),
                          style: number.copyWith(fontSize: 20, height: 1),
                        ),
                        Text(
                          l.myPageChartMileUnit,
                          style: unit.copyWith(height: 1),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: onHistoryTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: [
                    Text(
                      l.myPageMilesHistoryLink,
                      style: unit.copyWith(
                        height: 1,
                        color: AppColorTokens.brandViolet,
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/images/mypage-history-link.svg',
                      colorFilter: const ColorFilter.mode(
                        AppColorTokens.brandViolet,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (expiring != null && expiring > 0)
            Material(
              color: MyPageRankTheme.expiryBackground(context),
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onExpiryTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              l.myPageRankExpiring,
                              style: unit.copyWith(color: warning),
                            ),
                            Text(
                              MyPageRankDisplay.number(expiring, locale),
                              style: number.copyWith(
                                fontSize: 15,
                                height: 1.2,
                                fontWeight: FontWeight.w500,
                                color: warning,
                              ),
                            ),
                            Text(
                              l.myPageChartMileUnit,
                              style: unit.copyWith(color: warning),
                            ),
                          ],
                        ),
                      ),
                      SvgPicture.asset(
                        'assets/images/mypage-expiry-link.svg',
                        colorFilter: ColorFilter.mode(warning, BlendMode.srcIn),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          Divider(height: 1, thickness: 1, color: colors.borderSoft),
          Row(
            children: [
              Expanded(child: Text(l.homeRankRoomsLabel, style: label)),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 3,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  children: [
                    Text(
                      MyPageRankDisplay.number(
                        tier?.currentBookingRooms,
                        locale,
                      ),
                      style: number.copyWith(fontSize: 22, height: 28 / 22),
                    ),
                    Text(l.myPageRankRoomUnit, style: unit),
                    Text(
                      '／',
                      style: unit.copyWith(color: colors.textSecondary),
                    ),
                    Text(
                      MyPageRankDisplay.number(tier?.maxRooms, locale),
                      style: number.copyWith(
                        fontSize: 16,
                        height: 22 / 16,
                        color: colors.textSecondary,
                      ),
                    ),
                    Text(
                      l.myPageRankRoomUnit,
                      style: unit.copyWith(color: colors.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
