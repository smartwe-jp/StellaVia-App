import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/push/app_push_runtime_provider.dart';
import '../../../investment/presentation/support/secondary_market_status.dart';
import '../../../member_profile/domain/entities/mypage_models.dart';
import '../../../member_profile/domain/repositories/mypage_repository.dart';
import '../../../member_profile/presentation/providers/mypage_membership_providers.dart';
import '../../../member_profile/presentation/providers/mypage_providers.dart';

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
      final events = ref
          .watch(appPushRuntimeProvider)
          .notificationEvents
          .listen((_) => unawaited(tasks.refresh()));
      ref.onDispose(events.cancel);
      unawaited(tasks.refresh());
      return tasks;
    });

class HomeContractTask {
  HomeContractTask(this.record, {required this.sale, String? listingName})
    : name = record.projectName.trim().isEmpty
          ? listingName?.trim() ?? ''
          : record.projectName.trim(),
      time =
          DateTime.tryParse(record.applyTime ?? '')?.millisecondsSinceEpoch ??
          0;

  final MyPageApplyRecord record;
  final bool sale;
  final String name;
  final int time;
  String get id => record.contractId!.trim();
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
    state = state.where((task) => task.id != id).toList();
  }

  Future<void> _load() async {
    final repo = _repo;
    final userId = _userId;
    if (repo == null || userId == null || !mounted) return;
    final results = await Future.wait([
      _side(true, () async {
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
            if (listing.memberId == userId)
              for (final record in listing.applyList.where(
                canSignSecondaryContract,
              ))
                HomeContractTask(
                  record,
                  sale: true,
                  listingName: listing.projectName,
                ),
        ];
      }),
      _side(false, () async {
        final purchases = await _pages<MyPageApplyRecord>(
          (page, limit) =>
              repo.fetchApplyList(marketType: 2, startPage: page, limit: limit),
          (row) => row.processId ?? row.contractId,
        );
        return [
          for (final record in purchases.where(canSignSecondaryContract))
            HomeContractTask(record, sale: false),
        ];
      }),
    ]);
    if (!mounted) return;
    final unique = <String, HomeContractTask>{};
    for (final task in results.expand((rows) => rows)) {
      if (_completed.contains(task.id)) continue;
      final previous = unique[task.id];
      if (previous == null || previous.time < task.time) {
        unique[task.id] = task;
      }
    }
    state = unique.values.toList()
      ..sort((a, b) {
        final recent = b.time.compareTo(a.time);
        return recent == 0 ? a.id.compareTo(b.id) : recent;
      });
  }

  // Keep the last successful side if only one history request fails.
  Future<List<HomeContractTask>> _side(
    bool sale,
    Future<List<HomeContractTask>> Function() fetch,
  ) async {
    try {
      return await fetch();
    } catch (_) {
      return mounted ? state.where((task) => task.sale == sale).toList() : [];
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
