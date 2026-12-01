import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fundex/features/investment/presentation/providers/fund_project_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';
import 'package:fundex/features/member_profile/domain/entities/mypage_models.dart';
import 'package:fundex/features/member_profile/presentation/support/mypage_section_support.dart';
import 'package:fundex/l10n/app_localizations_ja.dart';
import 'package:intl/intl.dart';

void main() {
  for (final detailAvailable in [true, false]) {
    test(
      'unlisted holding metadata when detailAvailable=$detailAvailable',
      () async {
        const project = FundProject(
          id: 'hidden',
          projectName: 'Fund',
          photos: ['cover.jpg'],
        );
        final detail = fundProjectDetailProvider(project.id);
        final container = ProviderContainer(
          overrides: [
            fundProjectListProvider.overrideWith((ref) async => []),
            detail.overrideWith((ref) async {
              if (detailAvailable) return project;
              throw StateError('Detail unavailable');
            }),
          ],
        );
        addTearDown(container.dispose);
        final provider = holdingProjectProvider(project.id);
        container.listen(provider, (_, __) {});
        await container.read(fundProjectListProvider.future);
        container.read(provider);
        if (detailAvailable) {
          await container.read(detail.future);
          expect(container.read(provider)?.photos, ['cover.jpg']);
        } else {
          await expectLater(container.read(detail.future), throwsStateError);
          expect(container.read(provider), isNull);
        }
      },
    );
  }
  test(
    'keeps holding dates for an unlisted project and fills missing dates from metadata',
    () {
      const record = MyPageInvestmentRecord(
        projectId: 'hidden',
        projectName: 'Fund',
        beginDate: '2026-01-01',
        endDate: '2026-12-31',
      );
      final seed = MyPageActiveFundDetailSeed.fromRecord(record);
      expect(
        resolveMyPageOperationDates(
          beginDate: seed.beginDate,
          endDate: seed.endDate,
        ),
        (start: record.beginDate, end: record.endDate),
      );
      const project = FundProject(
        id: 'hidden',
        projectName: 'Fund',
        scheduledStartDate: '2025-12-01',
        scheduledEndDate: '2026-12-31',
      );
      expect(
        resolveMyPageOperationDates(
          beginDate: record.beginDate,
          endDate: '',
          project: project,
        ),
        (start: record.beginDate, end: project.scheduledEndDate),
      );
    },
  );
  group('buildActiveFundInvestorSummaryData', () {
    final l10n = AppLocalizationsJa();

    test('uses fallback investor code and assumed yield', () {
      final result = buildActiveFundInvestorSummaryData(
        l10n,
        record: const MyPageInvestmentRecord(
          projectId: 'p1',
          projectName: 'Fund',
          investorCode: '優先投資者',
          earningType: 'FIXED',
          earningRadio: 0.06,
        ),
      );

      expect(result.investorCode, '優先投資者');
      expect(result.returnText, '想定利回り 6%');
    });

    test('omits the summary when investor and return data are absent', () {
      final result = buildActiveFundInvestorSummaryData(l10n);

      expect(result.isNotEmpty, isFalse);
    });
  });

  group('buildApplyResultDetailsData', () {
    final l10n = AppLocalizationsJa();
    final formatter = NumberFormat.currency(
      locale: 'ja_JP',
      symbol: '¥',
      decimalDigits: 0,
    );

    test('builds all available purchase-success details', () {
      final result = buildApplyResultDetailsData(
        l10n,
        _applyRecord(
          'completed',
          status: 3,
          passNum: 2,
          investNum: 2,
          investMoney: 20000,
          actualArrivalTime: '2026-05-19 16:47:35',
        ),
        formatter,
      );

      expect(result.lines, <String>[
        '当選口数: 2',
        '投資口数: 2 / 投資金額: ¥20,000',
        '購入成功日時: 2026-05-19 16:47:35',
      ]);
    });

    test('omits purchase-success time when actual arrival time is absent', () {
      final result = buildApplyResultDetailsData(
        l10n,
        _applyRecord(
          'completed',
          status: 3,
          passNum: 1,
          investNum: 1,
          investMoney: 100000,
        ),
        formatter,
      );

      expect(result.lines, <String>['当選口数: 1', '投資口数: 1 / 投資金額: ¥100,000']);
    });

    test('shows only populated result fields for invalid records', () {
      final result = buildApplyResultDetailsData(
        l10n,
        _applyRecord('invalid', status: 5, investMoney: 100000),
        formatter,
      );

      expect(result.lines, <String>['投資金額: ¥100,000']);
    });

    test('does not show result details for a pending application', () {
      final result = buildApplyResultDetailsData(
        l10n,
        _applyRecord(
          'pending',
          status: 0,
          passNum: 1,
          investNum: 1,
          investMoney: 100000,
        ),
        formatter,
      );

      expect(result.isEmpty, isTrue);
    });
  });

  group('sortApplyRecords', () {
    test('returns the latest three records regardless of status', () {
      final records = <MyPageApplyRecord>[
        _applyRecord('invalid', status: 5, applyTime: '2026-01-01T00:00:00Z'),
        _applyRecord('completed', status: 3, applyTime: '2026-04-01T00:00:00Z'),
        _applyRecord('applying', status: 0, applyTime: '2026-03-01T00:00:00Z'),
        _applyRecord('cancelled', status: 4, applyTime: '2026-02-01T00:00:00Z'),
      ];

      final result = sortApplyRecords(records, maxItems: 3);

      expect(result.map((record) => record.projectName), <String>[
        'completed',
        'applying',
        'cancelled',
      ]);
      expect(result.map((record) => record.status), <int?>[3, 0, 4]);
    });
  });

  group('filterInvestmentRecordsByActiveFundFilter', () {
    test('selects operating and ended records by project status', () {
      final records = <MyPageInvestmentRecord>[
        _record(projectId: 'operating', projectStatus: 4),
        _record(projectId: 'ended', projectStatus: 5),
        _record(projectId: 'closed', projectStatus: 3),
      ];

      final operating = filterInvestmentRecordsByActiveFundFilter(
        records,
        MyPageActiveFundFilter.operating,
      );
      final ended = filterInvestmentRecordsByActiveFundFilter(
        records,
        MyPageActiveFundFilter.ended,
      );

      expect(operating.map((record) => record.projectId), <String>[
        'operating',
      ]);
      expect(ended.map((record) => record.projectId), <String>['ended']);
    });
  });

  group('groupActiveInvestmentRecords', () {
    test('keeps the latest record project status on the grouped item', () {
      final records = <MyPageInvestmentRecord>[
        _record(
          projectId: 'p1',
          projectStatus: 4,
          createTime: '2026-01-01T00:00:00Z',
        ),
        _record(
          projectId: 'p1',
          projectStatus: 5,
          createTime: '2026-02-01T00:00:00Z',
        ),
      ];

      final groups = groupActiveInvestmentRecords(records);

      expect(groups, hasLength(1));
      expect(groups.single.projectStatus, 5);
    });

    test('preserves missing valid units instead of treating them as zero', () {
      final groups = groupActiveInvestmentRecords(<MyPageInvestmentRecord>[
        _record(projectId: 'p1', projectStatus: 4),
      ]);

      expect(groups.single.investNumValid, isNull);
    });

    test('keeps an explicit zero valid units value', () {
      final groups = groupActiveInvestmentRecords(<MyPageInvestmentRecord>[
        _record(projectId: 'p1', projectStatus: 4, investNumValid: 0),
      ]);

      expect(groups.single.investNumValid, 0);
    });
  });

  group('resolveMyPageActiveFundStatusLabel', () {
    final l10n = AppLocalizationsJa();

    test('uses redeemed status when valid units are explicitly zero', () {
      expect(
        resolveMyPageActiveFundStatusLabel(l10n, 4, investNumValid: 0),
        '償還済',
      );
    });

    test('keeps project status when valid units are unavailable', () {
      expect(
        resolveMyPageActiveFundStatusLabel(l10n, 4),
        l10n.fundListStatusOperating,
      );
    });
  });
}

MyPageApplyRecord _applyRecord(
  String projectName, {
  required int status,
  String? applyTime,
  int? passNum,
  int? investNum,
  num? investMoney,
  String? actualArrivalTime,
}) {
  return MyPageApplyRecord(
    projectName: projectName,
    status: status,
    applyTime: applyTime,
    passNum: passNum,
    investNum: investNum,
    investMoney: investMoney,
    actualArrivalTime: actualArrivalTime,
  );
}

MyPageInvestmentRecord _record({
  required String projectId,
  required int projectStatus,
  String createTime = '2026-01-01T00:00:00Z',
  int? investNumValid,
}) {
  return MyPageInvestmentRecord(
    projectId: projectId,
    projectName: 'Fund $projectId',
    projectStatus: projectStatus,
    createTime: createTime,
    investNumValid: investNumValid,
  );
}
