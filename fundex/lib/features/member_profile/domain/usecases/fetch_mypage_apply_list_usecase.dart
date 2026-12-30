import '../entities/mypage_models.dart';
import '../repositories/mypage_repository.dart';

class FetchMyPageApplyListUseCase {
  const FetchMyPageApplyListUseCase(this._repository);

  final MyPageRepository _repository;

  Future<List<MyPageApplyRecord>> call({
    int? startPage,
    int? limit,
    List<int>? statuses,
    int? marketType,
    String? processId,
  }) {
    return _repository.fetchApplyList(
      startPage: startPage,
      limit: limit,
      statuses: statuses,
      marketType: marketType,
      processId: processId,
    );
  }

  Future<MyPageApplyRecord?> findByProcessId(
    String processId, {
    int? marketType,
  }) async {
    final id = processId.trim();
    if (id.isEmpty) return null;
    const limit = 20;
    final direct = await call(
      startPage: 1,
      limit: limit,
      marketType: marketType,
      processId: id,
    );
    for (final row in direct) {
      if (row.processId?.trim() == id) return row;
    }

    // Older deployments may ignore processId. Repeat the originating list query.
    final seen = <String>{};
    for (var page = 1; ; page++) {
      final rows = await call(
        startPage: page,
        limit: limit,
        marketType: marketType,
        statuses: marketType == 1 ? const [2] : null,
      );
      final before = seen.length;
      for (final row in rows) {
        final key = row.processId?.trim();
        if (key == id) return row;
        if (key != null && key.isNotEmpty) seen.add(key);
      }
      // A filtered page can be short even when more records exist.
      if (seen.length == before) return null;
    }
  }
}
