import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/domain/entities/home_simulation.dart';
import 'package:fundex/features/home/presentation/controllers/home_simulation_controller.dart';
import 'package:fundex/features/home/presentation/support/fund_simulation_terms.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';

void main() {
  test('home opens with editable defaults, independent of a locked fund', () {
    final home = HomeSimulationController();
    expect(
      [
        home.state.units,
        home.state.effectivePercent,
        home.state.effectiveMonths,
      ],
      [100, 8, 12],
    );
    home.setRate(55);
    home.setMonths(8);
    expect([home.state.effectivePercent, home.state.effectiveMonths], [5.5, 8]);
    const project = FundProject(
      id: '1',
      projectName: 'Fund',
      gainType: 'CAPITAL_GAIN',
      investmentPeriod: '４２ヶ月',
      expectedDistributionRatioMin: .02,
      investorTypes: [
        FundProjectInvestorType(
          isOpen: true,
          earningsType: 'FIXED',
          earningsRadio: .1275,
        ),
      ],
    );
    final fund = HomeSimulationController(
      HomeSimulationInput(fundTerms: simulationTermsFor(project)),
    );
    fund.setUnits(200);
    fund.setRate(40);
    fund.setMonths(1);
    fund.setType(SimulationDividendType.income);
    expect(fund.state.effectivePercent, 12.75);
    expect(fund.state.effectiveMonths, 42);
    expect(fund.state.effectiveType, SimulationDividendType.capital);
    final result = const CalculateHomeSimulation()(fund.state, []);
    expect(result.termDividend, 892500);
    expect(result.totalReceived, 2892500);
    expect(home.state.units, 100);
  });
  test(
    'annual range uses its lower bound and incomplete terms stay unavailable',
    () {
      const p = FundProject(
        id: '2',
        projectName: 'Range',
        investmentPeriod: '約1年6か月',
        expectedDistributionRatioMin: .015,
        expectedDistributionRatioMax: .12,
      );
      expect(simulationTermsFor(p)?.annualPercent, 1.5);
      expect(simulationTermsFor(p)?.months, 18);
      expect(
        simulationTermsFor(const FundProject(id: '3', projectName: 'Missing')),
        isNull,
      );
    },
  );
}
