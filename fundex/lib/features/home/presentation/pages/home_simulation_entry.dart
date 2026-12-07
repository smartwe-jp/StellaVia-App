import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/home_simulation.dart';
import '../controllers/home_simulation_controller.dart';
import 'home_simulation_page.dart';

class HomeSimulationEntry extends StatelessWidget {
  const HomeSimulationEntry({super.key, this.campaignTerms});
  final FundSimulationTerms? campaignTerms;

  @override
  Widget build(BuildContext context) => ProviderScope(
    overrides: [
      homeSimulationInputProvider.overrideWith(
        (ref) => HomeSimulationController(
          HomeSimulationInput(fundTerms: campaignTerms),
        ),
      ),
    ],
    child: const HomeSimulationPage(),
  );
}
