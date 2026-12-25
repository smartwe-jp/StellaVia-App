import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/l10n/app_localizations.dart';
import 'package:fundex/preview/fund_application_preview.dart';

void main() {
  for (final page in ['20-04', '20-05', '20-06', '20-07']) {
    testWidgets('$page opens directly and stays inside preview', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(FundApplicationPreview(page: page));
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(Scaffold)));
      Future<void> tap(String label) async {
        final finder = find.text(label);
        await tester.ensureVisible(finder);
        await tester.pumpAndSettle();
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      if (page == '20-04') {
        expect(
          tester.widget<Checkbox>(find.byType(Checkbox)).onChanged,
          isNull,
        );
        for (final title in ['契約成立前書面', '電子取引に係る重要事項説明書', '契約成立時書面']) {
          await tap(title);
          await tap(l.fundApplyReviewed);
        }
        await tester.ensureVisible(find.byType(Checkbox));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(Checkbox));
        await tester.pumpAndSettle();
        await tap(l.fundApplyToUnits);
      }
      if (page == '20-04' || page == '20-05') {
        await tap('50口');
        expect(
          tester.widget<TextField>(find.byType(TextField)).controller!.text,
          '50',
        );
        await tap(l.fundApplyToReview);
      }
      if (page != '20-07') await tap(l.fundApplySubmit);
      expect(find.text(l.fundApplySuccess), findsOneWidget);
      await tap(page == '20-07' ? l.personalReceivedHome : l.fundApplyManage);
      expect(find.text(l.fundApplyPreviewHint), findsOneWidget);
      await tap('20-04  ${l.fundApplyDocs}');
      expect(find.text(l.fundApplyUnread), findsNWidgets(3));
    });
  }
}
