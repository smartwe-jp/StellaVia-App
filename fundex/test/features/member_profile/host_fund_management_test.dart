import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/features/asset_statistics/domain/entities/asset_statistics_models.dart';
import 'package:fundex/features/asset_statistics/domain/repositories/asset_statistics_repository.dart';
import 'package:fundex/features/asset_statistics/presentation/providers/asset_statistics_providers.dart';
import 'package:fundex/features/auth/domain/entities/auth_user.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/member_profile/domain/entities/mypage_models.dart';
import 'package:fundex/features/member_profile/domain/repositories/mypage_repository.dart';
import 'package:fundex/features/member_profile/presentation/pages/host_fund_management_page.dart';
import 'package:fundex/features/member_profile/presentation/support/mypage_section_support.dart';
import 'package:fundex/features/member_profile/presentation/widgets/host_fund_card.dart';
import 'package:fundex/features/member_profile/presentation/widgets/host_fund_position_card.dart';
import 'package:fundex/features/member_profile/presentation/providers/host_fund_management_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/member_profile_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/mypage_membership_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/mypage_providers.dart';
import 'package:fundex/features/member_profile/presentation/widgets/my_page_shortcuts.dart';
import 'package:fundex/features/member_profile/presentation/widgets/host_fund_return_chart.dart';
import 'package:fundex/features/wallet/domain/entities/wallet_bank_account_info.dart';
import 'package:fundex/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:fundex/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';
import 'package:fundex/features/investment/domain/usecases/fetch_fund_project_detail_usecase.dart';
import 'package:fundex/features/investment/presentation/providers/fund_project_providers.dart';

class _Project implements FetchFundProjectDetailUseCase {
  final requests = <String>[];
  @override
  Future<FundProject> call({required String id}) async {
    requests.add(id);
    return FundProject(
      id: id,
      projectName: 'Fund',
      notLiveJapanBank: id == 'missing'
          ? null
          : const FundProjectLiveJapanBank(
              bankName: 'International bank',
              bankNumber: '98765',
              bankAccountSwiftCode: 'SWIFT',
              branchBankAddress: 'Tokyo',
              bankCountry: 'JP',
              bankAccountOwnerAddress: 'Osaka',
            ),
      liveJapanBank: const FundProjectLiveJapanBank(
        bankName: 'Project bank',
        bankNumber: '654321',
      ),
    );
  }
}

class _Wallet implements WalletRepository {
  WalletBankAccountInfo? account;
  @override
  Future<WalletBankAccountInfo?> fetchBankAccountInfo() async {
    requests++;
    if (fail) throw StateError('offline');
    return account;
  }

  int requests = 0;
  bool fail = false;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Applications implements MyPageRepository {
  final calls = <(int, int)>[];
  bool empty = false;
  bool fail = false;
  final withdrawals = <String>[];
  @override
  Future<List<MyPageInvestmentRecord>> fetchInvestmentList({
    int? projectStatus,
    int startPage = 1,
    int limit = 20,
  }) async {
    expect(projectStatus, 4);
    if (empty) return [];
    return [
      for (final order in ['first', 'second'])
        MyPageInvestmentRecord(
          projectId: 'p',
          projectName: '運用投資 $order',
          projectStatus: 4,
          processId: order,
          investNum: 20,
          investNumValid: 12,
          investMoney: 200000,
          investMoneyValid: 120000,
          earnings: 3000,
          earningRadio: .065,
          beginDate: '2026-03-01',
          endDate: '2027-03-01',
        ),
    ];
  }

  @override
  Future<void> submitUserWithdraw({
    required String processId,
    String? remark,
  }) async {
    withdrawals.add(processId);
  }

  @override
  Future<({List<MyPageApplyRecord> rows, int total})>
  fetchFundManagementApplications({
    required int page,
    required int status,
  }) async {
    calls.add((status, page));
    if (empty) return (total: 0, rows: <MyPageApplyRecord>[]);
    if (fail) throw StateError('offline');
    return (
      total: 12,
      rows: [
        MyPageApplyRecord(
          projectId: 'p',
          projectName: status == 2 ? '京都ファンド' : '軽井沢ファンド $page',
          processId: 'id',
          status: status,
          period: '8',
          expectedYield: .0625,
          applyNum: 40,
          applyMoney: 400000,
          paymentDeadlineDate: '2026-11-20',
        ),
      ],
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Assets implements AssetStatisticsRepository {
  DateTime? endMonth, start;
  int? startYear;
  final statuses = <List<int>>[];
  bool empty = false;
  @override
  Future<AssetInvestmentChart> fetchInvestments({
    required List<int> status,
  }) async {
    statuses.add(status);
    if (empty) return const AssetInvestmentChart();
    return const AssetInvestmentChart(
      investTotal: 120000,
      investList: [
        AssetInvestment(
          projectId: 'p',
          projectName: '神戸ファンド',
          earningsRatio: .05,
          investMoneyValid: 120000,
          investNumValid: 12,
          beginDate: '2026-03-01',
          endDate: '2027-03-01',
        ),
      ],
    );
  }

  @override
  Future<AssetBenefitForecast> fetchForecast({
    required DateTime endYearMonth,
  }) async {
    endMonth = endYearMonth;
    final month = DateTime.now().toIso8601String().substring(0, 7);
    return AssetBenefitForecast(
      expectBenefitList: [
        AssetExpectedBenefit(yearMonth: month, expectBenefit: 1000),
        AssetExpectedBenefit(yearMonth: month, expectBenefit: 2000),
        AssetExpectedBenefit(
          yearMonth: DateTime(
            DateTime.now().year,
            DateTime.now().month + 15,
          ).toIso8601String().substring(0, 7),
          expectBenefit: 1,
        ),
      ],
      expectPrincipalList: [
        AssetExpectedPrincipal(yearMonth: month, expectPrincipal: 100000),
      ],
    );
  }

  @override
  Future<List<AssetYearlyBenefit>> fetchYearlyBenefits({
    required int startYear,
  }) async {
    this.startYear = startYear;
    return const [
      AssetYearlyBenefit(year: 2025, totalBenefit: 7500, actualBenefit: 6500),
      AssetYearlyBenefit(year: 2026, totalBenefit: 8000, actualBenefit: 7000),
    ];
  }

  @override
  Future<AssetCumulativeBenefit> fetchCumulativeBenefit({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    start = startDate;
    return const AssetCumulativeBenefit(
      total: 15500,
      dates: ['2025-10', '2026-10'],
      values: [7500, 15500],
    );
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    for (final entry
        in jsonDecode(await rootBundle.loadString('FontManifest.json'))
            as List) {
      final loader = FontLoader(entry['family'] as String);
      for (final font in entry['fonts']) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });
  test(
    'uses the dedicated bank first and falls back only when it is absent',
    () async {
      final wallet = _Wallet(), project = _Project();
      final container = ProviderContainer(
        overrides: [
          currentAuthUserProvider.overrideWith(
            (_) async => const AuthUser(username: 'test', liveJp: 1),
          ),
          myPageMembershipIdentityProvider.overrideWithValue(('1', 1, 'test')),
          walletRepositoryProvider.overrideWithValue(wallet),
          fetchFundProjectDetailUseCaseProvider.overrideWithValue(project),
        ],
      );
      addTearDown(container.dispose);
      wallet.account = const WalletBankAccountInfo(
        bankName: 'Dedicated',
        branchName: 'Branch',
        accountType: '普通',
        accountNumber: '111',
        accountHolder: 'Test',
      );
      final dedicated = await container.read(hostFundBankProvider('a').future);
      expect(dedicated.bank?.bankName, 'Dedicated');
      expect(dedicated.source, HostFundBankSource.pool);
      expect(project.requests, isEmpty);
      wallet.account = null;
      final fallback = await container.read(hostFundBankProvider('b').future);
      expect(fallback.bank?.accountNumber, '654321');
      expect(fallback.source, HostFundBankSource.domesticProject);
      wallet.account = const WalletBankAccountInfo(
        bankName: 'Partial',
        branchName: '--',
        accountNumber: '111',
        accountType: '',
        accountHolder: 'Test',
      );
      expect(
        (await container.read(hostFundBankProvider('c').future)).bank?.bankName,
        'Project bank',
      );
      wallet.fail = true;
      expect(
        (await container.read(hostFundBankProvider('d').future)).source,
        HostFundBankSource.domesticProject,
      );
      expect(project.requests, ['b', 'c', 'd']);
    },
  );
  for (final residency in [0, null]) {
    test(
      'residency $residency never requests the pool or falls back to a domestic account',
      () async {
        final wallet = _Wallet(), project = _Project();
        final container = ProviderContainer(
          overrides: [
            myPageMembershipIdentityProvider.overrideWithValue((
              '1',
              1,
              'test',
            )),
            currentAuthUserProvider.overrideWith(
              (_) async => AuthUser(username: 'test', liveJp: residency),
            ),
            walletRepositoryProvider.overrideWithValue(wallet),
            fetchFundProjectDetailUseCaseProvider.overrideWithValue(project),
          ],
        );
        addTearDown(container.dispose);
        final result = await container.read(hostFundBankProvider('a').future);
        expect(
          result.source,
          residency == 0
              ? HostFundBankSource.overseasProject
              : HostFundBankSource.unknownResidency,
        );
        expect(result.bank?.swiftCode, residency == 0 ? 'SWIFT' : null);
        expect(result.bank?.branchAddress, residency == 0 ? 'Tokyo' : null);
        expect(
          (await container.read(hostFundBankProvider('missing').future)).bank,
          isNull,
        );
        expect(project.requests, residency == 0 ? ['a', 'missing'] : isEmpty);
        expect(wallet.requests, 0);
      },
    );
  }
  testWidgets(
    'My Page shortcut opens all six fund sections with independent data and actions',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      tester.view.padding = const FakeViewPadding(bottom: 34);
      addTearDown(tester.view.resetPadding);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      final capture = GlobalKey();
      final applications = _Applications(), assets = _Assets();
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, _) => Scaffold(
              body: MyPageShortcuts(
                onSummary: () {},
                onBookings: () {},
                onFunds: () => context.push('/profile/host-funds'),
                onBankSettings: () {},
                onTrades: () {},
                onTwoFactor: () {},
                onFaq: () {},
                onMiles: () {},
                onMember: () {},
                onDocuments: () {},
              ),
            ),
          ),
          GoRoute(
            path: '/profile/host-funds',
            builder: (_, __) => const HostFundManagementPage(),
          ),
          GoRoute(
            path: '/profile/my/active-funds/:id',
            builder: (_, state) => Scaffold(
              body: Text(
                'Detail ${state.pathParameters['id']} ${(state.extra as MyPageActiveFundDetailSeed).processId}',
              ),
            ),
          ),
        ],
      );
      addTearDown(router.dispose);
      const locale = Locale('ja');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            myPageMembershipIdentityProvider.overrideWithValue((
              '1',
              1,
              'user',
            )),
            myPageRepositoryProvider.overrideWithValue(applications),
            fundProjectListProvider.overrideWith((_) async => []),
            assetStatisticsRepositoryProvider.overrideWithValue(assets),
            currentAuthUserProvider.overrideWith(
              (ref) async => const AuthUser(username: 'user', userId: 123),
            ),
            memberBasicProfileProvider.overrideWithValue(null),
            hostFundBankProvider('p').overrideWith(
              (ref) async => (
                source: HostFundBankSource.pool,
                bank: const WalletBankAccountInfo(
                  bankName: 'テスト銀行',
                  branchName: '京都',
                  accountType: '普通',
                  accountNumber: '12345',
                  accountHolder: 'テスト',
                ),
              ),
            ),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            locale: locale,
            theme: AppThemeFactory.light(locale: locale),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) =>
                RepaintBoundary(key: capture, child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final target = find.text(label).first;
        await tester.ensureVisible(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      Future<void> preview(String name) async {
        final dir = Platform.environment['FUND_MANAGE_PREVIEW'];
        if (dir == null) return;
        await tester.runAsync(() async {
          await Directory(dir).create(recursive: true);
          final image =
              await (capture.currentContext!.findRenderObject()
                      as RenderRepaintBoundary)
                  .toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File(
            '$dir/$name.png',
          ).writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }

      void checkViewport(double expectedBottom) {
        final viewport = find.ancestor(
          of: find.text('応募中'),
          matching: find.byType(Scrollable),
        );
        expect(tester.getBottomLeft(viewport).dy, expectedBottom);
      }

      await tap('宿主ファンド管理');
      checkViewport(844);
      expect(
        tester.widget<ListView>(find.byType(ListView).first).padding,
        const EdgeInsets.only(bottom: 34),
      );
      expect(applications.calls, [(0, 1)]);
      expect(find.byType(HostFundCard), findsOneWidget);
      expect(find.text('6.25 %', findRichText: true), findsOneWidget);
      final before = tester.getCenter(find.text('運用前'));
      final applying = tester.getCenter(find.text('応募中'));
      final pending = tester.getCenter(find.text('入金前'));
      final running = tester.getCenter(find.text('運用中'));
      final forecast = tester.getCenter(find.text('償還・配当予定'));
      final dividends = tester.getCenter(find.text('配当実績'));
      expect(applying.dy, pending.dy);
      expect(applying.dx, lessThan(pending.dx));
      expect(running.dy, greaterThan(applying.dy));
      expect(before.dy, running.dy);
      expect(before.dx, applying.dx);
      expect(running.dx, pending.dx);
      expect(forecast.dx, applying.dx);
      expect(dividends.dx, pending.dx);
      expect(forecast.dy, dividends.dy);
      expect(dividends.dy, greaterThan(running.dy));
      await preview('applying');
      await tap('申込を撤回');
      expect(find.text('この申込を撤回します。よろしいですか？'), findsOneWidget);
      expect(applications.withdrawals, isEmpty);
      await tap('撤回する');
      expect(applications.withdrawals, ['id']);
      await tap('次へ');
      expect(applications.calls.last, (0, 2));
      await tap('入金前');
      checkViewport(844);
      expect(applications.calls.last, (2, 1));
      expect(find.text('2026/11/20', findRichText: true), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
      await preview('pending');
      await tap('振込先口座を確認');
      expect(find.text('テスト銀行'), findsOneWidget);
      await preview('bank');
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();
      await tap('運用前');
      checkViewport(844);
      expect(assets.statuses.last, [1, 7, 3]);
      expect(find.text('神戸ファンド'), findsOneWidget);
      await preview('pre');
      await tap('運用中');
      checkViewport(844);
      expect(assets.statuses.last, [4]);
      expect(find.byType(HostFundPositionCard), findsWidgets);
      await preview('running');
      Future<void> checkCategoryScroll() async {
        final category = find.text('応募中');
        final title = find.text('宿主ファンド管理');
        final top = tester.getTopLeft(category).dy;
        final nav = tester.getTopLeft(title);
        final position = Scrollable.of(tester.element(category)).position;
        expect(position.maxScrollExtent, greaterThan(0));
        position.jumpTo(40);
        await tester.pumpAndSettle();
        expect(tester.getTopLeft(category).dy, lessThan(top));
        expect(tester.getTopLeft(title), nav);
        position.jumpTo(0);
        await tester.pumpAndSettle();
      }

      await checkCategoryScroll();
      await tester.drag(
        find.byType(CustomScrollView).last,
        const Offset(0, -590),
      );
      await tester.pumpAndSettle();
      await preview('running-cards');
      await tap('運用投資 second');
      expect(find.text('Detail p second'), findsOneWidget);
      router.pop();
      await tester.pumpAndSettle();
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();
      await tap('償還・配当予定');
      checkViewport(810);
      expect(find.text('103,000 円'), findsOneWidget);
      expect(find.byType(HostFundReturnChart), findsNWidgets(2));
      expect(
        tester
            .widget<HostFundReturnChart>(find.byType(HostFundReturnChart).first)
            .unitScale,
        1000,
      );
      await preview('forecast');
      await checkCategoryScroll();
      await tap('未来1年間');
      await tap('未来3年間');
      expect(find.text('(単位: 円)'), findsOneWidget);
      expect(
        tester
            .widget<HostFundReturnChart>(find.byType(HostFundReturnChart).first)
            .unitScale,
        1,
      );
      final now = DateTime.now();
      expect(assets.endMonth, DateTime(now.year, now.month + 37));
      await tap('配当実績');
      checkViewport(810);
      expect(assets.startYear, now.year - 1);
      expect(assets.start, DateTime(now.year - 1, now.month, now.day));
      expect(find.text('6,500 円'), findsOneWidget);
      await preview('dividends');
      await tap('償還・配当予定');
      expect(find.text('未来3年間'), findsOneWidget);
      applications.fail = true;
      await tap('応募中');
      expect(find.text('再試行'), findsOneWidget);
      applications.fail = false;
      await tap('再試行');
      expect(find.text('軽井沢ファンド 1'), findsOneWidget);
      applications.empty = true;
      assets.empty = true;
      for (final (label, title) in [
        ('入金前', '入金待ちのファンドはありません'),
        ('運用前', '運用前のファンドはありません'),
        ('運用中', '運用中のファンドはありません'),
        ('応募中', '応募中のファンドはありません'),
      ]) {
        await tap(label);
        expect(find.text(title), findsOneWidget);
        expect(find.text('宿主ファンド一覧へ'), findsOneWidget);
        expect(
          find.text(
            label == '入金前'
                ? '応募後の入金待ち案件がここに表示されます。'
                : '宿主ファンド一覧から、気になるファンドに応募できます。',
          ),
          findsOneWidget,
        );
        await preview('empty-$label');
      }
      expect(tester.takeException(), isNull);
    },
  );
}
