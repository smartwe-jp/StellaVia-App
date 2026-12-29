import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/widgets/registration_applicant_options.dart';
import '../../domain/entities/investor_intent.dart';

// Only when the server allows both options and this flow has no selection.
Future<InvestorIntent?> showMissingInvestorIntentSheet(BuildContext context) =>
    AppBottomSheet.showAdaptive<InvestorIntent>(
      context: context,
      useRootNavigator: true,
      builder: (_) => const _InvestorIntentSheet(),
    );

class _InvestorIntentSheet extends StatefulWidget {
  const _InvestorIntentSheet();

  @override
  State<_InvestorIntentSheet> createState() => _InvestorIntentSheetState();
}

class _InvestorIntentSheetState extends State<_InvestorIntentSheet> {
  InvestorIntent _intent = InvestorIntent.personal;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: RegistrationApplicantOptions(
                intent: _intent,
                includeEmail: false,
                onIntentChanged: (intent) => setState(() => _intent = intent),
              ),
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            label: _intent == InvestorIntent.personal
                ? l.signupPersonalContinue
                : l.signupCorporateContinue,
            minHeight: 54,
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            onPressed: () => Navigator.pop(context, _intent),
          ),
        ],
      ),
    );
  }
}
