import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/settings_contract_document_models.dart';
import '../support/settings_contract_text_styles.dart';
import 'settings_contract_file_tile.dart';

class SettingsContractDocumentSection extends StatelessWidget {
  const SettingsContractDocumentSection({
    super.key,
    required this.document,
    required this.onOpenPdf,
  });

  final SettingsContractDocument document;
  final ValueChanged<SettingsContractPdfFile> onOpenPdf;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    final availableFiles = document.files
        .where((SettingsContractPdfFile file) => file.hasUrl)
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          document.description,
          style: appText.cardTitle.copyWith(color: colors.textPrimary),
        ),
        const SizedBox(height: 8),
        if (availableFiles.isEmpty)
          FundDetailContentCard(
            child: Text(
              context.l10n.settingsContractDetailNoPdfAvailable,
              style: SettingsContractTextStyles.description(
                context,
              ).copyWith(color: colors.textSecondary),
            ),
          )
        else
          for (final entry in availableFiles.asMap().entries)
            Padding(
              padding: EdgeInsets.only(
                bottom: entry.key == availableFiles.length - 1 ? 0 : 8,
              ),
              child: SettingsContractFileTile(
                title: _resolveItemTitle(document, entry.value, entry.key),
                subtitle: _resolveItemSubtitle(context, entry.value),
                onTap: () => onOpenPdf(entry.value),
              ),
            ),
      ],
    );
  }

  String _resolveItemTitle(
    SettingsContractDocument document,
    SettingsContractPdfFile file,
    int index,
  ) {
    final rawName = (file.name ?? '').trim();
    final normalizedName = rawName.replaceAll('?', '').trim();
    if (normalizedName.isNotEmpty) {
      return rawName;
    }
    if (document.files
            .where((SettingsContractPdfFile item) => item.hasUrl)
            .length <=
        1) {
      return document.description;
    }
    return '${document.description} ${index + 1}';
  }

  String _resolveItemSubtitle(
    BuildContext context,
    SettingsContractPdfFile file,
  ) {
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final timestamp = file.createTimeDateTime;
    if (timestamp == null) {
      return context.l10n.pdfViewerPageTitle;
    }
    final formatter = DateFormat('yyyy.MM.dd HH:mm', localeTag);
    return formatter.format(timestamp);
  }
}

class SettingsContractApplicationSection extends StatelessWidget {
  const SettingsContractApplicationSection({
    super.key,
    required this.application,
    required this.onOpenPdf,
  });
  final SettingsContractApplication application;
  final void Function(SettingsContractDocument, SettingsContractPdfFile)
  onOpenPdf;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final status = application.status;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${l.lotteryApplyApplicationNumberLabel} ${application.processId?.isNotEmpty == true ? application.processId : '—'}',
          style: context.appTextTheme.sectionTitle,
        ),
        Text(l.settingsContractApplicationStatus('s$status')),
        for (final document in application.documents)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: SettingsContractDocumentSection(
              document: document,
              onOpenPdf: (file) => onOpenPdf(document, file),
            ),
          ),
      ],
    );
  }
}
