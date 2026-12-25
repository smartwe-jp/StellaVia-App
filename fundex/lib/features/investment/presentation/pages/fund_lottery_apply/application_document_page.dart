import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../../../data/datasources/application_document_loader.dart';
import '../../support/fund_lottery_apply_models.dart';

class ApplicationDocumentPage extends StatefulWidget {
  const ApplicationDocumentPage({
    super.key,
    required this.document,
    required this.review,
  });
  final ApplicationDocument document;
  final bool review;
  @override
  State<ApplicationDocumentPage> createState() =>
      _ApplicationDocumentPageState();
}

class _ApplicationDocumentPageState extends State<ApplicationDocumentPage> {
  bool loaded = false;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppNavigationBar.standardBack(
        context,
        title: widget.document.title,
        onBack: () => Navigator.pop(context),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: AppMemoryPdfView(
                load: () => loadApplicationDocument(widget.document.url),
                errorLabel: l.pdfViewerLoadFailedLabel,
                retryLabel: l.commonRetry,
                onLoaded: () {
                  if (mounted) setState(() => loaded = true);
                },
              ),
            ),
            if (widget.review)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: AppButton(
                  label: l.fundApplyReviewed,
                  onPressed: loaded ? () => Navigator.pop(context, true) : null,
                  style: FilledButton.styleFrom(shape: const StadiumBorder()),
                  minHeight: 54,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
