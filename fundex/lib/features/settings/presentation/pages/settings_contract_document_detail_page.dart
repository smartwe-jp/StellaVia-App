import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/settings_content_providers.dart';
import '../providers/settings_contract_documents_providers.dart';
import '../support/settings_contract_default_documents.dart';
import '../support/settings_contract_document_models.dart';
import '../support/settings_contract_text_styles.dart';
import '../support/settings_operating_company_content.dart';
import '../widgets/settings_contract_document_section.dart';

class SettingsContractDocumentDetailPage extends ConsumerWidget {
  const SettingsContractDocumentDetailPage({
    super.key,
    required this.projectKey,
    this.initialProject,
  });

  final String projectKey;
  final SettingsContractProject? initialProject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    final l10n = context.l10n;
    final isDefaultProject = projectKey == settingsContractDefaultProjectId;
    final projectAsync = isDefaultProject
        ? ref
              .watch(
                settingsOperatingCompanyContentProvider(
                  Localizations.localeOf(context).toLanguageTag(),
                ),
              )
              .whenData<SettingsContractProject?>((
                SettingsOperatingCompanyContent content,
              ) {
                return buildSettingsContractDefaultDocumentsProject(
                  projectName: l10n.settingsOperatingCompanyTitle,
                  operatingCompanyContent: content,
                );
              })
        : ref.watch(settingsContractProjectProvider(projectKey));
    final project = projectAsync.asData?.value ?? initialProject;

    return Scaffold(
      appBar: AppNavigationBar(
        title: l10n.settingsContractDetailTitle,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          onTap: () => context.pop(),
        ),
      ),
      body: Builder(
        builder: (BuildContext context) {
          if (project == null && projectAsync.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (project == null && projectAsync.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  l10n.uiErrorRequestFailed,
                  textAlign: TextAlign.center,
                  style: appText.body.copyWith(color: colors.textSecondary),
                ),
              ),
            );
          }
          if (project == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  l10n.settingsContractDetailMissingProject,
                  textAlign: TextAlign.center,
                  style: appText.body.copyWith(color: colors.textSecondary),
                ),
              ),
            );
          }

          Widget sectionHeading(String label) => Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            child: Text(
              label,
              style: appText.cardTitle.copyWith(color: colors.textPrimary),
            ),
          );

          Widget fileSection(
            SettingsContractDocument document, [
            SettingsContractApplication? application,
          ]) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: SettingsContractDocumentSection(
              document: document,
              application: application,
              onOpenPdf: (file) => _openPdf(
                context,
                title: _resolvePdfTitle(document, file),
                url: file.url!,
              ),
            ),
          );

          final commonDocuments = project.documents.where(
            (doc) => !doc.isPeriodicReport,
          );
          final reports = project.documents.where(
            (doc) => doc.isPeriodicReport,
          );
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            children: <Widget>[
              _ProjectHeaderCard(project: project),
              const SizedBox(height: 22),
              Text(
                l10n.settingsContractDetailRelatedFilesTitle,
                style: SettingsContractTextStyles.sectionTitle(
                  context,
                ).copyWith(color: colors.textPrimary),
              ),
              const SizedBox(height: 12),
              if (project.documents.isEmpty && project.applications.isEmpty)
                FundDetailContentCard(
                  child: Text(
                    l10n.settingsContractDetailNoPdfAvailable,
                    style: SettingsContractTextStyles.description(
                      context,
                    ).copyWith(color: colors.textSecondary),
                  ),
                ),
              if (commonDocuments.isNotEmpty) ...[
                sectionHeading(l10n.settingsContractProjectFilesTitle),
                for (final document in commonDocuments) fileSection(document),
              ],
              if (project.applications.isNotEmpty) ...[
                sectionHeading(l10n.settingsContractApplicationFilesTitle),
                for (final application in project.applications)
                  for (final document in application.documents)
                    fileSection(document, application),
              ],
              for (final report in reports) ...[
                sectionHeading(report.description),
                fileSection(report),
              ],
            ],
          );
        },
      ),
    );
  }

  Future<void> _openPdf(
    BuildContext context, {
    required String title,
    required String url,
  }) {
    final l10n = context.l10n;
    return openAppPdfViewer(
      context,
      url: url,
      title: title,
      texts: AppPdfViewerTexts(
        pageTitle: title,
        openExternalTooltip: l10n.pdfViewerOpenExternalTooltip,
        openExternalLabel: l10n.pdfViewerOpenExternalLabel,
        loadingLabel: l10n.pdfViewerLoadingLabel,
        loadFailedLabel: l10n.pdfViewerLoadFailedLabel,
        retryLabel: l10n.imageViewerRetryLabel,
        invalidUrlNotice: l10n.pdfViewerInvalidUrlNotice,
        openExternalFailedNotice: l10n.pdfViewerOpenExternalFailedNotice,
      ),
    );
  }

  String _resolvePdfTitle(
    SettingsContractDocument document,
    SettingsContractPdfFile file,
  ) {
    final rawName = (file.name ?? '').trim();
    final normalizedName = rawName.replaceAll('?', '').trim();
    if (normalizedName.isNotEmpty) {
      return rawName;
    }
    return document.description;
  }
}

class _ProjectHeaderCard extends StatelessWidget {
  const _ProjectHeaderCard({required this.project});

  final SettingsContractProject project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(UiTokens.radius20),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
        child: Text(
          project.projectName,
          style: SettingsContractTextStyles.projectTitle(
            context,
          ).copyWith(color: colors.textPrimary, height: 1.25),
        ),
      ),
    );
  }
}
