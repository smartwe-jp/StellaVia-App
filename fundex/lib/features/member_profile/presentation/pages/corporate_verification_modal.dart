import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/repositories/verification_entry_repository.dart';
import '../support/corporate_flow_navigation.dart';
import '../widgets/verification_entry_content.dart';

Future<void> openCorporateVerification(
  BuildContext context,
  VerificationEntry seed,
) => Navigator.of(context, rootNavigator: true).push<void>(
  corporateVerificationModalRoute(
    (context) => Scaffold(
      backgroundColor: context.appColors.surface,
      appBar: AppNavigationBar.standardBack(
        context,
        title: context.l10n.corporateVerificationTitle,
        onBack: () => leaveCorporateFlow(context),
      ),
      body: SafeArea(top: false, child: CorporateEntryContent(seed: seed)),
    ),
  ),
);
