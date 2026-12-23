import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/mypage_miles_history.dart';

class PersonalRegistrationReward extends StatelessWidget {
  const PersonalRegistrationReward({super.key, required this.miles});
  final num miles;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = Theme.of(context).textTheme;
    final amount = MilesHistoryKind.firstIdentifyEarn.amount(
      miles,
      Localizations.localeOf(context).toString(),
      '',
    );
    const white = AppColorTokens.brandWhite;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColorTokens.brandPurple, AppColorTokens.brandViolet],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
        child: Column(
          children: [
            Text(
              l.personalApprovedReward,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: white),
            ),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    amount,
                    style: text.displaySmall?.copyWith(
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    l.homeHostMiles,
                    style: text.titleSmall?.copyWith(
                      color: white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l.personalApprovedCredited,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: white),
            ),
            const SizedBox(height: 10),
            Text(
              l.personalApprovedNote,
              textAlign: TextAlign.center,
              style: text.labelSmall?.copyWith(
                color: white.withValues(alpha: .85),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
