import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_test/flutter_test.dart';

class _PdfController extends Fake implements PDFViewController {
  int? currentPage;
  @override
  Future<int?> getCurrentPage() async => currentPage;
}

void main() {
  testWidgets(
    'mobile PDF preview only reports ready after native render and can retry',
    (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(
        SystemChannels.platform_views,
        (call) async => null,
      );
      addTearDown(
        () => messenger.setMockMethodCallHandler(
          SystemChannels.platform_views,
          null,
        ),
      );
      var loads = 0, ready = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppMemoryPdfView(
              load: () async =>
                  Uint8List.fromList([37, 80, 68, 70, 45, ++loads]),
              errorLabel: 'Failed',
              retryLabel: 'Retry',
              onLoaded: () => ready++,
            ),
          ),
        ),
      );
      await tester.pump();
      final first = tester.widget<PDFView>(find.byType(PDFView));
      expect(first.filePath, isNull);
      expect(first.pdfData?.last, 1);
      expect(first.preventLinkNavigation, isTrue);
      expect(ready, 0);
      first.onRender!(0);
      await tester.pump();
      await tester.tap(find.text('Failed Retry'));
      await tester.pump();
      await tester.pump();
      first.onRender!(1);
      expect(ready, 0);
      final second = tester.widget<PDFView>(find.byType(PDFView));
      expect(second.pdfData?.last, 2);
      if (Theme.of(tester.element(find.byType(PDFView))).platform ==
          TargetPlatform.iOS) {
        final view = _PdfController();
        await tester.pump(const Duration(milliseconds: 10));
        second.onViewCreated!(view);
        await tester.pump(const Duration(milliseconds: 250));
        expect(ready, 0);
        view.currentPage = 0;
        await tester.pump(const Duration(milliseconds: 250));
        expect(ready, 1);
      }
      second.onRender!(1);
      second.onRender!(1);
      await tester.pump();
      expect(ready, 1);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    },
    variant: const TargetPlatformVariant(<TargetPlatform>{
      TargetPlatform.iOS,
      TargetPlatform.android,
    }),
  );
}
