import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../support/fund_lottery_apply_models.dart';
import 'fund_application_layout.dart';

class ApplicationDocumentList extends StatelessWidget {
  const ApplicationDocumentList({
    super.key,
    required this.documents,
    required this.onOpen,
    this.confirmed,
  });
  final List<ApplicationDocument> documents;
  final ValueChanged<ApplicationDocument> onOpen;
  final Set<ApplicationDocument>? confirmed;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, c = context.appColors, t = context.appTextTheme;
    Widget status(bool read) => DecoratedBox(
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: read ? c.primarySubtle : c.background,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          read ? l.fundApplyRead : l.fundApplyUnread,
          style: t.caption.copyWith(
            color: read ? c.primary : c.textSecondary,
            fontSize: 11,
          ),
        ),
      ),
    );
    return ApplicationPanel(
      padding: 0,
      child: Column(
        children: [
          for (final (index, doc) in documents.indexed) ...[
            if (index > 0)
              Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
                color: c.borderSoft,
              ),
            InkWell(
              onTap: () => onOpen(doc),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 50),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      if (confirmed != null)
                        Icon(
                          Icons.description_outlined,
                          color: c.primary,
                          size: 20,
                        ),
                      Expanded(
                        child: Text(
                          doc.title,
                          style: confirmed != null
                              ? t.bodyStrong.copyWith(fontSize: 13)
                              : t.body,
                        ),
                      ),
                      if (confirmed != null)
                        status(confirmed!.contains(doc))
                      else
                        Icon(
                          Icons.chevron_right,
                          color: c.textSecondary,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
