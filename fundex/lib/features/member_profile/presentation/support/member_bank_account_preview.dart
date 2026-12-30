import '../../../wallet/domain/entities/wallet_bank_account_info.dart';

typedef BankAccountPreview = ({
  String bank,
  String branch,
  String number,
  String holder,
  bool overseas,
});

List<BankAccountPreview> memberBankAccountPreviews(
  List<WalletBankAccountInfo> accounts,
) {
  String display(String raw) {
    final value = raw.trim();
    return value.isEmpty || value == '--' ? '—' : value;
  }

  return accounts
      .take(2)
      .map((account) {
        final branch = account.branchName.trim();
        final code = account.branchNumber?.trim() ?? '';
        return (
          bank: display(account.bankName),
          branch: display(
            [
              if (branch.isNotEmpty && branch != '--') branch,
              if (code.isNotEmpty && code != '--') '($code)',
            ].join(' '),
          ),
          number: display(account.accountNumber),
          holder: display(account.accountHolder),
          overseas: account.bankType == 1,
        );
      })
      .toList(growable: false);
}
