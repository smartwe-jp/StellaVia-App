import '../../domain/entities/fund_project.dart';

typedef ApplicationDocument = ({
  String title,
  String url,
  int? type,
  String? version,
});

List<ApplicationDocument> applicationDocuments(
  FundProject project,
  String Function(int) fallback,
) {
  final result = <ApplicationDocument>[];
  for (final group in project.pdfDocuments) {
    final links = group.urls
        .where((e) => e.url?.trim().isNotEmpty == true)
        .toList();
    for (final item in links) {
      final description = group.description?.trim() ?? '';
      final name = item.name?.trim() ?? '';
      result.add((
        title: links.length == 1 && description.isNotEmpty
            ? description
            : name.isNotEmpty
            ? name
            : fallback(result.length + 1),
        url: item.url!.trim(),
        type: group.type,
        version: item.createTime,
      ));
    }
  }
  return result;
}

// Contract execution documents (type 3) belong to the later contract stage.
List<ApplicationDocument> applicationReceiptDocuments(
  List<ApplicationDocument> documents,
) => documents.where((d) => d.type == 1 || d.type == 2).toList(growable: false);

class FundLotteryApplyFlowSeed {
  const FundLotteryApplyFlowSeed({this.units, this.amount, this.processId});

  final int? units;
  final int? amount;
  final String? processId;
}

class FundLotterySummaryRow {
  const FundLotterySummaryRow({required this.label, required this.value});

  final String label;
  final String value;
}

class FundLotteryDepositRow {
  const FundLotteryDepositRow({
    required this.label,
    required this.value,
    this.copyable = false,
    this.copyValue,
    this.includeInFullCopy = true,
  });

  final String label;
  final String value;
  final bool copyable;
  final String? copyValue;
  final bool includeInFullCopy;

  String get effectiveCopyValue {
    if (copyValue != null) {
      return copyValue!.trim();
    }
    return value;
  }
}
