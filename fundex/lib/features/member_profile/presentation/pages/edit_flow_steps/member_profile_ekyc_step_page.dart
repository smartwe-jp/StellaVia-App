import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';
import '../../widgets/personal_document_selection.dart';
import '../../widgets/personal_profile_step_widgets.dart';

class MemberProfileEkycStepPage extends StatelessWidget {
  const MemberProfileEkycStepPage({
    super.key,
    required this.documentType,
    required this.documentTypeItems,
    this.titleOverride,
    this.onDocumentTypeChanged,
    this.onStart,
  });

  final String? documentType;
  final List<DropdownMenuItem<String>> documentTypeItems;
  final String? titleOverride;
  final ValueChanged<String?>? onDocumentTypeChanged;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titleOverride == null)
              PersonalProfileHeader(
                eyebrow: l10n.personalIdentityEyebrow,
                currentStage: 2,
              ),
            Text(
              titleOverride ?? l10n.personalDocumentSelect,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 18),
            PersonalDocumentSelection(
              value: documentType,
              items: documentTypeItems,
              onChanged: onDocumentTypeChanged,
            ),
            PersonalProfileActions(
              primaryLabel: l10n.personalDocumentStart,
              onPrimaryPressed: onStart,
            ),
          ],
        ),
      ),
    );
  }
}
