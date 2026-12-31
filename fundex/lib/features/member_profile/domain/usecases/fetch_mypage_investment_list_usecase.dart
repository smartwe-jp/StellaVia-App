import '../entities/mypage_models.dart';
import '../repositories/mypage_repository.dart';

class FetchMyPageInvestmentListUseCase {
  const FetchMyPageInvestmentListUseCase(this._repository);

  final MyPageRepository _repository;

  Future<List<MyPageInvestmentRecord>> call({
    int? projectStatus,
    int startPage = 1,
    int limit = 20,
  }) {
    return _repository.fetchInvestmentList(
      startPage: startPage,
      limit: limit,
      projectStatus: projectStatus,
    );
  }

  Future<MyPageInvestmentRecord?> findOperatingHolding(
    SecondaryMarketHolding holding,
  ) async {
    const limit = 20;
    final seen = <String>{};
    for (var page = 1; ; page++) {
      final rows = await call(projectStatus: 4, startPage: page, limit: limit);
      final count = seen.length;
      for (final row in rows) {
        if (row.projectId == holding.projectId &&
            row.processId == holding.processId) {
          return row;
        }
        seen.add('${row.projectId}/${row.processId}');
      }
      if (rows.length < limit || seen.length == count) return null;
    }
  }
}
