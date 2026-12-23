import 'package:intl/intl.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';

enum MilesHistoryKind {
  earned,
  firstInvestEarn,
  firstIdentifyEarn,
  refunded,
  used,
  expired,
  other;

  static MilesHistoryKind of(HostMilesTransaction row) =>
      switch (row.bizType?.trim().toUpperCase()) {
        'EARN' || 'ISSUE' => earned,
        'EARN_FIRST_INVEST' => firstInvestEarn,
        'EARN_FIRST_IDENTIFY' => firstIdentifyEarn,
        'CONSUME' => used,
        'EXPIRE' => expired,
        'CANCEL_CONSUMED' => refunded,
        _ => other,
      };

  String label(AppLocalizations l) => switch (this) {
    earned => l.myPageMilesHistoryEarn,
    firstInvestEarn => l.myPageMilesHistoryFirstInvestEarn,
    firstIdentifyEarn => l.myPageMilesHistoryFirstIdentifyEarn,
    refunded => l.myPageMilesHistoryRefund,
    used => l.myPageMilesHistoryUse,
    expired => l.myPageMilesHistoryExpired,
    other => l.myPageMilesHistoryOther,
  };

  bool get isEarned =>
      this == earned || this == firstInvestEarn || this == firstIdentifyEarn;

  bool get isCredit => switch (this) {
    earned || firstInvestEarn || firstIdentifyEarn || refunded => true,
    _ => false,
  };

  String amount(num? value, String locale, String unit) {
    final formatter = NumberFormat.decimalPattern(locale);
    if (this == other) return '${formatter.format(value ?? 0)}$unit';
    final prefix = switch (this) {
      earned || firstInvestEarn || firstIdentifyEarn || refunded => '+',
      used || expired => '−',
      _ => '',
    };
    return '$prefix${formatter.format((value ?? 0).abs())}$unit';
  }
}

class MyPageMilesHistory {
  MyPageMilesHistory(HostMilesTransactionPage response, int page, int limit) {
    final rows =
        response.rows
            .where((row) => (row.createTime?.millisecondsSinceEpoch ?? 0) > 0)
            .toList()
          ..sort((a, b) => b.createTime!.compareTo(a.createTime!));
    for (final row in rows) {
      final month = DateFormat('yyyy.MM').format(row.createTime!.toLocal());
      groups.putIfAbsent(month, () => []).add(row);
    }
    final count = response.total;
    pages = count != null && count > 0
        ? (count / limit).ceil()
        : page + (response.rows.length >= limit ? 1 : 0);
  }
  final groups = <String, List<HostMilesTransaction>>{};
  late final int pages;
}

// Approval and crediting can happen at different times. Only report an actual
// registration credit, even when the server returns unfiltered history.
num? registrationBonusAmount(Iterable<HostMilesTransaction> rows) {
  for (final row in rows) {
    final amount = row.amount;
    if (MilesHistoryKind.of(row) == MilesHistoryKind.firstIdentifyEarn &&
        amount != null &&
        amount.isFinite &&
        amount > 0) {
      return amount;
    }
  }
  return null;
}
