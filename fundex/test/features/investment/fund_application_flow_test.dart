import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/auth/presentation/providers/auth_providers.dart';
import 'package:fundex/features/home/domain/entities/home_simulation.dart';
import 'package:fundex/features/home/presentation/controllers/home_resource_controller.dart';
import 'package:fundex/features/home/presentation/providers/home_miles_providers.dart';
import 'package:fundex/features/host_miles/domain/entities/host_miles_models.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';
import 'package:fundex/features/investment/domain/usecases/submit_fund_lottery_apply_usecase.dart';
import 'package:fundex/features/investment/presentation/pages/fund_lottery_apply_flow_page.dart';
import 'package:fundex/features/investment/presentation/providers/fund_application_start_provider.dart';
import 'package:fundex/features/investment/presentation/providers/fund_project_providers.dart';
import 'package:fundex/features/investment/presentation/support/fund_application_display.dart';
import 'package:fundex/features/investment/presentation/support/fund_lottery_apply_models.dart';
import 'package:fundex/features/investment/presentation/support/fund_lottery_apply_step.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';
import 'package:fundex/features/member_profile/presentation/providers/mypage_providers.dart';
import 'package:fundex/features/member_profile/presentation/providers/verification_entry_provider.dart';
import 'package:fundex/l10n/app_localizations.dart';

class _Verification extends Fake implements VerificationEntryRepository {
  int calls = 0;
  @override
  Future<VerificationEntry> load({bool afterSubmission = false}) async {
    calls++;
    return const VerificationEntry(
      VerificationEntryKind.personal,
      personalStatus: 4,
    );
  }
}

class _Submit extends Fake implements SubmitFundLotteryApplyUseCase {
  final calls = <(String, int, int)>[];
  @override
  Future<void> call({
    required String projectId,
    required int units,
    required int amount,
  }) async {
    calls.add((projectId, units, amount));
  }
}

void main() {
  test('non-lottery and lottery labels distinguish similar API values', () {
    for (final method in ['先着式', '非先着式']) {
      expect(
        isFirstComeFund(
          FundProject(id: '1', projectName: 'A', offeringMethod: method),
        ),
        method == '先着式',
      );
    }
  });
  test(
    'project unit price drives both estimates without a fixed 10,000 yen unit',
    () {
      final result = const CalculateHomeSimulation().estimate(
        principal: 25000 * 10,
        annualPercent: 8,
        months: 6,
        rules: const [HostMilesTierRule(minAum: 0, pointRate: .005)],
      );
      expect(result.termDividend, 10000);
      expect(result.miles, 7500);
    },
  );
  test(
    'all linked documents are retained, including multiple PDFs per group',
    () {
      const p = FundProject(
        id: 'f',
        projectName: 'A',
        pdfDocuments: [
          FundProjectPdfDocument(
            type: 1,
            urls: [
              FundProjectPdfUrl(url: ' '),
              FundProjectPdfUrl(name: 'first', url: 'https://example.org/1'),
              FundProjectPdfUrl(name: 'second', url: 'https://example.org/2'),
            ],
          ),
          FundProjectPdfDocument(
            type: 2,
            urls: [
              FundProjectPdfUrl(
                name: 'important',
                url: 'https://example.org/3',
              ),
            ],
          ),
          FundProjectPdfDocument(
            type: 3,
            urls: [
              FundProjectPdfUrl(name: 'contract', url: 'https://example.org/4'),
            ],
          ),
        ],
      );
      final documents = applicationDocuments(p, (index) => '$index');
      expect(documents.map((e) => e.title), [
        'first',
        'second',
        'important',
        'contract',
      ]);
      expect(applicationReceiptDocuments(documents).map((e) => e.title), [
        'first',
        'second',
        'important',
      ]);
    },
  );
  for (final hasDocuments in [true, false]) {
    testWidgets(
      hasDocuments
          ? 'unread documents block agreement and progression'
          : 'legacy link starts at documents, checks units, returns and submits once',
      (tester) async {
        tester.view.physicalSize = const Size(360, 780);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final submit = _Submit(), verify = _Verification();
        const locale = Locale('ja');
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              fundApplicationStartProvider('fund').overrideWith(
                (ref) async => (
                  status: FundApplicationStatus.ready,
                  project: FundProject(
                    pdfDocuments: hasDocuments
                        ? const [
                            FundProjectPdfDocument(
                              type: 1,
                              urls: [
                                FundProjectPdfUrl(
                                  name: 'First PDF',
                                  url: 'https://example.org/1',
                                ),
                              ],
                            ),
                          ]
                        : const [],
                    id: 'fund',
                    projectName: 'Test',
                    investmentPeriod: '12ヶ月',
                    expectedDistributionRatioMin: .08,
                    offeringMethod: '非先着式',
                  ),
                  detail: const FundProjectApplyDetail(
                    projectId: 'fund',
                    projectName: 'Test',
                    investmentUnit: 25000,
                    availableApplyTotal: 20,
                    investorList: [
                      FundProjectApplyInvestor(
                        isOpen: true,
                        availableApplyTotal: 20,
                      ),
                    ],
                  ),
                ),
              ),
              homeMilesRulesProvider.overrideWith(
                (ref) => HomeResourceController(() async => []),
              ),
              myPageAccountStatisticProvider.overrideWith((ref) async => null),
              currentAuthUserProvider.overrideWith((ref) async => null),
              verificationEntryRepositoryProvider.overrideWithValue(verify),
              submitFundLotteryApplyUseCaseProvider.overrideWithValue(submit),
            ],
            child: MaterialApp(
              locale: locale,
              theme: AppThemeFactory.light(locale: locale),
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const FundLotteryApplyFlowPage(
                projectId: 'fund',
                initialStep: FundLotteryApplyStep.confirmApplication,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        final l = AppLocalizations.of(
          tester.element(find.byType(FundLotteryApplyFlowPage)),
        );
        Future<void> tap(Finder finder) async {
          await tester.tap(finder);
          await tester.pumpAndSettle();
        }

        expect(
          tester.widget<AppButton>(find.byType(AppButton)).onPressed,
          isNull,
        );
        if (hasDocuments) {
          expect(find.text('First PDF'), findsOneWidget);
          expect(
            tester
                .widget<CheckboxListTile>(find.byType(CheckboxListTile))
                .onChanged,
            isNull,
          );
          expect(submit.calls, isEmpty);
          return;
        }
        await tap(find.byType(Checkbox));
        await tap(find.text(l.fundApplyToUnits));
        await tap(find.text('10口'));
        await tap(find.text('50口'));
        expect(
          tester.widget<TextField>(find.byType(TextField)).controller!.text,
          '10',
        );
        await tap(find.text(l.fundApplyToReview));
        expect(submit.calls, isEmpty);
        await tap(find.byIcon(Icons.arrow_back_rounded));
        expect(
          tester.widget<TextField>(find.byType(TextField)).controller!.text,
          '10',
        );
        await tap(find.text(l.fundApplyToReview));
        await tap(find.text(l.fundApplySubmit));
        expect(verify.calls, 1);
        expect(submit.calls, [('fund', 10, 250000)]);
        expect(find.text(l.fundApplySuccess), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.text(l.fundApplySubmit), findsNothing);
      },
    );
  }
}
