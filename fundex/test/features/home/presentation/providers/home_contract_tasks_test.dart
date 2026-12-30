import 'package:fundex/features/member_profile/domain/usecases/fetch_mypage_apply_list_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/providers/home_contract_tasks_provider.dart';
import 'package:fundex/features/member_profile/domain/entities/mypage_models.dart';
import 'package:fundex/features/member_profile/domain/repositories/mypage_repository.dart';

MyPageApplyRecord _record(
  String id, {
  bool todo = true,
  int status = 0,
  int ec = 0,
  String? time,
  String? processId,
}) => MyPageApplyRecord(
  projectName: '',
  contractId: id,
  processId: processId ?? id,
  status: status,
  ecStatus: ec,
  ecUserTodo: todo,
  applyTime: time,
);

class _History extends Fake implements MyPageRepository {
  bool unavailable = false;
  bool fundUnavailable = false;
  bool shortPage = false;
  List<MyPageApplyRecord> funds = [];
  List<MyPageApplyRecord> purchases = [];
  List<int>? fundStatuses;
  final pages = <int>[];
  int? seller, market;
  @override
  Future<List<MyPageOrderInquiryRecord>> fetchOrderInquiryList({
    int? userId,
    String? status,
    int startPage = 1,
    int limit = 20,
    bool publicAccess = false,
  }) async {
    seller = userId;
    if (unavailable) throw StateError('offline');
    return [
      MyPageOrderInquiryRecord(
        id: '1',
        memberId: 42,
        projectName: 'Fund',
        applyList: [
          _record(' A ', time: '2026-12-10 10:00:00'),
          _record('A'),
          _record('withdrawn', status: 5),
          _record('done', ec: 2),
          _record('other side', todo: false),
          _record(' '),
        ],
      ),
      MyPageOrderInquiryRecord(
        memberId: 42,
        projectName: 'Missing listing ID',
        applyList: [_record('no-listing')],
      ),
      MyPageOrderInquiryRecord(
        id: '2',
        memberId: 99,
        projectName: 'Other',
        applyList: [_record('foreign')],
      ),
    ];
  }

  @override
  Future<List<MyPageApplyRecord>> fetchApplyList({
    int? startPage,
    int? limit,
    List<int>? statuses,
    int? marketType,
    String? processId,
  }) async {
    if (marketType == 1) {
      fundStatuses = statuses;
      if (fundUnavailable) throw StateError('funds offline');
      return funds;
    }
    market = marketType;
    pages.add(startPage!);
    if (startPage == 1) {
      return List.generate(
        shortPage ? 2 : limit!,
        (i) => _record('old$i', todo: false),
      );
    }
    return [
      ...purchases,
      _record('B', processId: 'buy 7', ec: 1, time: '2026-12-12 10:00:00'),
      _record('no-process', processId: ' '),
      _record('C', time: '2026-11-01'),
    ];
  }
}

void main() {
  test(
    'purchase lookup trims IDs and finds later pages if the API ignores processId',
    () async {
      final repo = _History()..shortPage = true;
      final useCase = FetchMyPageApplyListUseCase(repo);
      final result = await useCase.findByProcessId(' buy 7 ', marketType: 2);
      expect(result?.processId, 'buy 7');
      expect(repo.market, 2);
      expect(repo.pages, [1, 1, 2]);
      repo.funds = [_record('different', status: 2)];
      expect(await useCase.findByProcessId('missing', marketType: 1), isNull);
      expect(repo.fundStatuses, [2]);
    },
  );

  test(
    'combines own actionable contracts across pages and orders by application time',
    () async {
      final repo = _History();
      final tasks = HomeContractTasks(repo, 42);
      addTearDown(tasks.dispose);
      await Future.wait([tasks.refresh(), tasks.refresh()]);
      expect(repo.pages, [1, 2]);
      expect(repo.seller, 42);
      expect(repo.market, 2);
      expect(tasks.state.map((t) => t.id), ['B', 'A', 'C']);
      expect(
        tasks.state[1].detailLocation,
        '/profile/my/secondary-market/sales/1',
      );
      expect(
        tasks.state.first.detailLocation,
        '/profile/my/secondary-market/purchases/buy%207?marketType=2',
      );
      expect(tasks.state[1].name, 'Fund');
      expect(tasks.state[1].sale, isTrue);
      expect(tasks.state.first.sale, isFalse);
    },
  );
  test(
    'keeps last successful side and prevents a stale response restoring a signed contract',
    () async {
      final repo = _History();
      final tasks = HomeContractTasks(repo, 42);
      addTearDown(tasks.dispose);
      await tasks.refresh();
      repo.unavailable = true;
      tasks.signed('B');
      await tasks.refresh();
      expect(tasks.state.map((t) => t.id), ['A', 'C']);
      tasks.signed('A');
      tasks.signed('C');
      repo.unavailable = false;
      await tasks.refresh();
      expect(tasks.state, isEmpty);
    },
  );

  test(
    'all deposits open purchase details by process ID, even on the same fund',
    () async {
      const pending = MyPageApplyRecord(
        projectName: 'Fund',
        projectId: 'project 1',
        processId: 'A',
        status: 2,
        paymentDeadlineDate: '2026-12-18',
      );
      final repo = _History()
        ..funds = [
          pending,
          pending,
          const MyPageApplyRecord(
            projectName: 'Fund',
            projectId: 'project 1',
            processId: 'other',
            status: 2,
            paymentDeadlineDate: '2026-12-15',
          ),
          const MyPageApplyRecord(
            projectName: 'Paid',
            projectId: 'paid',
            status: 3,
          ),
          const MyPageApplyRecord(
            projectName: 'Other',
            projectId: 'secondary',
            secondaryMarketSellId: 'sale',
            status: 2,
          ),
          const MyPageApplyRecord(
            projectName: 'Missing ID',
            projectId: 'project 1',
            fromProcessId: 'origin',
            status: 2,
          ),
        ]
        ..purchases = [
          _record('buy', status: 2, ec: 2, todo: false),
          _record('first-sign', status: 2),
          _record('review', status: 2, ec: 1, todo: false),
          _record('declined', status: 2, ec: 3, todo: false),
          _record('paid', status: 3, ec: 2, todo: false),
        ];
      final tasks = HomeContractTasks(repo, 42);
      addTearDown(tasks.dispose);
      await tasks.refresh();
      expect(repo.fundStatuses, [2]);
      expect(tasks.state.first.deadline, '2026/12/15');
      final deposits = tasks.state.where((t) => t.deposit).toList();
      expect(deposits.map((t) => t.id), ['other', 'A', 'buy']);
      expect(
        deposits.first.detailLocation,
        '/profile/my/secondary-market/purchases/other?marketType=1',
      );
      expect(
        deposits[1].detailLocation,
        '/profile/my/secondary-market/purchases/A?marketType=1',
      );
      expect(
        deposits.last.detailLocation,
        '/profile/my/secondary-market/purchases/buy?marketType=2',
      );
      expect(
        tasks.state.singleWhere((t) => t.id == 'first-sign').deposit,
        isFalse,
      );
      tasks.signed('A');
      expect(tasks.state.singleWhere((t) => t.id == 'A').deposit, isTrue);
      repo.fundUnavailable = true;
      repo.purchases = [];
      await tasks.refresh();
      expect(tasks.state.where((t) => t.deposit).length, 2);
      repo.fundUnavailable = false;
      repo.funds = [];
      await tasks.refresh();
      expect(tasks.state.where((t) => t.deposit), isEmpty);
    },
  );
}
