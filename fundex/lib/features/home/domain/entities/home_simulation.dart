import '../../../host_miles/domain/entities/host_miles_models.dart';

enum SimulationDividendType { income, capital }

class FundSimulationTerms {
  const FundSimulationTerms(this.annualPercent, this.months, this.type);
  final double? annualPercent;
  final int? months;
  final SimulationDividendType type;
}

class HomeSimulationInput {
  const HomeSimulationInput({
    this.fundTerms,
    this.units = 100,
    this.annualRateTenths = 80,
    this.months = 12,
    this.type = SimulationDividendType.income,
  });
  final int units, annualRateTenths, months;
  final SimulationDividendType type;
  final FundSimulationTerms? fundTerms;
  double get effectivePercent =>
      fundTerms?.annualPercent ?? annualRateTenths / 10;
  int get effectiveMonths => fundTerms?.months ?? months;
  SimulationDividendType get effectiveType => fundTerms?.type ?? type;
  int get principal => units * 10000;
  HomeSimulationInput copyWith({
    int? units,
    int? annualRateTenths,
    int? months,
    SimulationDividendType? type,
  }) => HomeSimulationInput(
    fundTerms: fundTerms,
    units: units ?? this.units,
    annualRateTenths: annualRateTenths ?? this.annualRateTenths,
    months: months ?? this.months,
    type: type ?? this.type,
  );
}

class HomeSimulationResult {
  const HomeSimulationResult({
    required this.monthlyDividend,
    required this.termDividend,
    required this.totalReceived,
    required this.miles,
    required this.tierCode,
    required this.monthlyMiles,
    required this.monthlyPointRate,
  });
  final int monthlyDividend, termDividend, totalReceived;
  final int? miles, monthlyMiles;
  final num? monthlyPointRate;
  final String? tierCode;
}

/// Local, pretax simple-interest estimate, never a purchase or payout quote.
class CalculateHomeSimulation {
  const CalculateHomeSimulation();
  HomeSimulationResult call(
    HomeSimulationInput input,
    List<HostMilesTierRule> rules,
  ) {
    if (input.units < 1 ||
        input.units > 5000 ||
        input.annualRateTenths < 30 ||
        input.annualRateTenths > 100 ||
        input.months < 1 ||
        input.months > 36) {
      throw ArgumentError('Simulation inputs are outside supported ranges.');
    }
    return estimate(
      principal: input.principal,
      annualPercent: input.effectivePercent,
      months: input.effectiveMonths,
      rules: rules,
    );
  }

  // Application units are priced by the fund, independently of the simulator's slider.
  HomeSimulationResult estimate({
    required int principal,
    required double annualPercent,
    required int months,
    required List<HostMilesTierRule> rules,
  }) {
    final rateMicros = (annualPercent * 1000000).round();
    final candidates =
        rules.where((r) => r.minAum != null && r.minAum! <= principal).toList()
          ..sort((a, b) => b.minAum!.compareTo(a.minAum!));
    final tier = candidates.isEmpty ? null : candidates.first;
    // Web reference: choose the highest reached minAum; rates use the API
    // decimal monthly contract. Missing API data must not create sample rewards.
    final rawRate = tier?.pointRate;
    final rate = rawRate != null && rawRate.isFinite && rawRate >= 0
        ? rawRate
        : null;
    final miles = rate == null
        ? null
        : (principal * rate * months + 1e-8).floor();
    final term = principal * rateMicros * months ~/ 1200000000;
    return HomeSimulationResult(
      monthlyDividend: principal * rateMicros ~/ 1200000000,
      termDividend: term,
      totalReceived: principal + term,
      miles: miles,
      tierCode: tier?.tierCode,
      monthlyMiles: rate == null ? null : (principal * rate + 1e-8).floor(),
      monthlyPointRate: rate,
    );
  }
}
