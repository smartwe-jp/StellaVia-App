import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/wallet/domain/entities/wallet_bank_account_info.dart';
import 'package:fundex/features/wallet/presentation/pages/wallet_bank_settings_page.dart';
import 'package:fundex/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  for (final count in [0, 10]) {
    testWidgets('add action stays below the list with $count accounts', (
      tester,
    ) async {
      tester.view.padding = const FakeViewPadding(bottom: 90);
      addTearDown(tester.view.resetPadding);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            walletBankAccountListProvider.overrideWith(
              (ref) async => [
                for (var i = 0; i < count; i++)
                  WalletBankAccountInfo(
                    id: '$i',
                    bankName: 'Bank $i',
                    branchName: 'Branch',
                    accountType: '普通',
                    accountNumber: '1234567',
                    accountHolder: 'Holder',
                  ),
              ],
            ),
          ],
          child: MaterialApp(
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            locale: const Locale('ja'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const WalletBankSettingsPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final action = find.byType(PrimaryCtaButton);
      final list = find.byType(ListView);
      expect(action, findsOneWidget);
      final rect = tester.getRect(action);
      expect(rect.top, greaterThanOrEqualTo(tester.getBottomLeft(list).dy));
      expect(
        rect.bottom,
        lessThanOrEqualTo(
          (tester.view.physicalSize.height - tester.view.padding.bottom) /
              tester.view.devicePixelRatio,
        ),
      );
      if (count > 0) {
        await tester.scrollUntilVisible(find.text('Bank 9'), 300);
        await tester.pumpAndSettle();
        expect(find.text('Bank 9').hitTestable(), findsOneWidget);
        expect(tester.getRect(action), rect);
      }
    });
  }
}
