import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/fund_project.dart';
import '../support/fund_project_status_style.dart';
import 'fund_list_info_banner.dart';

class FundListCard extends StatelessWidget {
  const FundListCard({
    super.key,
    required this.project,
    required this.isFavorite,
    required this.heroGradient,
    required this.statusLabel,
    required this.methodLabel,
    required this.gainTypeLabel,
    required this.fundingTargetText,
    required this.banner,
    required this.annualYieldText,
    required this.periodValueText,
    required this.minimumInvestmentText,
    required this.onFavoriteTap,
    required this.favoriteAddedMessage,
    required this.favoriteRemovedMessage,
  });

  final FundProject project;
  final bool isFavorite;
  final List<Color> heroGradient;
  final String statusLabel, methodLabel, gainTypeLabel, fundingTargetText;
  final ({String label, bool isOpeningDate}) banner;
  final String annualYieldText, periodValueText, minimumInvestmentText;
  final VoidCallback onFavoriteTap;
  final String favoriteAddedMessage, favoriteRemovedMessage;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.appTextTheme;
    final l10n = context.l10n;
    final status = fundProjectStatusColors(context, project.projectStatus);
    final circle = colors.brandWhite.withValues(alpha: .88);
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 2, 2, 8),
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(UiTokens.radius16),
          side: BorderSide(color: colors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push('/funds/${project.id}'),
          child: Column(
            children: [
              SizedBox(
                height: 160,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    FundHeroMediaBackground(
                      gradientColors: heroGradient,
                      imageUrls: project.photos,
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: _Tag(
                        statusLabel,
                        status.background,
                        status.foreground,
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: FundFavoriteButton(
                        selected: isFavorite,
                        onTap: onFavoriteTap,
                        unselectedIcon: Icons.star_border_rounded,
                        unselectedIconColor: AppColorTokens.brandNavy,
                        selectedIconColor: AppColorTokens.brandPurple,
                        backgroundColor: circle,
                        selectedBackgroundColor: circle,
                        selectedToastMessage: favoriteAddedMessage,
                        unselectedToastMessage: favoriteRemovedMessage,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.projectName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.body.copyWith(
                        fontSize: 15,
                        height: 22 / 15,
                        fontWeight: FontWeight.bold,
                        color: colors.textPrimary,
                      ),
                    ),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        _Tag(
                          methodLabel,
                          colors.brandPrimary,
                          colors.brandWhite,
                        ),
                        _Tag(
                          gainTypeLabel,
                          colors.infoSubtle,
                          colors.infoForeground,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            l10n.fundDetailFundTotalLabel,
                            style: text.meta,
                          ),
                        ),
                        Flexible(
                          child: Text(
                            fundingTargetText,
                            textAlign: TextAlign.end,
                            style: text.body.copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    FundListInfoBanner(
                      label: banner.label,
                      isOpeningDate: banner.isOpeningDate,
                      ratio: project.seniorRate,
                    ),
                    Divider(height: 1, thickness: 1, color: colors.border),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        Expanded(
                          child: _Stat(
                            l10n.fundListYieldLabel,
                            annualYieldText,
                          ),
                        ),
                        Expanded(
                          child: _Stat(
                            l10n.fundListPeriodLabel,
                            periodValueText,
                          ),
                        ),
                        Expanded(
                          child: _Stat(
                            l10n.fundDetailMinimumInvestmentLabel,
                            minimumInvestmentText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.label, this.background, this.foreground);
  final String label;
  final Color background, foreground;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: ShapeDecoration(
      color: background,
      shape: const StadiumBorder(),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Text(
        label,
        style: context.appTextTheme.micro.copyWith(
          fontSize: 11,
          height: 16 / 11,
          fontWeight: FontWeight.bold,
          color: foreground,
        ),
      ),
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);
  final String label, value;
  static final _numbers = RegExp(r'[0-9０-９]+(?:[.,，．][0-9０-９]+)*');

  @override
  Widget build(BuildContext context) {
    final text = context.appTextTheme;
    final units = text.body.copyWith(
      fontSize: 11,
      fontWeight: FontWeight.bold,
      color: context.appColors.textPrimary,
    );
    final digits = units.copyWith(fontSize: 18, fontWeight: FontWeight.w500);
    final spans = <TextSpan>[];
    value.splitMapJoin(
      _numbers,
      onMatch: (match) {
        spans.add(TextSpan(text: match[0], style: digits));
        return '';
      },
      onNonMatch: (part) {
        spans.add(TextSpan(text: part));
        return '';
      },
    );
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: text.meta.copyWith(fontSize: 11),
        ),
        const SizedBox(height: 2),
        Text.rich(
          TextSpan(style: units, children: spans),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
