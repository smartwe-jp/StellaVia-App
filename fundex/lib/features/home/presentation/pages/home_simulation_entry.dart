import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../investment/presentation/providers/fund_project_providers.dart';
import '../../domain/entities/home_simulation.dart';
import '../controllers/home_simulation_controller.dart';
import '../support/fund_simulation_terms.dart';
import 'home_simulation_page.dart';

class HomeSimulationEntry extends ConsumerWidget {
  const HomeSimulationEntry({super.key, this.projectId});
  final String? projectId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = projectId;
    if (id == null) return _calculator(null);
    if (id.isEmpty) return _calculator(simulationTermsFor(null));
    final detail = ref.watch(fundProjectDetailProvider(id));
    final project = detail.valueOrNull;
    if (project != null || !detail.isLoading) {
      return _calculator(simulationTermsFor(project));
    }
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.simTitle)),
      body: const Center(child: AppLoadingIndicator()),
    );
  }

  Widget _calculator(FundSimulationTerms? terms) => ProviderScope(
    overrides: [
      homeSimulationInputProvider.overrideWith(
        (ref) =>
            HomeSimulationController(HomeSimulationInput(fundTerms: terms)),
      ),
    ],
    child: const HomeSimulationPage(),
  );
}
