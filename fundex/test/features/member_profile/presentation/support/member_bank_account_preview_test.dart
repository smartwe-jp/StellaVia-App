import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/support/member_bank_account_preview.dart';
import 'package:fundex/features/wallet/domain/entities/wallet_bank_account_info.dart';

void main() {
  WalletBankAccountInfo account(
    String bank,
    String number, {
    bool overseas = false,
  }) => WalletBankAccountInfo(
    bankName: bank,
    bankType: overseas ? 1 : 0,
    branchName: overseas ? '--' : '東京支店',
    branchNumber: overseas ? null : '001',
    accountNumber: number,
    accountHolder: 'Example',
    accountType: '1',
  );

  test('preview preserves management order and limits the list to two', () {
    final rows = memberBankAccountPreviews([
      account('First', '0014567'),
      account('Second', 'AB12 3456-7890', overseas: true),
      account('Third', '0000000'),
    ]);
    expect(rows.map((r) => r.bank), ['First', 'Second']);
    expect(rows.first.branch, '東京支店 (001)');
    expect(rows.first.number, '0014567');
    expect(rows.last.number, 'AB12 3456-7890');
    expect(rows.first.holder, 'Example');
    expect(rows.last.branch, '—');
    expect(rows.last.overseas, isTrue);
  });

  test('empty and single-account previews do not add placeholder rows', () {
    expect(memberBankAccountPreviews([]), isEmpty);
    expect(
      memberBankAccountPreviews([account('First', '--')]).single.number,
      '—',
    );
  });
}
