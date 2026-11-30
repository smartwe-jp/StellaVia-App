import '../../../../l10n/app_localizations.dart';

String hotelListRegion(AppLocalizations l, String area, String address) {
  final region = switch (area.trim().toLowerCase()) {
    'kyoto' => l.hotelAreaKyoto,
    'osaka' => l.hotelAreaOsaka,
    'nagano' => l.hotelAreaHakuba,
    _ => area.trim(),
  };
  // These addresses may start with a postal code and prefecture.
  final cityWard = RegExp(r'(京都|大阪)市\s*([一-龯々ヶケ]+?区)').firstMatch(address);
  if (cityWard == null) return region;
  final city = cityWard[1] == '京都' ? l.hotelAreaKyoto : l.hotelAreaOsaka;
  return '$city・${cityWard[2]}';
}
