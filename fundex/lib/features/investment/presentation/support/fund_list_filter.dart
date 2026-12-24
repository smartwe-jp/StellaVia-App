import '../../../../l10n/app_localizations.dart';

enum FundListFilter {
  all(null),
  upcoming(0),
  open(1),
  closed(3),
  operating(4),
  ended(5);

  const FundListFilter(this.status);
  final int? status;

  bool matches(int? projectStatus) => status == null || status == projectStatus;

  String label(AppLocalizations l) => switch (this) {
    all => l.fundListFilterAll,
    upcoming => l.fundListFilterUpcoming,
    open => l.fundListFilterOpen,
    closed => l.fundListFilterClosed,
    operating => l.fundListFilterOperating,
    ended => l.fundListFilterOperatingEnded,
  };
}
