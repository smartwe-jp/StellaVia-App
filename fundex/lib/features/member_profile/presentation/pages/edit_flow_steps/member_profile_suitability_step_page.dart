import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';
import '../../support/member_profile_option_item.dart';
import '../../support/member_profile_edit_step.dart';
import '../../support/member_profile_edit_step_presenter.dart';
import '../../widgets/personal_basic_info_fields.dart';
import '../../widgets/personal_profile_step_widgets.dart';
import '../../widgets/personal_suitability_fields.dart';
import '../../support/member_industry_label.dart';
import '../../../domain/entities/member_profile_details.dart';

class MemberProfileSuitabilityStepPage extends StatelessWidget {
  const MemberProfileSuitabilityStepPage({
    super.key,
    required this.employerController,
    required this.industry,
    required this.onIndustryChanged,
    required this.occupation,
    required this.annualIncome,
    required this.financialAssets,
    required this.investmentPurpose,
    required this.fundSource,
    required this.riskTolerance,
    required this.occupationItems,
    required this.annualIncomeItems,
    required this.financialAssetItems,
    required this.investmentPurposeItems,
    required this.fundSourceItems,
    required this.riskToleranceItems,
    required this.investmentExperienceOptions,
    required this.selectedExperiences,
    required this.showFundSourceWarning,
    required this.fundSourceWarningBody,
    this.primaryButtonEnabled = true,
    this.titleOverride,
    this.descriptionOverride,
    this.secondaryButtonLabelOverride,
    this.onSecondaryPressed,
    this.primaryButtonLabelOverride,
    this.onOccupationChanged,
    this.onAnnualIncomeChanged,
    this.onFinancialAssetsChanged,
    this.onInvestmentPurposeChanged,
    this.onFundSourceChanged,
    this.onRiskToleranceChanged,
    this.onToggleExperience,
    this.onNext,
  });

  final TextEditingController employerController;
  final String? industry;
  final ValueChanged<String?> onIndustryChanged;
  final String? occupation;
  final String? annualIncome;
  final String? financialAssets;
  final String? investmentPurpose;
  final String? fundSource;
  final String? riskTolerance;
  final List<DropdownMenuItem<String>> occupationItems;
  final List<DropdownMenuItem<String>> annualIncomeItems;
  final List<DropdownMenuItem<String>> financialAssetItems;
  final List<DropdownMenuItem<String>> investmentPurposeItems;
  final List<DropdownMenuItem<String>> fundSourceItems;
  final List<DropdownMenuItem<String>> riskToleranceItems;
  final List<MemberProfileOptionItem> investmentExperienceOptions;
  final Set<String> selectedExperiences;
  final bool showFundSourceWarning;
  final String fundSourceWarningBody;
  final bool primaryButtonEnabled;
  final String? titleOverride;
  final String? descriptionOverride;
  final String? secondaryButtonLabelOverride;
  final VoidCallback? onSecondaryPressed;
  final String? primaryButtonLabelOverride;
  final ValueChanged<String?>? onOccupationChanged;
  final ValueChanged<String?>? onAnnualIncomeChanged;
  final ValueChanged<String?>? onFinancialAssetsChanged;
  final ValueChanged<String?>? onInvestmentPurposeChanged;
  final ValueChanged<String?>? onFundSourceChanged;
  final ValueChanged<String?>? onRiskToleranceChanged;
  final ValueChanged<String>? onToggleExperience;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.appColors;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titleOverride == null)
              PersonalProfileHeader(
                eyebrow: l10n.personalSuitabilityEyebrow,
                currentStage: 1,
              ),
            Text(
              titleOverride ??
                  memberProfileEditStepTitle(
                    l10n,
                    MemberProfileEditStep.suitability,
                    plain: true,
                  ),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              descriptionOverride ?? l10n.memberProfileStep3Description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 16),
            SuitabilityDropdown(
              label: l10n.memberProfileOccupationLabel,
              value: occupation,
              items: occupationItems,
              onChanged: onOccupationChanged,
            ),
            const SizedBox(height: 14),
            SuitabilityDropdown(
              label: l10n.memberIndustryLabel,
              value: industry,
              items: [
                for (final code in memberIndustryCodes)
                  DropdownMenuItem(
                    value: code,
                    child: Text(memberIndustryLabel(l10n, code)),
                  ),
              ],
              onChanged: onIndustryChanged,
            ),
            const SizedBox(height: 14),
            AppTextField(
              label: l10n.memberEmployerLabel,
              controller: employerController,
            ),
            const SizedBox(height: 14),
            PersonalFieldPair(
              first: SuitabilityDropdown(
                label: l10n.memberProfileAnnualIncomeLabel,
                value: annualIncome,
                items: annualIncomeItems,
                onChanged: onAnnualIncomeChanged,
              ),
              second: SuitabilityDropdown(
                label: l10n.memberProfileFinancialAssetsLabel,
                value: financialAssets,
                items: financialAssetItems,
                onChanged: onFinancialAssetsChanged,
              ),
            ),
            const SizedBox(height: 14),
            InvestmentExperienceField(
              options: investmentExperienceOptions,
              selected: selectedExperiences,
              onToggle: onToggleExperience,
            ),
            const SizedBox(height: 16),
            SuitabilityChoices(
              label: l10n.memberProfileInvestmentPurposeLabel,
              value: investmentPurpose,
              items: investmentPurposeItems,
              onChanged: onInvestmentPurposeChanged,
            ),
            const SizedBox(height: 14),
            SuitabilityChoices(
              label: l10n.memberProfileFundSourceLabel,
              value: fundSource,
              items: fundSourceItems,
              onChanged: onFundSourceChanged,
            ),
            if (showFundSourceWarning) ...[
              const SizedBox(height: 12),
              MemberProfileNoticeCard(
                title: l10n.memberProfileFundSourceWarningTitle,
                body: fundSourceWarningBody,
                backgroundColor: colors.dangerSoft,
                borderColor: colors.dangerBorder,
                foregroundColor: colors.dangerForeground,
              ),
            ],
            const SizedBox(height: 14),
            SuitabilityChoices(
              label: l10n.memberProfileRiskToleranceLabel,
              value: riskTolerance,
              items: riskToleranceItems,
              onChanged: onRiskToleranceChanged,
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
