import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';

class PersonalOverseasBankFields extends StatelessWidget {
  const PersonalOverseasBankFields({
    super.key,
    required this.bankNameController,
    required this.branchNameController,
    required this.branchNumberController,
    required this.accountNumberController,
    required this.accountHolderController,
    required this.accountHolderAddressController,
    required this.accountHolderNationalityController,
    required this.swiftCodeController,
    required this.bankCountryController,
    required this.branchAddressController,
  });

  final TextEditingController bankNameController;
  final TextEditingController branchNameController;
  final TextEditingController branchNumberController;
  final TextEditingController accountNumberController;
  final TextEditingController accountHolderController;
  final TextEditingController accountHolderAddressController;
  final TextEditingController accountHolderNationalityController;
  final TextEditingController swiftCodeController;
  final TextEditingController bankCountryController;
  final TextEditingController branchAddressController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: <Widget>[
        MemberProfileTextField(
          isRequired: true,
          label: l10n.memberProfileBankNameLabel,
          controller: bankNameController,
          hintText: l10n.walletBankSettingsOverseasBankNameHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.memberProfileBranchLabel,
          controller: branchNameController,
          hintText: l10n.walletBankSettingsOverseasBranchNameHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsBranchNumberLabel,
          controller: branchNumberController,
          hintText: l10n.walletBankSettingsOverseasBranchNumberHint,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.memberProfileAccountNumberLabel,
          controller: accountNumberController,
          hintText: l10n.walletBankSettingsOverseasAccountNumberHint,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsOverseasAccountHolderLabel,
          controller: accountHolderController,
          hintText: l10n.walletBankSettingsOverseasAccountHolderHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsOwnerAddressLabel,
          controller: accountHolderAddressController,
          hintText: l10n.walletBankSettingsOwnerAddressHint,
          maxLines: 2,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsOwnerNationalityLabel,
          controller: accountHolderNationalityController,
          hintText: l10n.walletBankSettingsOwnerNationalityHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsSwiftCodeLabel,
          controller: swiftCodeController,
          hintText: l10n.walletBankSettingsSwiftCodeHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsBankCountryLabel,
          controller: bankCountryController,
          hintText: l10n.walletBankSettingsBankCountryHint,
        ),
        const SizedBox(height: 18),
        MemberProfileTextField(
          isRequired: true,
          label: l10n.walletBankSettingsBranchAddressLabel,
          controller: branchAddressController,
          hintText: l10n.walletBankSettingsBranchAddressHint,
          maxLines: 2,
        ),
      ],
    );
  }
}

class PersonalBankTip extends StatelessWidget {
  const PersonalBankTip({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        color: colors.warningSubtle,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.warningBorder),
      ),
      child: Text(
        message,
        style: appText.body.copyWith(
          color: colors.warningForeground,
          height: 1.5,
        ),
      ),
    );
  }
}
