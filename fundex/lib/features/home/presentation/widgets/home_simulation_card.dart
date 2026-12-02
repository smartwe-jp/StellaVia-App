import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/home_text_styles.dart';
import '../support/home_design_theme.dart';

class HomeSimulationCard extends StatelessWidget {
  const HomeSimulationCard({
    super.key,
    required this.onTap,
    this.featured = false,
    this.eyebrow,
    this.title,
  });
  final bool featured;
  final String? eyebrow, title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    const ink = AppColorTokens.travelOverlayBlackSoft;
    return AppCard(
      variant: featured ? AppCardVariant.filled : AppCardVariant.outlined,
      backgroundColor: featured
          ? HomeDesignTheme.simulationSurface
          : colors.brandWhite,
      borderColor: colors.brandPrimary,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: featured
                  ? colors.brandWhite
                  : AppColorTokens.fundexAccentSuperLight,
              borderRadius: BorderRadius.circular(featured ? 10 : 12),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/images/home-simulation-calculator.svg',
                colorFilter: featured
                    ? null
                    : const ColorFilter.mode(ink, BlendMode.srcIn),
                width: 22,
                height: 22,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  eyebrow ?? context.l10n.homeSimulationEyebrow,
                  style: HomeTextStyles.simulationEyebrow(context).copyWith(
                    color: featured ? AppColorTokens.brandViolet : ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  title ?? context.l10n.homeSimulationTitle,
                  style: HomeTextStyles.entryTitle(context).copyWith(
                    color: featured ? AppColorTokens.brandNavy : ink,
                    fontSize: featured ? 14 : null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (featured)
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.brandWhite,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: SvgPicture.asset(
                  'assets/images/home-simulation-chevron.svg',
                  width: 16,
                  height: 16,
                  colorFilter: const ColorFilter.mode(
                    AppColorTokens.brandViolet,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            )
          else
            SvgPicture.asset(
              'assets/images/hotel-management-chevron.svg',
              colorFilter: const ColorFilter.mode(ink, BlendMode.srcIn),
              width: 8,
              height: 14,
            ),
        ],
      ),
    );
  }
}
