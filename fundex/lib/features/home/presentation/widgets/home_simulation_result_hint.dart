import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/home_simulation_theme.dart';

class HomeSimulationResultHint extends StatelessWidget {
  const HomeSimulationResultHint({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      variant: AppCardVariant.filled,
      backgroundColor: context.appColors.surfaceAlt,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.simResultEyebrow,
            textAlign: TextAlign.center,
            style: HomeSimulationTheme.resultEyebrow(context).copyWith(
              color: context.appColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.simReadyToRun,
            textAlign: TextAlign.center,
            style: context.appTextTheme.body.copyWith(
              color: context.appColors.textSecondary,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}
