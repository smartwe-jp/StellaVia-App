import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/data/datasources/japanese_bank_directory_source.dart';
import 'package:fundex/features/member_profile/domain/entities/corporate_form_draft.dart';
import 'package:fundex/features/member_profile/domain/entities/japanese_bank_directory.dart';
import 'package:fundex/features/member_profile/presentation/pages/edit_flow_steps/member_profile_bank_account_step_page.dart';
import 'package:fundex/features/member_profile/presentation/providers/japanese_bank_directory_provider.dart';
import 'package:fundex/features/member_profile/presentation/widgets/corporate_bank_fields.dart';
import 'package:fundex/features/member_profile/presentation/widgets/japanese_bank_search_sheet.dart';
import 'package:fundex/features/wallet/presentation/pages/wallet_bank_account_add_page.dart';
import 'package:fundex/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late JapaneseBankDirectory data;
  setUpAll(() async {
    data = parseJapaneseBankDirectory([
      await rootBundle.loadString('assets/content/jp-banks.json'),
      await rootBundle.loadString('assets/content/jp_bank_branches.json'),
    ]);
  });
  test(
    'web bank data supports kana, full-width, romanization and bank-scoped codes',
    () {
      for (final entry in popularBanks.entries) {
        expect(data.resolve(entry.value)?.code, entry.key);
        expect(data.branches[entry.key], isNotEmpty);
      }
      expect(data.search('０１５８').first.name, '京都銀行');
      expect(data.search('ｷｮｳﾄ').first.code, '0158');
      expect(data.search('mizuho').first.code, '0001');
      expect(data.resolve('三菱ＵＦＪ')?.code, '0005');
      expect(data.search('００１', bankCode: '0001').first.name, '東京営業部');
      expect(data.search('001', bankCode: '0005').first.name, '本店');
      expect(
        data.search('ほんてん支店', bankCode: '0005').any((e) => e.code == '001'),
        isTrue,
      );
    },
  );
  Future<void> open(WidgetTester t, Widget home) async {
    t.view.physicalSize = const Size(960, 2100);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.resetPhysicalSize);
    addTearDown(t.view.resetDevicePixelRatio);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          japaneseBankDirectoryProvider.overrideWith((_) async => data),
        ],
        child: MaterialApp(
          theme: AppThemeFactory.light(locale: const Locale('ja')),
          locale: const Locale('ja'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> tap(WidgetTester t, String label) async {
    final f = find.text(label).first;
    await Scrollable.ensureVisible(t.element(f), alignment: 0.5);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> selectBank(WidgetTester t, String label) async {
    final selector = find.byKey(const Key('domestic-bank-selector'));
    await t.ensureVisible(selector);
    await t.pumpAndSettle();
    await t.tap(
      find.descendant(
        of: selector,
        matching: find.byType(DropdownButton<String>),
      ),
    );
    await t.pumpAndSettle();
    final choice = find.text(label).last;
    await t.ensureVisible(choice);
    await t.pumpAndSettle();
    await t.tap(choice);
    await t.pumpAndSettle();
  }

  Future<void> query(WidgetTester t, String text) async {
    await t.enterText(
      find
          .descendant(
            of: find.byType(JapaneseBankSearchSheet),
            matching: find.byType(TextField),
          )
          .first,
      text,
    );
    await t.pumpAndSettle();
  }

  testWidgets(
    'personal form resolves a saved bank and fills both branch fields',
    (t) async {
      final fields = List.generate(10, (_) => TextEditingController());
      addTearDown(() {
        for (final c in fields) {
          c.dispose();
        }
      });
      fields.first.text = '三菱ＵＦＪ銀行';
      await open(
        t,
        Scaffold(
          body: MemberProfileBankAccountStepPage(
            bankRegionLabel: 'Region',
            bankRegionType: 'domestic',
            bankRegionItems: const [
              DropdownMenuItem(value: 'domestic', child: Text('Japan')),
            ],
            accountType: 'ordinary',
            accountTypeItems: const [
              DropdownMenuItem(value: 'ordinary', child: Text('Ordinary')),
            ],
            bankNameController: fields[0],
            branchNameController: fields[1],
            branchNumberController: fields[2],
            accountNumberController: fields[3],
            accountHolderController: fields[4],
            accountHolderAddressController: fields[5],
            accountHolderNationalityController: fields[6],
            swiftCodeController: fields[7],
            bankCountryController: fields[8],
            branchAddressController: fields[9],
          ),
        ),
      );
      await tap(t, '支店名・支店番号・かなで検索');
      await query(t, '001');
      await tap(t, '本店');
      expect(fields[1].text, '本店');
      expect(fields[2].text, '001');
    },
  );
  testWidgets(
    'wallet selects branch, clears on bank change and searches other banks',
    (t) async {
      await open(t, const WalletBankAccountAddPage());
      await selectBank(t, 'みずほ銀行');
      await tap(t, '支店名・支店番号・かなで検索');
      await query(t, '001');
      await tap(t, '東京営業部');
      expect(find.text('001  東京営業部'), findsOneWidget);
      await selectBank(t, '三菱UFJ銀行');
      expect(find.text('001  東京営業部'), findsNothing);
      await selectBank(t, 'その他');
      expect(find.byType(JapaneseBankSearchSheet), findsNothing);
      const search = Key('domestic-bank-search');
      await t.enterText(find.byKey(search), 'きょうと');
      await t.pumpAndSettle();
      await tap(t, '京都銀行');
      expect(find.text('京都銀行'), findsOneWidget);
      await tap(t, '支店名・支店番号・かなで検索');
      await query(t, '本店');
      await tap(t, '本店営業部');
      await t.enterText(find.byKey(search), '別の銀行');
      await t.pumpAndSettle();
      expect(find.text('先に金融機関を選択してください'), findsOneWidget);
      await selectBank(t, '三井住友銀行');
      expect(find.byKey(search), findsNothing);
    },
  );
  testWidgets(
    'corporate draft preserves branch code and accepts manual branch on no match',
    (t) async {
      final draft = CorporateFormDraft(isCorrection: false);
      await open(
        t,
        Scaffold(
          body: SingleChildScrollView(
            child: CorporateBankFields(draft: draft, validate: (_) => null),
          ),
        ),
      );
      await selectBank(t, '三菱UFJ銀行');
      await tap(t, '支店名・支店番号・かなで検索');
      await query(t, '新設テスト');
      await t.enterText(find.byType(TextField).last, '007');
      await t.pumpAndSettle();
      await tap(t, '確認');
      expect(
        draft.value(CorporateSection.bank, CorporateField.branchName),
        '新設テスト',
      );
      expect(
        draft.value(CorporateSection.bank, CorporateField.branchCode),
        '007',
      );
    },
  );
}
