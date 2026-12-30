import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:unorm_dart/unorm_dart.dart' as unicode;
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/japanese_bank_directory.dart';

class JapaneseBankSearchSheet extends StatefulWidget {
  const JapaneseBankSearchSheet({
    super.key,
    required this.directory,
    this.bankCode,
  });
  final JapaneseBankDirectory directory;
  final String? bankCode;
  @override
  State<JapaneseBankSearchSheet> createState() =>
      _JapaneseBankSearchSheetState();
}

class _JapaneseBankSearchSheetState extends State<JapaneseBankSearchSheet> {
  final name = TextEditingController();
  final code = TextEditingController();
  String query = '';
  List<BankLocation> results = const [];
  bool get branch => widget.bankCode != null;

  @override
  void dispose() {
    name.dispose();
    code.dispose();
    super.dispose();
  }

  void update(String input) {
    setState(() {
      query = input.trim();
      results = widget.directory.search(query, bankCode: widget.bankCode);
      if (branch && results.isEmpty) {
        final text = unicode.nfkc(query);
        final numeric = RegExp(r'^\d+$').hasMatch(text);
        name.text = numeric ? '' : query;
        code.text = numeric && text.length <= 3 ? text : '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final manual = branch && query.isNotEmpty && results.isEmpty;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          branch ? l.memberProfileBranchLabel : l.memberProfileBankNameLabel,
          style: context.appTextTheme.cardTitle,
        ),
        const SizedBox(height: 12),
        TextField(
          autofocus: true,
          onChanged: update,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: branch ? l.jpBranchSearch : l.jpBankSearch,
          ),
        ),
        const SizedBox(height: 10),
        if (results.isNotEmpty)
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: results.length,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              itemBuilder: (context, i) {
                final item = results[i];
                return ListTile(
                  leading: Text(
                    item.code,
                    style: context.appTextTheme.bodyMuted,
                  ),
                  title: Text(item.name),
                  onTap: () => Navigator.pop(context, item),
                );
              },
            ),
          )
        else if (manual)
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(l.jpBranchManual, style: context.appTextTheme.bodyMuted),
                  const SizedBox(height: 12),
                  TextField(
                    controller: name,
                    decoration: InputDecoration(
                      labelText: l.memberProfileBranchLabel,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: code,
                    decoration: InputDecoration(
                      labelText: l.walletBankSettingsBranchNumberLabel,
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  PrimaryCtaButton(
                    label: l.commonConfirm,
                    fullWidth: true,
                    onPressed: name.text.trim().isEmpty || code.text.length != 3
                        ? null
                        : () => Navigator.pop(
                            context,
                            BankLocation(code.text, name.text.trim()),
                          ),
                  ),
                ],
              ),
            ),
          )
        else if (query.isNotEmpty)
          Text(l.jpBankNoMatch, style: context.appTextTheme.bodyMuted),
      ],
    );
  }
}
