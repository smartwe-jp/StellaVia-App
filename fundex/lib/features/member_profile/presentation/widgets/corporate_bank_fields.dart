import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/corporate_form_draft.dart';
import '../../domain/entities/japanese_bank_directory.dart';
import '../support/corporate_draft_autosave.dart';
import '../support/corporate_form_fields.dart';
import 'japanese_bank_fields.dart';

class CorporateBankFields extends StatelessWidget {
  const CorporateBankFields({
    super.key,
    required this.draft,
    required this.validate,
  });
  final CorporateFormDraft draft;
  final String? Function(CorporateField) validate;
  static const fields = {
    CorporateField.bankName,
    CorporateField.manualBankName,
    CorporateField.branchName,
    CorporateField.branchCode,
  };

  @override
  Widget build(BuildContext context) {
    const section = CorporateSection.bank;
    String read(CorporateField field) => draft.value(section, field);
    return FormField<String>(
      validator: (_) {
        for (final field in draft.fields(section).where(fields.contains)) {
          final error =
              corporateFieldError(context.l10n, section, field, read(field)) ??
              validate(field);
          if (error != null) return error;
        }
        return null;
      },
      builder: (state) {
        final selected = read(CorporateField.bankName);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JapaneseBankFields(
              bank: selected == 'other'
                  ? read(CorporateField.manualBankName)
                  : selected,
              branch: read(CorporateField.branchName),
              number: read(CorporateField.branchCode),
              onChanged: (name, branch, number) {
                final other = !popularBanks.containsValue(name);
                draft.set(
                  section,
                  CorporateField.bankName,
                  other ? 'other' : name,
                );
                draft.set(
                  section,
                  CorporateField.manualBankName,
                  other ? name : '',
                );
                draft.set(section, CorporateField.branchName, branch);
                draft.set(section, CorporateField.branchCode, number);
                state.didChange(name);
                if (state.hasError) state.validate();
                autosaveCorporateDraft(context, draft);
              },
            ),
            if (state.hasError)
              Text(
                state.errorText!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
          ],
        );
      },
    );
  }
}
