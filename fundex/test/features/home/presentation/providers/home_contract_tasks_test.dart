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
}) => MyPageApplyRecord(
  projectName: '',
  contractId: id,
  processId: id,
  status: status,
  ecStatus: ec,
  ecUserTodo: todo,
  applyTime: time,
);

class _History extends Fake implements MyPageRepository {
  bool unavailable = false;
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
  }) async {
    market = marketType;
    pages.add(startPage!);
    if (startPage == 1) {
      return List.generate(limit!, (i) => _record('old$i', todo: false));
    }
    return [
      _record('B', ec: 1, time: '2026-12-12 10:00:00'),
      _record('C', time: '2026-11-01'),
    ];
  }
}

void main() {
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
}
