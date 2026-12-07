import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/home_simulation.dart';

class HomeSimulationController extends StateNotifier<HomeSimulationInput> {
  HomeSimulationController([super.initial = const HomeSimulationInput()]);
  void setUnits(double value) =>
      state = state.copyWith(units: value.round().clamp(1, 5000));
  void setRate(double value) {
    if (state.fundTerms?.annualPercent != null) return;
    state = state.copyWith(annualRateTenths: value.round().clamp(30, 100));
  }

  void setMonths(double value) {
    if (state.fundTerms?.months != null) return;
    state = state.copyWith(months: value.round().clamp(1, 36));
  }

  void setType(SimulationDividendType value) {
    if (state.fundTerms == null) state = state.copyWith(type: value);
  }
}

final homeSimulationInputProvider =
    StateNotifierProvider.autoDispose<
      HomeSimulationController,
      HomeSimulationInput
    >((ref) => HomeSimulationController());
final homeSimulationCalculatorProvider = Provider<CalculateHomeSimulation>(
  (ref) => const CalculateHomeSimulation(),
);
