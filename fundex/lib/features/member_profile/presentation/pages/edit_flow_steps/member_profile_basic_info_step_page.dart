import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';
import '../../widgets/member_profile_country_field.dart';
import '../../widgets/personal_basic_info_fields.dart';
import '../../widgets/personal_profile_step_widgets.dart';
import '../../support/member_profile_edit_step_presenter.dart';
import '../../support/member_profile_edit_step.dart';

class MemberProfileBasicInfoStepPage extends StatelessWidget {
  const MemberProfileBasicInfoStepPage({
    super.key,
    required this.familyNameController,
    required this.givenNameController,
    required this.familyNameKanaController,
    required this.givenNameKanaController,
    required this.familyNameRomanController,
    required this.givenNameRomanController,
    required this.birthdayController,
    required this.sexValue,
    required this.sexItems,
    required this.nationalityController,
    required this.taxCountryController,
    required this.showAgeWarning,
    this.primaryButtonEnabled = true,
    this.titleOverride,
    this.descriptionOverride,
    this.secondaryButtonLabelOverride,
    this.onSecondaryPressed,
    this.primaryButtonLabelOverride,
    this.onBirthdayTap,
    required this.onSexChanged,
    this.onNext,
    this.onSkip,
  });

  final TextEditingController familyNameController;
  final TextEditingController givenNameController;
  final TextEditingController familyNameKanaController;
  final TextEditingController givenNameKanaController;
  final TextEditingController familyNameRomanController;
  final TextEditingController givenNameRomanController;
  final TextEditingController birthdayController;
  final int? sexValue;
  final List<DropdownMenuItem<int>> sexItems;
  final TextEditingController nationalityController;
  final TextEditingController taxCountryController;
  final bool showAgeWarning;
  final bool primaryButtonEnabled;
  final String? titleOverride;
  final String? descriptionOverride;
  final String? secondaryButtonLabelOverride;
  final VoidCallback? onSecondaryPressed;
  final String? primaryButtonLabelOverride;
  final VoidCallback? onBirthdayTap;
  final ValueChanged<int?> onSexChanged;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    final requiredLabel = l10n.corpFormRequired;
    final kana = [MemberProfileInputFormatters.katakanaOnly];
    final roman = [MemberProfileInputFormatters.romanNameOnly];
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titleOverride == null)
              PersonalProfileHeader(eyebrow: l10n.personalBasicEyebrow),
            Text(
              titleOverride ??
                  memberProfileEditStepTitle(
                    l10n,
                    MemberProfileEditStep.basicInfo,
                    plain: true,
                  ),
              style: type.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (descriptionOverride != null) ...[
              const SizedBox(height: 6),
              Text(
                descriptionOverride!,
                style: type.bodyMedium?.copyWith(color: colors.textSecondary),
              ),
            ],
            const SizedBox(height: 16),
            PersonalFieldPair(
              first: AppTextField(
                label: l10n.memberProfileFamilyNameLabel,
                requiredLabel: requiredLabel,
                controller: familyNameController,
                hintText: l10n.memberProfileFamilyNameHint,
              ),
              second: AppTextField(
                label: l10n.memberProfileGivenNameLabel,
                requiredLabel: requiredLabel,
                controller: givenNameController,
                hintText: l10n.memberProfileGivenNameHint,
              ),
            ),
            const SizedBox(height: 14),
            PersonalFieldPair(
              first: AppTextField(
                label: l10n.personalFamilyKana,
                controller: familyNameKanaController,
                hintText: l10n.memberProfileFamilyNameKanaHint,
                inputFormatters: kana,
              ),
              second: AppTextField(
                label: l10n.personalGivenKana,
                controller: givenNameKanaController,
                hintText: l10n.memberProfileGivenNameKanaHint,
                inputFormatters: kana,
              ),
            ),
            const SizedBox(height: 14),
            AppFieldLabel(label: l10n.memberProfileFullNameRomanLabel),
            const SizedBox(height: 8),
            PersonalFieldPair(
              first: Semantics(
                label: l10n.memberProfileFamilyNameRomanLabel,
                child: AppTextField(
                  controller: familyNameRomanController,
                  hintText: l10n.memberProfileFamilyNameRomanHint,
                  keyboardType: TextInputType.name,
                  inputFormatters: roman,
                ),
              ),
              second: Semantics(
                label: l10n.memberProfileGivenNameRomanLabel,
                child: AppTextField(
                  controller: givenNameRomanController,
                  hintText: l10n.memberProfileGivenNameRomanHint,
                  keyboardType: TextInputType.name,
                  inputFormatters: roman,
                ),
              ),
            ),
            const SizedBox(height: 14),
            AppFieldLabel(
              label: l10n.memberProfileBirthdayLabel,
              requiredLabel: requiredLabel,
            ),
            const SizedBox(height: 8),
            Semantics(
              label: l10n.memberProfileBirthdayLabel,
              child: TextField(
                controller: birthdayController,
                readOnly: true,
                onTap: onBirthdayTap,
                style: context.appTextTheme.inputText,
                decoration: InputDecoration(
                  hintText: l10n.memberProfileBirthdayHint,
                  suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
                ),
              ),
            ),
            const SizedBox(height: 14),
            PersonalSexOptions(
              value: sexValue,
              items: sexItems,
              onChanged: onSexChanged,
            ),
            const SizedBox(height: 14),
            PersonalFieldPair(
              first: MemberProfileCountryField(
                label: l10n.memberProfileNationalityLabel,
                controller: nationalityController,
              ),
              second: MemberProfileCountryField(
                label: l10n.memberProfileTaxCountryLabel,
                controller: taxCountryController,
              ),
            ),
            if (showAgeWarning) ...[
              const SizedBox(height: 12),
              MemberProfileNoticeCard(
                title: l10n.memberProfileUnderageTitle,
                body: l10n.memberProfileUnderageBody,
                backgroundColor: colors.dangerSoft,
                borderColor: colors.dangerBorder,
                foregroundColor: colors.dangerForeground,
              ),
            ],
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
