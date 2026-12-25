import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../../support/fund_lottery_apply_models.dart';
import '../../widgets/application_document_list.dart';
import '../../widgets/fund_application_layout.dart';

class FundApplicationSuccess extends StatelessWidget {
  const FundApplicationSuccess({
    super.key,
    required this.firstCome,
    required this.documents,
    required this.onOpen,
    required this.onManage,
    required this.onHome,
  });
  final bool firstCome;
  final List<ApplicationDocument> documents;
  final ValueChanged<ApplicationDocument> onOpen;
  final VoidCallback onManage, onHome;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n, t = context.appTextTheme, c = context.appColors;
    return FundApplicationLayout(
      action: l.fundApplyManage,
      onPressed: onManage,
      secondary: l.personalReceivedHome,
      onSecondary: onHome,
      children: [
        const SizedBox(height: 16),
        Center(
          child: CircleAvatar(
            radius: 36,
            backgroundColor: c.primarySubtle,
            child: Icon(Icons.check_rounded, color: c.primary, size: 36),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l.fundApplySuccess,
          textAlign: TextAlign.center,
          style: t.pageTitle.copyWith(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          firstCome ? l.fundApplyFirstSuccess : l.fundApplySuccessBody,
          textAlign: TextAlign.center,
          style: t.bodyMuted.copyWith(height: 1.6),
        ),
        const SizedBox(height: 24),
        if (documents.isNotEmpty)
          ApplicationDocumentList(documents: documents, onOpen: onOpen),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: c.primarySubtle,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            spacing: 10,
            children: [
              Icon(Icons.star_border_rounded, color: c.primary),
              Expanded(
                child: Text(
                  l.fundApplyReward,
                  style: t.bodyStrong.copyWith(color: c.primary, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
