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
    final detail = ref.watch(fundProjectDetailProvider(id));
    final project = detail.valueOrNull;
    final terms = project == null ? null : simulationTermsFor(project);
    if (terms != null) return _calculator(terms);
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.simTitle)),
      body: Center(
        child: detail.isLoading
            ? const AppLoadingIndicator()
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.simFundTermsUnavailable),
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(fundProjectDetailProvider(id)),
                    child: Text(l.commonRetry),
                  ),
                ],
              ),
      ),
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
