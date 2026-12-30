import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/japanese_bank_directory.dart';
import '../providers/japanese_bank_directory_provider.dart';
import 'japanese_bank_search_sheet.dart';

class JapaneseBankFields extends ConsumerWidget {
  const JapaneseBankFields({
    super.key,
    required this.bank,
    required this.branch,
    required this.number,
    required this.onChanged,
  });

  factory JapaneseBankFields.controllers({
    required TextEditingController bank,
    required TextEditingController branch,
    required TextEditingController number,
  }) => JapaneseBankFields(
    bank: bank.text,
    branch: branch.text,
    number: number.text,
    onChanged: (name, office, code) {
      if (bank.text != name) bank.text = name;
      branch.text = office;
      number.text = code;
    },
  );

  final String bank, branch, number;
  final void Function(String bank, String branch, String code) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final state = ref.watch(japaneseBankDirectoryProvider);
    final directory = state.asData?.value;
    final current = directory?.resolve(bank);
    final other =
        bank.isNotEmpty &&
        !popularBanks.containsKey(current?.code) &&
        !popularBanks.containsValue(bank);
    void select(String name) {
      if (bank != name) onChanged(name, '', '');
    }

    Future<void> search({String? bankCode}) async {
      if (directory == null) return;
      final result = await AppBottomSheet.showAdaptive<BankLocation>(
        context: context,
        builder: (_) =>
            JapaneseBankSearchSheet(directory: directory, bankCode: bankCode),
      );
      if (!context.mounted || result == null) return;
      if (bankCode == null) {
        select(result.name);
      } else {
        onChanged(bank, result.name, result.code);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppFieldLabel(
          label: l.memberProfileBankNameLabel,
          requiredLabel: l.corpFormRequired,
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final entry in popularBanks.entries)
              ChoiceChip(
                label: Text(entry.value),
                showCheckmark: false,
                shape: const StadiumBorder(),
                selected: current?.code == entry.key || bank == entry.value,
                onSelected: (_) => select(entry.value),
              ),
            ChoiceChip(
              label: Text(l.corpFormOther),
              showCheckmark: false,
              shape: const StadiumBorder(),
              selected: other,
              onSelected: directory == null ? null : (_) => search(),
            ),
          ],
        ),
        if (other) ...[
          const SizedBox(height: 8),
          _SearchButton(
            value: current == null ? bank : '${current.code}  $bank',
            onTap: directory == null ? null : () => search(),
          ),
        ],
        if (state.isLoading) const LinearProgressIndicator(),
        if (state.hasError)
          TextButton(
            onPressed: () => ref.invalidate(japaneseBankDirectoryProvider),
            child: Text(l.commonRetry),
          ),
        const SizedBox(height: 18),
        AppFieldLabel(
          label:
              '${l.memberProfileBranchLabel} / ${l.walletBankSettingsBranchNumberLabel}',
          requiredLabel: l.corpFormRequired,
        ),
        const SizedBox(height: 6),
        _SearchButton(
          value: branch.isNotEmpty || number.isNotEmpty
              ? '$number  $branch'
              : null,
          hint: current == null ? l.jpSelectBankFirst : l.jpBranchSearch,
          onTap: current == null ? null : () => search(bankCode: current.code),
        ),
      ],
    );
  }
}

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.value, required this.onTap, this.hint});
  final String? value, hint;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: InputDecorator(
      decoration: InputDecoration(
        enabled: onTap != null,
        suffixIcon: const Icon(Icons.search),
      ),
      child: Text(
        value ?? hint ?? '',
        style: value == null
            ? context.appTextTheme.bodyMuted
            : context.appTextTheme.body,
      ),
    ),
  );
}
