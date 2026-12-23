import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';

import '../../widgets/personal_contact_phone.dart';
import '../../widgets/personal_profile_step_widgets.dart';

class MemberProfileAddressInfoStepPage extends StatelessWidget {
  const MemberProfileAddressInfoStepPage({
    super.key,
    required this.postalCodeController,
    required this.prefectureController,
    required this.cityAddressController,
    required this.buildingController,
    this.primaryButtonEnabled = true,
    this.titleOverride,
    this.descriptionOverride,
    this.secondaryButtonLabelOverride,
    this.onSecondaryPressed,
    this.primaryButtonLabelOverride,
    this.onAddressSearch,
    this.isAddressSearching = false,
    this.postalFocus,
    this.onNext,
    this.onSkip,
  });

  final TextEditingController postalCodeController;
  final TextEditingController prefectureController;
  final TextEditingController cityAddressController;
  final TextEditingController buildingController;
  final bool primaryButtonEnabled;
  final String? titleOverride;
  final String? descriptionOverride;
  final String? secondaryButtonLabelOverride;
  final VoidCallback? onSecondaryPressed;
  final String? primaryButtonLabelOverride;
  final VoidCallback? onAddressSearch;
  final bool isAddressSearching;
  final FocusNode? postalFocus;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final type = Theme.of(context).textTheme;
    final requiredLabel = l10n.corpFormRequired;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titleOverride == null)
              PersonalProfileHeader(eyebrow: l10n.personalContactEyebrow),
            Text(
              titleOverride ?? l10n.personalContactTitle,
              style: type.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (descriptionOverride != null) ...[
              const SizedBox(height: 6),
              Text(
                descriptionOverride!,
                style: type.bodyMedium?.copyWith(
                  color: context.appColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (titleOverride == null) ...[
              const PersonalContactPhone(),
              const SizedBox(height: 16),
            ],
            AppTextField(
              focusNode: postalFocus,
              label: l10n.memberProfilePostalCodeLabel,
              requiredLabel: requiredLabel,
              controller: postalCodeController,
              hintText: l10n.memberProfilePostalCodeHint,
              keyboardType: TextInputType.number,
              suffixIcon: Padding(
                padding: const EdgeInsets.fromLTRB(4, 6, 10, 6),
                child: ContactFieldAction(
                  label: l10n.memberProfileAddressSearch,
                  loading: isAddressSearching,
                  onPressed: onAddressSearch,
                ),
              ),
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: l10n.memberProfilePrefectureLabel,
              controller: prefectureController,
              requiredLabel: requiredLabel,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: l10n.memberProfileCityAddressLabel,
              controller: cityAddressController,
              hintText: l10n.memberProfileCityAddressHint,
              requiredLabel: requiredLabel,
              maxLines: 2,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: l10n.personalBuildingLabel,
              controller: buildingController,
            ),
            PersonalProfileActions(
              primaryLabel: primaryButtonLabelOverride ?? l10n.commonNext,
              onPrimaryPressed: primaryButtonEnabled ? onNext : null,
              secondaryLabel: secondaryButtonLabelOverride,
              onSecondaryPressed: onSecondaryPressed,
            ),
          ],
        ),
      ),
    );
  }
}
