import 'package:core_storage/core_storage.dart';
import 'package:fundex/app/storage/app_storage_providers.dart';
import 'package:fundex/features/guest_onboarding/presentation/providers/welcome_campaign_provider.dart';
import 'package:fundex/features/auth/presentation/pages/register_page.dart';
import 'package:fundex/features/guest_onboarding/presentation/pages/guest_welcome_page.dart';
import 'package:fundex/features/home/presentation/widgets/home_service_banners.dart';
import 'package:fundex/features/home/presentation/widgets/home_simulation_card.dart';
import 'dart:io';
import 'package:fundex/features/investment/data/datasources/fund_project_favorites_local_data_source.dart';
import 'package:fundex/features/investment/presentation/providers/fund_project_favorite_providers.dart';
import 'package:fundex/features/home/presentation/widgets/home_featured_section.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';
import 'package:fundex/features/investment/presentation/providers/fund_project_providers.dart';
import 'package:fundex/features/main_shell/presentation/widgets/main_shell_bottom_bar.dart';
import 'package:core_ui_kit/core_ui_kit.dart' show AppBottomTabBar;
import 'package:fundex/features/home/presentation/pages/home_overview_tab_page.dart';

import 'package:core_network/core_network.dart';
import 'package:core_tool_kit/core_tool_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/app/app.dart';
import 'package:fundex/app/config/app_environment.dart';
import 'package:fundex/app/config/app_flavor.dart';
import 'package:fundex/app/config/environment_provider.dart';
import 'package:fundex/app/network/app_network_providers.dart';
import 'package:fundex/app/observability/app_observability_providers.dart';
import 'package:fundex/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:fundex/features/auth/data/models/auth_user_dto.dart';
import 'package:fundex/features/auth/domain/entities/auth_session.dart';
import 'package:fundex/features/auth/domain/repositories/auth_repository.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/features/member_profile/presentation/providers/verification_entry_provider.dart';
import 'package:fundex/features/member_profile/presentation/widgets/corporate_verification_guide.dart';
import 'package:fundex/features/member_profile/presentation/pages/corporate_form_page.dart';
import 'package:fundex/features/member_profile/presentation/providers/corporate_draft_providers.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';

class _Favorites implements FundProjectFavoritesLocalDataSource {
  Set<String> _ids = {};
  @override
  Future<Set<String>> readFavoriteProjectIds() async => _ids;
  @override
  Future<void> saveFavoriteProjectIds(Set<String> projectIds) async =>
      _ids = projectIds;
}

class _NoopAppLogger implements AppLogger {
  @override
  void debug(String message, {Map<String, Object?> context = const {}}) {}

  @override
  Future<void> dispose() async {}

  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> context = const {},
  }) {}

  @override
  Future<File> exportLogs({Directory? outputDirectory}) {
    throw UnsupportedError('No log file is available in widget tests.');
  }

  @override
  void info(String message, {Map<String, Object?> context = const {}}) {}

  @override
  Future<List<File>> listLogFiles() async => <File>[];

  @override
  void log(
    AppLogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> context = const {},
  }) {}

  @override
  void warning(String message, {Map<String, Object?> context = const {}}) {}
}

class _SeededTokenStore implements TokenStore {
  _SeededTokenStore({String? accessToken, String? refreshToken})
    : _accessToken = accessToken,
      _refreshToken = refreshToken;

  String? _accessToken;
  String? _refreshToken;

  @override
  Future<void> clear() async {
    _accessToken = null;
    _refreshToken = null;
  }

  @override
  Future<String?> readAccessToken() async => _accessToken;

  @override
  Future<String?> readRefreshToken() async => _refreshToken;

  @override
  Future<void> save(TokenPair pair) async {
    _accessToken = pair.accessToken;
    _refreshToken = pair.refreshToken;
  }
}

class _FakeTokenRefresher implements TokenRefresher {
  _FakeTokenRefresher(this._onRefresh);

  final Future<TokenPair?> Function(String refreshToken) _onRefresh;

  @override
  Future<TokenPair?> refresh(String refreshToken) {
    return _onRefresh(refreshToken);
  }
}

class _InMemoryAuthLocalDataSource implements AuthLocalDataSource {
  AuthUserDto? _user;
  String? _lastSignedOutAccount;

  @override
  Future<void> clearCurrentUser() async {
    _user = null;
  }

  @override
  Future<AuthUserDto?> readCurrentUser() async => _user;

  @override
  Future<void> saveCurrentUser(AuthUserDto user) async {
    _user = user;
  }

  @override
  Future<void> clearLastSignedOutAccount() async {
    _lastSignedOutAccount = null;
  }

  @override
  Future<String?> readLastSignedOutAccount() async => _lastSignedOutAccount;

  @override
  Future<void> saveLastSignedOutAccount(String account) async {
    _lastSignedOutAccount = account;
  }
}

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthSession> loginWithCode({
    required String account,
    required String code,
    String? intlCode,
  }) async {
    return AuthSession(
      accessToken: 'token-a',
      refreshToken: 'token-r',
      expiresAt: DateTime.utc(2100, 1, 1),
    );
  }

  @override
  Future<void> logout() async {}

  @override
  Future<bool> refreshSession() async {
    return true;
  }

  @override
  Future<bool> restoreSession() async {
    return true;
  }

  @override
  Future<void> registerAccount({
    required String account,
    required String code,
    required String intlCode,
    String? contact,
    String? inviteCode,
  }) async {}

  @override
  Future<void> sendLoginCode({
    required String account,
    String? intlCode,
  }) async {}

  @override
  Future<void> sendRegisterCode({
    required String account,
    required String intlCode,
  }) async {}
}

Future<void> _pumpApp(WidgetTester tester, {bool member = false}) async {
  final environment = EnvironmentFactory.fromFlavor(AppFlavor.dev);
  final storage = InMemoryKeyValueStorage();
  await storage.write('launch_tutorial_seen', '1');

  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        sharedPrefsStorageProvider.overrideWithValue(storage),
        secureKeyValueStorageProvider.overrideWithValue(
          InMemoryKeyValueStorage(),
        ),
        welcomeCampaignProvider.overrideWith((_) async => null),
        fundProjectFavoritesLocalDataSourceProvider.overrideWithValue(
          _Favorites(),
        ),
        fundProjectListProvider.overrideWith(
          (_) async => const [
            FundProject(id: '1', projectName: 'Guest fund', projectStatus: 1),
          ],
        ),
        appEnvironmentProvider.overrideWithValue(environment),
        appLoggerProvider.overrideWithValue(_NoopAppLogger()),
        tokenStoreProvider.overrideWithValue(
          member
              ? _SeededTokenStore(
                  accessToken: 'access',
                  refreshToken: 'refresh',
                )
              : _SeededTokenStore(),
        ),
        tokenRefresherProvider.overrideWithValue(
          _FakeTokenRefresher((_) async => null),
        ),
        authLocalDataSourceProvider.overrideWithValue(
          _InMemoryAuthLocalDataSource(),
        ),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
        corporateDraftAccountProvider.overrideWith((_) async => 'uid_1'),
        verificationEntryProvider.overrideWith(
          (_) async => const VerificationEntry(
            VerificationEntryKind.choice,
            personalStatus: 1,
          ),
        ),
      ],
      child: const MemberTemplateApp(),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 2600));
}

Future<void> _openLoginPage(WidgetTester tester) async {
  await _openRoute(tester, '/login');
}

Future<void> _openRoute(
  WidgetTester tester,
  String path, {
  Object? extra,
}) async {
  final routerContext = tester.element(find.byType(Navigator).first);
  GoRouter.of(routerContext).go(path, extra: extra);
  await tester.pumpAndSettle();
}

void main() {
  group('Auth login navigation', () {
    testWidgets('email login keeps the guest browsing entry', (tester) async {
      await _pumpApp(tester);
      await _openLoginPage(tester);
      expect(find.byKey(const Key('login_account_input')), findsOneWidget);
      expect(find.byKey(const Key('login_mode_mobile_button')), findsNothing);
      expect(find.byKey(const Key('login_code_input')), findsNothing);
      final guest = find.byKey(const Key('continue_as_guest_button'));
      await tester.ensureVisible(guest);
      await tester.tap(guest);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(HomeOverviewTabPage), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets(
      'closing login opens guest home with the video welcome underneath',
      (tester) async {
        await _pumpApp(tester);
        await _openLoginPage(tester);
        await tester.tap(find.byKey(const Key('login_close_button')));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(HomeOverviewTabPage), findsOneWidget);
        expect(find.byType(AppBottomTabBar), findsNothing);
        await tester.dragFrom(const Offset(1, 120), const Offset(700, 0));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(GuestWelcomePage), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 3));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    );

    testWidgets('restored member startup reveals the member home', (
      tester,
    ) async {
      await _pumpApp(tester, member: true);
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final context = tester.element(find.byType(Navigator).first);
      expect(
        GoRouter.of(context).routerDelegate.currentConfiguration.uri.path,
        '/home',
      );
      expect(find.byType(GuestWelcomePage), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets(
      'guest startup opens the guide and registers after email verification',
      (tester) async {
        Future<void> finishNavigation() async {
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          await tester.pump();
        }

        await _pumpApp(tester);
        await tester.binding.setSurfaceSize(const Size(480, 1600));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await finishNavigation();
        await tester.pump(const Duration(seconds: 3));
        await finishNavigation();
        final welcome = find.byType(GuestWelcomePage);
        expect(welcome, findsOneWidget);
        final l = AppLocalizations.of(tester.element(welcome));
        await finishNavigation();
        expect(find.text(l.guestWelcomeTitle), findsOneWidget);
        expect(find.text(l.loginSubmit), findsOneWidget);
        expect(find.byTooltip(l.menuItemLanguage), findsOneWidget);
        await tester.tap(find.text(l.homeServiceStep1Title));
        await finishNavigation();
        expect(find.byType(RegisterPage), findsOneWidget);
        await tester.tap(find.byKey(const Key('register_close_button')));
        await finishNavigation();
        await tester.dragFrom(const Offset(160, 390), const Offset(0, -120));
        await finishNavigation();
        expect(find.byType(HomeOverviewTabPage), findsOneWidget);
        expect(find.byType(AppBottomTabBar), findsNothing);
        expect(find.byType(HomeServiceBanners), findsOneWidget);
        expect(find.byType(HomeSimulationCard), findsNothing);
        expect(find.text(l.homeFeaturedHotelsTitle), findsNothing);
        expect(find.text(l.homeRegisterFree), findsOneWidget);
        expect(find.text(l.homeMemberFundsTitle), findsOneWidget);
        expect(
          find.byTooltip(
            MaterialLocalizations.of(
              tester.element(find.byType(HomeOverviewTabPage)),
            ).backButtonTooltip,
          ),
          findsNothing,
        );
        await tester.dragFrom(const Offset(1, 120), const Offset(400, 0));
        await finishNavigation();
        expect(welcome, findsOneWidget);
        final tagline = find.text(l.guestWelcomeTitle);
        final restingY = tester.getCenter(tagline).dy;
        final drag = await tester.startGesture(const Offset(160, 390));
        await drag.moveBy(const Offset(0, -40));
        await tester.pump();
        await drag.moveBy(const Offset(0, -59));
        await tester.pump();
        expect(tester.getCenter(tagline).dy, lessThan(restingY));
        await drag.up();
        await finishNavigation();
        expect(welcome, findsOneWidget);
        expect(tester.getCenter(tagline).dy, closeTo(restingY, 1));
        await tester.dragFrom(const Offset(160, 390), const Offset(0, -100));
        await finishNavigation();
        final action = find.descendant(
          of: find.byType(HomeFeaturedSection),
          matching: find.text(l.homeFeaturedFundsViewAll),
        );
        await tester.ensureVisible(action);
        await tester.tap(action);
        await finishNavigation();
        expect(find.text(l.fundListHeading), findsOneWidget);
        expect(find.byKey(const Key('investment_tab_content')), findsOneWidget);
        expect(find.byType(BackButton), findsOneWidget);
        expect(find.byType(MainShellBottomBar), findsNothing);
        await tester.tap(find.byType(BackButton));
        await finishNavigation();
        expect(find.byType(HomeOverviewTabPage), findsOneWidget);
        await tester.tap(find.text(l.homeRegisterFree));
        await finishNavigation();
        expect(find.text(l.signupPersonalBank), findsOneWidget);
        expect(find.text(l.signupCorporateCertificate), findsNothing);
        await tester.ensureVisible(find.text(l.corporateInvestor));
        await tester.tap(find.text(l.corporateInvestor));
        await tester.pumpAndSettle();
        expect(find.text(l.signupPersonalBank), findsNothing);
        expect(find.text(l.signupCorporateCertificate), findsOneWidget);
        await tester.ensureVisible(find.text(l.signupStartEmail));
        final start = find.widgetWithText(FilledButton, l.signupStartEmail);
        expect(tester.widget<FilledButton>(start).onPressed, isNull);
        final privacy = find.bySemanticsLabel(l.signupPrivacy).first;
        await tester.ensureVisible(privacy);
        await tester.tap(privacy);
        await tester.pump();
        expect(tester.widget<FilledButton>(start).onPressed, isNotNull);
        await tester.tap(find.text(l.signupStartEmail));
        await finishNavigation();
        await tester.enterText(find.byType(TextField).first, 'new@example.com');
        await tester.pump();
        await tester.tap(find.text(l.guestSendCode));
        await finishNavigation();
        expect(find.text(l.guestGuideCheckEmail), findsOneWidget);
        await tester.enterText(find.byType(TextField).first, '123456');
        for (final label in [
          l.settingsCompanyLinkTerms,
          l.guestElectronic,
          l.guestAntiSocial,
          l.settingsCompanyLinkMileageTerms,
        ]) {
          await tester.ensureVisible(find.bySemanticsLabel(label).first);
          await tester.tap(find.bySemanticsLabel(label).first);
          await tester.pump();
        }
        await tester.ensureVisible(
          find.byKey(const Key('guest_register_submit')),
        );
        await tester.tap(find.byKey(const Key('guest_register_submit')));
        await finishNavigation();
        expect(find.text(l.guestGuideCreated), findsOneWidget);
        expect(find.text(l.corpGuideTitle), findsOneWidget);
        expect(
          find.byKey(const Key('registration_complete_close')),
          findsOneWidget,
        );
        await tester.ensureVisible(find.text(l.signupCorporateContinue));
        await tester.tap(find.text(l.signupCorporateContinue));
        await finishNavigation();
        await finishNavigation();
        expect(
          find.byType(CorporateVerificationGuide, skipOffstage: false),
          findsNothing,
        );
        final form = tester.widget<CorporateFormPage>(
          find.byType(CorporateFormPage),
        );
        expect(form.draft.localAccountKey, 'uid_1');
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 3));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    );

    testWidgets('registration requires the host benefits and miles agreement', (
      tester,
    ) async {
      await _pumpApp(tester);
      tester.view.physicalSize = const Size(480, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await _openRoute(tester, '/guest-guide/register');
      final l = AppLocalizations.of(tester.element(find.byType(RegisterPage)));
      expect(find.text(l.corporateInvestor), findsOneWidget);
      expect(find.text(l.personalInvestor), findsOneWidget);
      expect(find.text(l.corpGuideStart), findsNothing);
      await tester.ensureVisible(find.text(l.signupStartEmail));
      final start = find.widgetWithText(FilledButton, l.signupStartEmail);
      expect(tester.widget<FilledButton>(start).onPressed, isNull);
      final privacy = find.bySemanticsLabel(l.signupPrivacy).first;
      await tester.ensureVisible(privacy);
      await tester.tap(privacy);
      await tester.pump();
      expect(tester.widget<FilledButton>(start).onPressed, isNotNull);
      await tester.tap(privacy);
      await tester.pump();
      expect(tester.widget<FilledButton>(start).onPressed, isNull);
      await tester.tap(privacy);
      await tester.pump();
      await tester.tap(find.text(l.signupStartEmail));
      await tester.pumpAndSettle();
      expect(find.text(l.signupEmailTitle), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'new@example.com');
      await tester.pump();
      await tester.tap(find.text(l.guestSendCode));
      await tester.pumpAndSettle();
      expect(find.text(l.signupVerificationEyebrow), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('register_code_input')),
        '123456',
      );
      await tester.tap(find.text(l.guestInviteToggle));
      await tester.pump();
      await tester.enterText(find.byType(TextField).last, 'INVITE123');
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.text(l.guestInviteToggle));
        await tester.pump();
      }
      expect(find.text('INVITE123'), findsOneWidget);
      Future<void> toggle(String label) async {
        final box = find.bySemanticsLabel(label).first;
        await tester.ensureVisible(box);
        await tester.pumpAndSettle();
        await tester.tap(box);
        await tester.pump();
      }

      for (final label in [
        l.settingsCompanyLinkTerms,
        l.guestElectronic,
        l.guestAntiSocial,
      ]) {
        await toggle(label);
      }
      final submit = find.descendant(
        of: find.byKey(const Key('guest_register_submit')),
        matching: find.byType(FilledButton),
      );
      expect(tester.widget<FilledButton>(submit).onPressed, isNull);
      await toggle(l.settingsCompanyLinkMileageTerms);
      expect(tester.widget<FilledButton>(submit).onPressed, isNotNull);
      await toggle(l.settingsCompanyLinkMileageTerms);
      expect(tester.widget<FilledButton>(submit).onPressed, isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 3));
    });

    for (final path in [
      '/register?ref=demo',
      '/login?openRegister=1&ref=demo',
    ]) {
      testWidgets('legacy registration entry $path opens the new form', (
        tester,
      ) async {
        await _pumpApp(tester);
        await _openLoginPage(tester);
        await _openRoute(tester, path);
        final page = find.byType(RegisterPage);
        final context = tester.element(page);
        expect(GoRouter.of(context).state.uri.path, '/guest-guide/register');
        expect(tester.widget<RegisterPage>(page).initialInviteCode, 'demo');
        expect(
          find.text(AppLocalizations.of(context).signupStartEmail),
          findsOneWidget,
        );
      });
    }

    testWidgets('opens forgot password route and returns to login', (
      tester,
    ) async {
      await _pumpApp(tester);
      await _openRoute(tester, '/forgot-password');
      expect(find.byKey(const Key('forgot_password_page')), findsOneWidget);

      await tester.ensureVisible(
        find.byKey(const Key('forgot_back_login_button')),
      );
      await tester.tap(find.byKey(const Key('forgot_back_login_button')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('login_page')), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('refreshes login account when route extra changes', (
      tester,
    ) async {
      await _pumpApp(tester);
      await _openLoginPage(tester);
      expect(find.byKey(const Key('login_page')), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('login_account_input')),
        'old@example.com',
      );
      await _openRoute(tester, '/login', extra: 'registered@example.com');

      final accountField = tester.widget<TextField>(
        find.byKey(const Key('login_account_input')),
      );
      expect(accountField.controller?.text, 'registered@example.com');

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
    });
  });
}
