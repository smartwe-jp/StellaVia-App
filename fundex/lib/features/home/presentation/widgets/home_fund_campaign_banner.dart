import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/home_design_theme.dart';

class HomeFundCampaignBanner extends StatelessWidget {
  const HomeFundCampaignBanner({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final white = colors.brandWhite;
    final small = context.appTextTheme.bodyStrong.copyWith(
      fontSize: 12,
      height: 1.5,
      color: white,
    );
    return Material(
      color: colors.brandPrimary,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 390,
          height: 184,
          child: Stack(
            children: [
              Positioned(
                right: 14,
                top: 14,
                width: 154,
                height: 156,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Uri.parse(image).isScheme('https')
                      ? Image.network(image, fit: BoxFit.cover)
                      : Image.asset(image, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                left: 20,
                top: 18,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    color: white,
                    shape: const StadiumBorder(),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    child: Text(
                      l.homeFundCampaign,
                      style: small.copyWith(
                        fontSize: 10,
                        height: 1.6,
                        color: colors.brandPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 178,
                top: 50,
                bottom: 12,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.topLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [
                          Text(l.homeFirstInvestment, style: small),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: HomeDesignTheme.campaignCaption,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                              child: Text(
                                l.homeCampaignMaximum,
                                style: small.copyWith(
                                  fontSize: 10,
                                  color: HomeDesignTheme.campaignCaption,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '40,000',
                            style: small.copyWith(
                              fontFamily: 'Jost',
                              fontSize: 40,
                              height: 46 / 40,
                              fontWeight: FontWeight.w500,
                              letterSpacing: -.44,
                            ),
                          ),
                          Text(l.benefitsMilesUnit, style: small),
                        ],
                      ),
                      const SizedBox(height: 6),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: HomeDesignTheme.campaignBonus,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          child: Text(
                            l.homeCampaignRegistrationBonus,
                            style: small,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
