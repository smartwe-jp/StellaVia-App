import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';
import '../../widgets/personal_bank_fields.dart';
import '../../widgets/personal_profile_step_widgets.dart';

class MemberProfileBankAccountStepPage extends StatelessWidget {
  const MemberProfileBankAccountStepPage({
    super.key,
    required this.bankRegionLabel,
    required this.bankRegionType,
    required this.bankRegionItems,
    required this.bankNameController,
    required this.branchNameController,
    required this.branchNumberController,
    required this.accountType,
    required this.accountTypeItems,
    required this.accountNumberController,
    required this.accountHolderController,
    required this.accountHolderAddressController,
    required this.accountHolderNationalityController,
    required this.swiftCodeController,
    required this.bankCountryController,
    required this.branchAddressController,
    required this.domesticTip,
    required this.overseasTip,
    this.primaryButtonEnabled = true,
    this.showSkip = false,
    this.titleOverride,
    this.descriptionOverride,
    this.secondaryButtonLabelOverride,
    this.onSecondaryPressed,
    this.primaryButtonLabelOverride,
    this.onBankRegionChanged,
    this.onAccountTypeChanged,
    this.onNext,
    this.onSkip,
  });

  final String bankRegionLabel;
  final String? bankRegionType;
  final List<DropdownMenuItem<String>> bankRegionItems;
  final TextEditingController bankNameController;
  final TextEditingController branchNameController;
  final TextEditingController branchNumberController;
  final String? accountType;
  final List<DropdownMenuItem<String>> accountTypeItems;
  final TextEditingController accountNumberController;
  final TextEditingController accountHolderController;
  final TextEditingController accountHolderAddressController;
  final TextEditingController accountHolderNationalityController;
  final TextEditingController swiftCodeController;
  final TextEditingController bankCountryController;
  final TextEditingController branchAddressController;
  final String domesticTip;
  final String overseasTip;
  final bool primaryButtonEnabled;
  final bool showSkip;
  final String? titleOverride;
  final String? descriptionOverride;
  final String? secondaryButtonLabelOverride;
  final VoidCallback? onSecondaryPressed;
  final String? primaryButtonLabelOverride;
  final ValueChanged<String?>? onBankRegionChanged;
  final ValueChanged<String?>? onAccountTypeChanged;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isOverseas = bankRegionType == 'overseas';

    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (titleOverride == null)
              PersonalProfileHeader(
                eyebrow: l10n.personalBankEyebrow,
                currentStage: 3,
              ),
            Text(
              titleOverride ?? l10n.personalBankTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              descriptionOverride ?? l10n.personalBankBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.65,
                color: context.appColors.textSecondary,
              ),
            ),
            const SizedBox(height: 18),
            MemberProfileSelectField<String>(
              label: bankRegionLabel,
              value: bankRegionType,
              items: bankRegionItems,
              onChanged: onBankRegionChanged,
              isRequired: true,
            ),
            const SizedBox(height: 18),
            if (isOverseas)
              PersonalOverseasBankFields(
                bankNameController: bankNameController,
                branchNameController: branchNameController,
                branchNumberController: branchNumberController,
                accountNumberController: accountNumberController,
                accountHolderController: accountHolderController,
                accountHolderAddressController: accountHolderAddressController,
                accountHolderNationalityController:
                    accountHolderNationalityController,
                swiftCodeController: swiftCodeController,
                bankCountryController: bankCountryController,
                branchAddressController: branchAddressController,
              )
            else ...[
              MemberProfileTextField(
                label: l10n.memberProfileBankNameLabel,
                controller: bankNameController,
                hintText: l10n.memberProfileBankNameHint,
                isRequired: true,
              ),
              const SizedBox(height: 18),
              MemberProfileTextField(
                label: l10n.memberProfileBranchLabel,
                controller: branchNameController,
                hintText: l10n.memberProfileBranchHint,
                isRequired: true,
              ),
              const SizedBox(height: 18),
              MemberProfileTextField(
                label: l10n.walletBankSettingsBranchNumberLabel,
                controller: branchNumberController,
                hintText: l10n.walletBankSettingsBranchNumberHint,
                keyboardType: TextInputType.number,
                isRequired: true,
              ),
              const SizedBox(height: 18),
              AppFieldLabel(label: l10n.memberProfileAccountTypeLabel),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  for (final item in accountTypeItems)
                    ChoiceChip(
                      label: item.child,
                      selected: item.value == accountType,
                      showCheckmark: false,
                      selectedColor: context.appColors.primarySubtle,
                      shape: const StadiumBorder(),
                      side: BorderSide(
                        color: item.value == accountType
                            ? context.appColors.primary
                            : context.appColors.border,
                      ),
                      onSelected: onAccountTypeChanged == null
                          ? null
                          : (_) => onAccountTypeChanged!(item.value),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              MemberProfileTextField(
                label: l10n.memberProfileAccountNumberLabel,
                controller: accountNumberController,
                hintText: l10n.memberProfileAccountNumberHint,
                keyboardType: TextInputType.number,
                isRequired: true,
              ),
              const SizedBox(height: 18),
              MemberProfileTextField(
                label: l10n.memberProfileAccountHolderLabel,
                controller: accountHolderController,
                hintText: l10n.memberProfileAccountHolderHint,
                inputFormatters: [MemberProfileInputFormatters.katakanaOnly],
                isRequired: true,
              ),
            ],
            const SizedBox(height: 18),
            PersonalBankTip(message: isOverseas ? overseasTip : domesticTip),
            PersonalProfileActions(
              primaryLabel:
                  primaryButtonLabelOverride ?? l10n.personalReviewNext,
              onPrimaryPressed: primaryButtonEnabled ? onNext : null,
              secondaryLabel: secondaryButtonLabelOverride,
              onSecondaryPressed: onSecondaryPressed,
            ),
            if (showSkip)
              TextButton(
                onPressed: onSkip,
                child: Text(l10n.commonSkipChevron),
              ),
          ],
        ),
      ),
    );
  }
}
