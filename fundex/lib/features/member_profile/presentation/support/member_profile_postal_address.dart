import '../../domain/entities/member_profile_region.dart';

({String prefecture, String cityAddress}) resolveMemberProfilePostalAddress(
  List<MemberProfileRegion> rows,
) {
  final String resolvedPrefecture = rows
      .where((MemberProfileRegion row) => row.regionType == 0)
      .map((MemberProfileRegion row) => row.displayName)
      .firstWhere((String value) => value.trim().isNotEmpty, orElse: () => '')
      .trim();

  final String resolvedCityAddress = rows
      .where(
        (MemberProfileRegion row) => row.regionType == 1 || row.regionType == 2,
      )
      .map((MemberProfileRegion row) => row.displayName.trim())
      .where((String value) => value.isNotEmpty)
      .join(' ')
      .trim();

  return (prefecture: resolvedPrefecture, cityAddress: resolvedCityAddress);
}

// Keep the optional second line in the local draft only. The API receives
// the existing single-line address. Never guess a split from ordinary spaces.
String personalAddressDraft(String street, String building) =>
    building.trim().isEmpty
    ? street.trim()
    : [street.trim(), building.trim()].join('\n');

({String street, String building})? splitPersonalAddressDraft(String value) {
  final boundary = value.lastIndexOf('\n');
  if (boundary < 0) return null;
  return (
    street: value.substring(0, boundary).trim(),
    building: value.substring(boundary + 1).trim(),
  );
}
