import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/push/app_push_runtime_provider.dart';
import '../../../investment/presentation/controllers/secondary_contract_provider.dart';
import '../../../investment/presentation/support/secondary_market_status.dart';
import '../../../member_profile/domain/entities/mypage_models.dart';
import '../../../member_profile/domain/repositories/mypage_repository.dart';
import '../../../member_profile/presentation/providers/mypage_membership_providers.dart';
import '../../../member_profile/presentation/providers/mypage_providers.dart';
import '../../../member_profile/presentation/support/host_fund_management.dart';

final homeContractTasksProvider =
    StateNotifierProvider.autoDispose<
      HomeContractTasks,
      List<HomeContractTask>
    >((ref) {
      final identity = ref.watch(myPageMembershipIdentityProvider);
      final userId = identity?.$2;
      if (userId == null) return HomeContractTasks.signedOut();
      final tasks = HomeContractTasks(
        ref.watch(myPageRepositoryProvider),
        userId,
      );
      ref.listen(lastSignedContractProvider, (_, id) {
        if (id != null) tasks.signed(id);
      });
      final events = ref
          .watch(appPushRuntimeProvider)
          .notificationEvents
          .listen((_) => unawaited(tasks.refresh()));
      ref.onDispose(events.cancel);
      unawaited(tasks.refresh());
      return tasks;
    });

enum HomeTaskSource { sale, purchase, fund }

class HomeContractTask {
  HomeContractTask(
    this.record, {
    required this.source,
    this.deposit = false,
    this.listingId,
    String? listingName,
  }) : deadline = deposit ? pendingDepositDeadline(record) : null,
       name = record.projectName.trim().isEmpty
           ? listingName?.trim() ?? ''
           : record.projectName.trim(),
       time =
           DateTime.tryParse(record.applyTime ?? '')?.millisecondsSinceEpoch ??
           0;

  final MyPageApplyRecord record;
  final HomeTaskSource source;
  final bool deposit;
  final String? listingId;
  final String? deadline;
  bool get sale => source == HomeTaskSource.sale;
  final String name;
  final int time;
  String get id =>
      deposit ? record.processId!.trim() : record.contractId!.trim();

  // A process ID and an electronic contract ID can have the same value.
  (HomeTaskSource?, String) get key => (deposit ? source : null, id);

  String get detailLocation {
    final segment = sale ? 'sales' : 'purchases';
    final reference = sale ? listingId! : record.processId!;
    final path =
        '/profile/my/secondary-market/$segment/${Uri.encodeComponent(reference.trim())}';
    if (sale) return path;
    return '$path?marketType=${source == HomeTaskSource.fund ? 1 : 2}';
  }
}

class HomeContractTasks extends StateNotifier<List<HomeContractTask>> {
  HomeContractTasks(this._repo, this._userId) : super(const []);
  HomeContractTasks.signedOut() : this(null, null);

  final MyPageRepository? _repo;
  final int? _userId;
  final _completed = <String>{};
  Future<void>? _pending;

  Future<void> refresh() =>
      _pending ??= _load().whenComplete(() => _pending = null);

  void signed(String id) {
    _completed.add(id);
    state = state.where((task) => task.deposit || task.id != id).toList();
  }

  Future<void> _load() async {
    final repo = _repo;
    final userId = _userId;
    if (repo == null || userId == null || !mounted) return;
    final results = await Future.wait([
      _side(HomeTaskSource.sale, () async {
        final listings = await _pages<MyPageOrderInquiryRecord>(
          (page, limit) => repo.fetchOrderInquiryList(
            userId: userId,
            startPage: page,
            limit: limit,
          ),
          (row) => row.id,
        );
        return [
          for (final listing in listings)
            if (listing.memberId == userId &&
                listing.id?.trim().isNotEmpty == true)
              for (final record in listing.applyList.where(
                canSignSecondaryContract,
              ))
                HomeContractTask(
                  record,
                  source: HomeTaskSource.sale,
                  listingId: listing.id,
                  listingName: listing.projectName,
                ),
        ];
      }),
      _side(HomeTaskSource.purchase, () async {
        final purchases = await _pages<MyPageApplyRecord>(
          (page, limit) =>
              repo.fetchApplyList(marketType: 2, startPage: page, limit: limit),
          (row) => row.processId ?? row.contractId,
        );
        return [
          for (final record in purchases)
            if (record.processId?.trim().isNotEmpty == true &&
                canSignSecondaryContract(record))
              HomeContractTask(record, source: HomeTaskSource.purchase)
            else if (record.status == 2 &&
                !isSecondaryContractUnderReview(record) &&
                record.ecStatus != 3 &&
                record.processId?.trim().isNotEmpty == true)
              HomeContractTask(
                record,
                source: HomeTaskSource.purchase,
                deposit: true,
              ),
        ];
      }),
      _side(HomeTaskSource.fund, () async {
        final applications = await _pages<MyPageApplyRecord>(
          (page, limit) => repo.fetchApplyList(
            marketType: 1,
            statuses: const [2],
            startPage: page,
            limit: limit,
          ),
          (row) => row.processId,
        );
        return [
          for (final record in applications)
            if (record.status == 2 &&
                !isSecondaryApplication(record) &&
                record.processId?.trim().isNotEmpty == true)
              HomeContractTask(
                record,
                source: HomeTaskSource.fund,
                deposit: true,
              ),
        ];
      }),
    ]);
    if (!mounted) return;
    final unique = <(HomeTaskSource?, String), HomeContractTask>{};
    for (final task in results.expand((rows) => rows)) {
      if (!task.deposit && _completed.contains(task.id)) continue;
      final previous = unique[task.key];
      if (previous == null || previous.time < task.time) {
        unique[task.key] = task;
      }
    }
    state = unique.values.toList()
      ..sort((a, b) {
        final due = (a.deadline ?? '9999/12/31').compareTo(
          b.deadline ?? '9999/12/31',
        );
        if (due != 0) return due;
        final recent = b.time.compareTo(a.time);
        return recent == 0 ? a.id.compareTo(b.id) : recent;
      });
  }

  // Keep the last successful side if a single source fails.
  Future<List<HomeContractTask>> _side(
    HomeTaskSource source,
    Future<List<HomeContractTask>> Function() fetch,
  ) async {
    try {
      return await fetch();
    } catch (_) {
      return mounted
          ? state.where((task) => task.source == source).toList()
          : [];
    }
  }

  Future<List<T>> _pages<T>(
    Future<List<T>> Function(int, int) fetch,
    String? Function(T) key,
  ) async {
    const limit = 20;
    final result = <T>[];
    final seen = <String>{};
    for (var page = 1; mounted; page++) {
      final rows = await fetch(page, limit);
      result.addAll(rows);
      if (rows.length < limit) break;
      // Stop if a backend repeats a full page despite startPage.
      final before = seen.length;
      seen.addAll(rows.map(key).whereType<String>());
      if (seen.length == before && seen.isNotEmpty) break;
      if (seen.isEmpty && page > 1) break;
    }
    return result;
  }
}
