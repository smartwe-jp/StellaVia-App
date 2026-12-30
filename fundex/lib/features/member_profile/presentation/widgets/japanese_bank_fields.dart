import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/japanese_bank_directory.dart';
import '../providers/japanese_bank_directory_provider.dart';
import 'japanese_bank_search_sheet.dart';

class JapaneseBankFields extends ConsumerStatefulWidget {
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
  ConsumerState<JapaneseBankFields> createState() => _JapaneseBankFieldsState();
}

class _JapaneseBankFieldsState extends ConsumerState<JapaneseBankFields> {
  static const _other = 'other';
  String? _query;
  late final _input = TextEditingController(text: widget.bank);

  @override
  void didUpdateWidget(JapaneseBankFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.bank != oldWidget.bank && widget.bank.isNotEmpty) {
      _input.text = widget.bank;
      _query = null;
    }
  }

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _select(String name) {
    FocusScope.of(context).unfocus();
    setState(() {
      _query = null;
      _input.text = name;
    });
    if (widget.bank != name) widget.onChanged(name, '', '');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final state = ref.watch(japaneseBankDirectoryProvider);
    final directory = state.asData?.value;
    final current = directory?.resolve(widget.bank);
    final branch = widget.branch, number = widget.number;
    final selected =
        popularBanks[current?.code] ??
        (popularBanks.containsValue(widget.bank)
            ? widget.bank
            : widget.bank.isNotEmpty || _query != null
            ? _other
            : null);
    final results = directory?.search(_query ?? '') ?? const <BankLocation>[];

    Future<void> searchBranch() async {
      if (directory == null || current == null) return;
      final result = await AppBottomSheet.showAdaptive<BankLocation>(
        context: context,
        builder: (_) => JapaneseBankSearchSheet(
          directory: directory,
          bankCode: current.code,
        ),
      );
      if (!mounted ||
          result == null ||
          directory.resolve(widget.bank)?.code != current.code) {
        return;
      }
      widget.onChanged(widget.bank, result.name, result.code);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MemberProfileSelectField<String>(
          key: const Key('domestic-bank-selector'),
          label: l.memberProfileBankNameLabel,
          isRequired: true,
          value: selected,
          items: [
            for (final name in popularBanks.values)
              DropdownMenuItem(value: name, child: Text(name)),
            DropdownMenuItem(value: _other, child: Text(l.corpFormOther)),
          ],
          onChanged: (value) {
            if (value == null || value == selected) return;
            if (value != _other) {
              _select(value);
              return;
            }
            _input.clear();
            setState(() => _query = '');
            if (widget.bank.isNotEmpty) widget.onChanged('', '', '');
          },
        ),
        if (selected == _other) ...[
          const SizedBox(height: 8),
          TextField(
            key: const Key('domestic-bank-search'),
            controller: _input,
            scrollPadding: const EdgeInsets.fromLTRB(20, 20, 20, 130),
            style: context.appTextTheme.inputText,
            decoration: memberProfileInputDecoration(
              context: context,
              hintText: l.jpBankSearch,
              suffixIcon: const Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() => _query = value.trim());
              if (widget.bank.isNotEmpty) widget.onChanged('', '', '');
            },
          ),
          if (results.isNotEmpty)
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220),
              child: ListView.builder(
                primary: false,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: results.length,
                itemBuilder: (_, index) {
                  final bank = results[index];
                  return ListTile(
                    leading: Text(
                      bank.code,
                      style: context.appTextTheme.bodyMuted,
                    ),
                    title: Text(bank.name),
                    onTap: () => _select(bank.name),
                  );
                },
              ),
            )
          else if (directory != null && _query?.isNotEmpty == true)
            Text(l.jpBankNoMatch, style: context.appTextTheme.bodyMuted),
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
          onTap: current == null ? null : searchBranch,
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
