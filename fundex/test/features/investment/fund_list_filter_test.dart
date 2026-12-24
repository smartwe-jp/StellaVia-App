import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/investment/presentation/support/fund_list_filter.dart';

void main() {
  test(
    '20-01 filters match the status codes and keep other states under All',
    () {
      const statuses = [null, 0, 1, 2, 3, 4, 5, 7, 99];
      expect(
        FundListFilter.values
            .map((filter) => statuses.where(filter.matches).toList())
            .toList(),
        [
          statuses,
          [0],
          [1],
          [3],
          [4],
          [5],
        ],
      );
    },
  );
}
