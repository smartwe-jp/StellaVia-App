import '../../../investment/domain/entities/fund_project.dart';
import '../../domain/entities/home_simulation.dart';

FundSimulationTerms simulationTermsFor(FundProject? project) {
  if (project == null) {
    return const FundSimulationTerms(null, null, SimulationDividendType.income);
  }
  final investor = project.investorTypes
      .where((item) => item.isOpen == true)
      .firstOrNull;
  final fixed = switch (investor?.earningsType) {
    'FIXED' || 'FIXED_FLOATING' => investor?.earningsRadio,
    _ => investor?.investorType == 'BORROWING' ? investor?.interestRadio : null,
  };
  final rate =
      fixed ??
      project.expectedDistributionRatioMin ??
      project.expectedDistributionRatioMax;
  final period = (project.investmentPeriod ?? '')
      .replaceAllMapped(
        RegExp('[０-９]'),
        (m) => String.fromCharCode(m[0]!.codeUnitAt(0) - 0xfee0),
      )
      .replaceAll(RegExp(r'\s'), '');
  final match = RegExp(
    r'^(?:約)?(?:(\d+)年)?(?:(\d+)(?:[ヶケヵかカ箇个個]?月|months?)?)?間?$',
    caseSensitive: false,
  ).firstMatch(period);
  final months =
      (int.tryParse(match?.group(1) ?? '') ?? 0) * 12 +
      (int.tryParse(match?.group(2) ?? '') ?? 0);
  return FundSimulationTerms(
    rate == null || !rate.isFinite || rate < 0
        ? null
        : rate <= 1
        ? rate * 100
        : rate,
    months > 0 ? months : null,
    project.gainType == 'CAPITAL_GAIN'
        ? SimulationDividendType.capital
        : SimulationDividendType.income,
  );
}
