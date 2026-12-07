import 'dart:convert';
import 'package:fundex/features/home/presentation/support/fund_campaign_web_actions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/domain/entities/home_simulation.dart';
import 'package:fundex/features/home/presentation/controllers/home_simulation_controller.dart';
import 'package:fundex/features/home/presentation/support/fund_simulation_terms.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';

void main() {
  test(
    'campaign passes actual overview values, does not require an ID or a detail lookup',
    () {
      const id = '470699310157004800';
      final json = jsonEncode({
        'id': id,
        'percent': 8,
        'months': 12,
        'capital': false,
      });
      for (final raw in [json, jsonEncode(json)]) {
        final snapshot = decodeCampaignSimulation(raw);
        final c = HomeSimulationController(
          HomeSimulationInput(fundTerms: snapshot),
        );
        c.setRate(55);
        c.setMonths(24);
        expect([c.state.effectivePercent, c.state.effectiveMonths], [8, 12]);
        c.dispose();
      }
      final missing = decodeCampaignSimulation(jsonEncode({'id': id}));
      expect([missing.annualPercent, missing.months], [null, null]);
      final partial = decodeCampaignSimulation(jsonEncode({'months': 42}));
      expect(partial.months, 42);
      expect(partial.annualPercent, isNull);
    },
  );

  test('SIT investment period 1年間 at 10% locks twelve months', () {
    for (final period in ['1年間', '１２ヶ月間', '１年０か月間']) {
      final project = FundProject(
        id: '470428184982716416',
        projectName: 'The Bunk House',
        investmentPeriod: period,
        expectedDistributionRatioMin: .1,
        expectedDistributionRatioMax: .1,
      );
      final terms = simulationTermsFor(project);
      expect(terms.months, 12);
      expect(terms.annualPercent, 10);
    }
  });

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
  test('annual range uses its lower bound', () {
    const p = FundProject(
      id: '2',
      projectName: 'Range',
      investmentPeriod: '約1年6か月',
      expectedDistributionRatioMin: .015,
      expectedDistributionRatioMax: .12,
    );
    expect(simulationTermsFor(p).annualPercent, 1.5);
    expect(simulationTermsFor(p).months, 18);
  });
  test(
    'only missing fund fields use editable defaults, including a failed lookup',
    () {
      for (final rate in [null, .08]) {
        for (final months in [null, '12ヶ月']) {
          final project = FundProject(
            id: '3',
            projectName: 'Test',
            expectedDistributionRatioMin: rate,
            investmentPeriod: months,
          );
          final controller = HomeSimulationController(
            HomeSimulationInput(
              fundTerms: simulationTermsFor(
                rate == null && months == null ? null : project,
              ),
            ),
          );
          expect(controller.state.effectivePercent, 8);
          expect(controller.state.effectiveMonths, 12);
          controller.setRate(55);
          controller.setMonths(18);
          expect(controller.state.effectivePercent, rate == null ? 5.5 : 8);
          expect(controller.state.effectiveMonths, months == null ? 18 : 12);
          expect(
            const CalculateHomeSimulation()(controller.state, []).termDividend,
            1000000 *
                (rate == null ? 55 : 80) *
                (months == null ? 18 : 12) ~/
                12000,
          );
          controller.dispose();
        }
      }
    },
  );
}
