import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/fund_project.dart';
import '../support/fund_project_detail_view_data.dart';

class FundProjectDetailActionBar extends StatelessWidget {
  const FundProjectDetailActionBar({
    super.key,
    required this.project,
    required this.onApply,
    required this.onSimulate,
  });

  final FundProject project;
  final VoidCallback onApply;
  final VoidCallback onSimulate;

  @override
  Widget build(BuildContext context) {
    final showActions = isFundDetailActionEnabled(project);
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: resolveFundDetailActionLabel(context, project),
              onPressed: switch (project.projectStatus) {
                0 => () => AppDialogs.showAdaptiveAlert<void>(
                  context: context,
                  title: context.l10n.fundListStatusUpcoming,
                  message: fundDetailWaitNotice(context, project),
                  actions: [AppDialogAction(label: context.l10n.commonClose)],
                ),
                1 => onApply,
                _ => null,
              },
            ),
          ),
          if (showActions) ...[
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                variant: AppButtonVariant.secondary,
                label: context.l10n.fundDetailDemoAction,
                onPressed: onSimulate,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
