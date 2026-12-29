import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/features/member_profile/presentation/pages/verification_entry_page.dart';
import 'package:fundex/features/member_profile/presentation/providers/verification_entry_provider.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/features/member_profile/domain/entities/corporate_form_draft.dart';
import 'package:fundex/features/member_profile/presentation/pages/corporate_progress_page.dart';
import 'package:go_router/go_router.dart';
import 'package:fundex/features/member_profile/presentation/pages/corporate_form_page.dart';

import 'package:core_storage/core_storage.dart';
import 'package:fundex/app/storage/app_storage_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/corporate_draft_providers.dart';

void main() {
  testWidgets('expired member entry opens the prefilled correction directly', (
    tester,
  ) async {
    final original = CorporateFormDraft(
      companyName: '前回株式会社',
      sourceApplicationId: 52,
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          verificationEntryProvider.overrideWith(
            (_) async => VerificationEntry(
              VerificationEntryKind.corporate,
              status: 'EXPIRED',
              applicationId: 52,
              submittedForm: original,
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppThemeFactory.light(),
          locale: const Locale('ja'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const VerificationEntryPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final l = AppLocalizations.of(
      tester.element(find.byType(VerificationEntryPage)),
    );
    expect(find.text(l.corpExpiredResubmit), findsOneWidget);
    expect(find.byType(CorporateProgressPage), findsNothing);
    await tester.tap(find.text(l.corpDetailCorrect));
    await tester.pumpAndSettle();
    final page = tester.widget<CorporateFormPage>(
      find.byType(CorporateFormPage),
    );
    expect(page.section, CorporateSection.company);
    expect(find.text('前回株式会社'), findsOneWidget);
    expect(page.draft, isNot(same(original)));
    expect(page.draft.sourceApplicationId, 52);
    expect(page.draft.isCorrection, isTrue);
    expect(page.draft.sections, isNot(contains(CorporateSection.bank)));
  });
  for (final progress in [false, true]) {
    testWidgets(
      'confirmed account sees completion and destinations from progress=$progress',
      (t) async {
        final router = GoRouter(
          initialLocation: '/profile/settings',
          routes: [
            GoRoute(
              path: '/profile/settings',
              builder: (_, _) => const Scaffold(body: Text('Settings')),
            ),
            GoRoute(
              path: '/member-profile/edit',
              builder: (_, _) => progress
                  ? const CorporateProgressPage()
                  : const VerificationEntryPage(),
            ),
            for (final path in ['/funds', '/profile'])
              GoRoute(
                path: path,
                builder: (_, _) => Scaffold(body: Text(path)),
              ),
          ],
        );
        addTearDown(router.dispose);
        final status = StateProvider<String>((_) => 'RECEIVED');
        final container = ProviderContainer(
          overrides: [
            verificationEntryProvider.overrideWith(
              (ref) async => VerificationEntry(
                VerificationEntryKind.corporate,
                status: ref.watch(status),
                companyName: '確認株式会社',
                submittedForm: CorporateFormDraft(companyName: '確認株式会社'),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);
        await t.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp.router(
              theme: AppThemeFactory.light(),
              routerConfig: router,
              locale: const Locale('ja'),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
            ),
          ),
        );
        await t.pumpAndSettle();
        router.push('/member-profile/edit');
        await t.pumpAndSettle();
        final l = AppLocalizations.of(t.element(find.byType(Scaffold).first));
        expect(find.byType(CorporateProgressPage), findsOneWidget);
        expect(find.text(l.corpVerifiedTitle), findsNothing);
        if (progress) {
          await t.tap(find.byTooltip(l.commonClose));
          await t.pumpAndSettle();
          expect(find.text('Settings'), findsOneWidget);
          expect(find.text(l.corpExitTitle), findsNothing);
          router.push('/member-profile/edit');
          await t.pumpAndSettle();
        }
        container.read(status.notifier).state = 'CONFIRMED';
        await t.pumpAndSettle();
        expect(find.text(l.corpVerifiedTitle), findsOneWidget);
        expect(find.text('確認株式会社'), findsOneWidget);
        Future<void> tap(String label) async {
          final item = find.widgetWithText(AppButton, label);
          await t.scrollUntilVisible(item, 200);
          await t.ensureVisible(item);
          await t.pumpAndSettle();
          await t.tap(item);
          await t.pumpAndSettle();
        }

        await tap(l.corpVerifiedView);
        expect(find.text(l.corpDetailTitle), findsOneWidget);
        await t.binding.handlePopRoute();
        await t.pumpAndSettle();
        await tap(progress ? l.commonClose : l.corpVerifiedFunds);
        expect(find.text(progress ? 'Settings' : '/funds'), findsOneWidget);
      },
    );
  }
  testWidgets(
    'server choice prompts on each entry and Back exits to the caller',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, __) => const Scaffold(body: Text('caller')),
          ),
          GoRoute(
            path: '/edit',
            builder: (_, __) => const VerificationEntryPage(),
          ),
          GoRoute(
            path: '/profile',
            builder: (_, __) => const Scaffold(body: Text('My Page')),
          ),
          GoRoute(
            path: '/member-profile/onboarding',
            builder: (_, __) => const Scaffold(body: Text('personal intake')),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            corporateDraftAccountProvider.overrideWith((_) async => 'account1'),
            secureKeyValueStorageProvider.overrideWithValue(
              InMemoryKeyValueStorage(),
            ),
            verificationEntryProvider.overrideWith(
              (ref) async =>
                  const VerificationEntry(VerificationEntryKind.choice),
            ),
          ],
          child: MaterialApp.router(
            theme: AppThemeFactory.light(locale: const Locale('ja')),
            routerConfig: router,
            locale: const Locale('ja'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
          ),
        ),
      );
      await tester.pumpAndSettle();
      router.push('/edit');
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(VerificationEntryPage));
      final l = AppLocalizations.of(context);
      expect(find.text(l.investorTypeTitle), findsNothing);
      expect(find.text(l.signupCorporateSummary), findsOneWidget);
      await tester.ensureVisible(find.text(l.corporateInvestor));
      await tester.tap(find.text(l.corporateInvestor));
      await tester.pumpAndSettle();
      expect(find.text(l.signupCorporateCertificate), findsOneWidget);
      await tester.tap(find.text(l.signupCorporateContinue));
      await tester.pumpAndSettle();
      expect(find.text(l.corpGuideTitle), findsOneWidget);
      await tester.ensureVisible(find.text(l.corpGuideStart));
      await tester.tap(find.text(l.corpGuideStart));
      await tester.pumpAndSettle();
      expect(find.text(l.corpFormBusinessName), findsOneWidget);
      final rail = find.byType(AppStepProgressBar);
      final rect = tester.getRect(rail);
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();
      expect(tester.getRect(rail), rect);
      await tester.tap(find.byTooltip(l.commonClose));
      await tester.pumpAndSettle();
      expect(find.text(l.corpDraftExitSave), findsOneWidget);
      await tester.tap(find.text(l.corpExitStay));
      await tester.pumpAndSettle();
      expect(tester.getRect(rail), rect);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      expect(find.text(l.corpExitTitle), findsNothing);
      expect(find.text('caller'), findsOneWidget);
      expect(find.text(l.investorTypeTitle), findsNothing);
      router.push('/edit');
      await tester.pumpAndSettle();
      expect(find.text(l.signupPersonalId), findsOneWidget);
      await tester.tap(find.text(l.signupPersonalContinue));
      await tester.pumpAndSettle();
      expect(find.text('personal intake'), findsOneWidget);
      router.pop();
      await tester.pumpAndSettle();
      expect(find.text('caller'), findsOneWidget);
      expect(find.text(l.investorTypeTitle), findsNothing);
    },
  );
}
