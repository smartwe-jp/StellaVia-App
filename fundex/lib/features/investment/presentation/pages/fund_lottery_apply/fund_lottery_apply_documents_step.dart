import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../../support/fund_lottery_apply_models.dart';
import '../../widgets/fund_application_layout.dart';
import '../../widgets/application_document_list.dart';

class FundLotteryApplyDocumentsStep extends StatelessWidget {
  const FundLotteryApplyDocumentsStep({
    super.key,
    required this.documents,
    required this.confirmed,
    required this.onOpen,
    required this.agreed,
    required this.onAgreement,
    required this.onNext,
  });
  final List<ApplicationDocument> documents;
  final Set<ApplicationDocument> confirmed;
  final ValueChanged<ApplicationDocument> onOpen;
  final bool agreed;
  final ValueChanged<bool>? onAgreement;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, t = context.appTextTheme;
    return FundApplicationLayout(
      action: l.fundApplyToUnits,
      onPressed: onNext,
      children: [
        ApplicationHeading(l.fundApplyDocsTag, l.fundApplyReadTitle),
        if (documents.isNotEmpty)
          Text(l.fundApplyReadBody, style: t.bodyMuted.copyWith(height: 1.65)),
        const SizedBox(height: 14),
        if (documents.isEmpty)
          Text(l.settingsContractListEmptyState, style: t.bodyMuted)
        else
          ApplicationDocumentList(
            documents: documents,
            onOpen: onOpen,
            confirmed: confirmed,
          ),
        const SizedBox(height: 16),
        ApplicationPanel(
          muted: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.fundApplyRisk, style: t.bodyStrong),
              const SizedBox(height: 6),
              Text(
                l.fundApplyRiskBody,
                style: t.caption.copyWith(
                  color: context.appColors.textSecondary,
                  height: 1.65,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(
            documents.isEmpty ? l.fundApplyRiskConsent : l.fundApplyAgree,
            style: t.body,
          ),
          value: agreed,
          onChanged: onAgreement == null
              ? null
              : (v) => onAgreement!(v == true),
        ),
      ],
    );
  }
}
