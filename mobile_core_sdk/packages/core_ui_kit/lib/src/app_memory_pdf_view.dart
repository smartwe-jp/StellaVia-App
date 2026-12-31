import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_pdfview/flutter_pdfview.dart' as native;
import 'package:pdfx/pdfx.dart';

/// Displays private PDFs from memory without writing a shared file.
class AppMemoryPdfView extends StatefulWidget {
  const AppMemoryPdfView({
    super.key,
    required this.load,
    required this.errorLabel,
    required this.retryLabel,
    this.onLoaded,
  });
  final Future<Uint8List> Function() load;
  final String errorLabel, retryLabel;
  final VoidCallback? onLoaded;
  @override
  State<AppMemoryPdfView> createState() => _PdfState();
}

class _PdfState extends State<AppMemoryPdfView> {
  PdfDocument? document;
  PdfController? controller;
  Uint8List? nativeData;
  bool failed = false;
  bool ready = false;
  Timer? _pageCheck;

  // PDFKit and Android PDFium can draw signature widget appearances.
  // The page-only renderer used on desktop omits these on mobile.
  bool get useNative =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final bytes = await widget.load();
      if (!mounted) return;
      if (bytes.isEmpty) throw const FormatException('Empty PDF');
      if (useNative) {
        setState(() => nativeData = bytes);
        return;
      }
      final next = await PdfDocument.openData(bytes);
      if (!mounted) {
        await next.close();
        return;
      }
      document = next;
      setState(() => controller = PdfController(document: Future.value(next)));
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  void nativeError(Uint8List source) {
    if (!mounted || nativeData != source) return;
    _pageCheck?.cancel();
    setState(() {
      nativeData = null;
      failed = true;
      ready = false;
    });
  }

  void nativeReady(Uint8List source) {
    if (!mounted || nativeData != source || ready) return;
    _pageCheck?.cancel();
    setState(() => ready = true);
    widget.onLoaded?.call();
  }

  // PDFKit may finish before Flutter attaches its onRender handler. Require a
  // visible page, not just a created platform view, before enabling actions.
  void checkIosPage(Uint8List source, native.PDFViewController view) {
    if (!mounted || nativeData != source || ready) return;
    _pageCheck?.cancel();
    _pageCheck = Timer.periodic(const Duration(milliseconds: 250), (
      timer,
    ) async {
      if (!mounted || nativeData != source || ready) return;
      try {
        final index = await view.getCurrentPage();
        if (index != null && index >= 0) {
          nativeReady(source);
          return;
        }
      } on PlatformException {
        // The platform view can still be laying out its first page.
      }
      if (timer.tick >= 32 && !ready) nativeError(source);
    });
  }

  @override
  void dispose() {
    _pageCheck?.cancel();
    controller?.dispose();
    document?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (failed) {
      return Center(
        child: TextButton(
          onPressed: () {
            setState(() => failed = false);
            load();
          },
          child: Text('${widget.errorLabel} ${widget.retryLabel}'),
        ),
      );
    }
    final data = nativeData;
    if (data != null) {
      return Stack(
        fit: StackFit.expand,
        children: [
          native.PDFView(
            pdfData: data,
            pageFling: false,
            pageSnap: false,
            preventLinkNavigation: true,
            onViewCreated: defaultTargetPlatform == TargetPlatform.iOS
                ? (view) => checkIosPage(data, view)
                : null,
            onError: (_) => nativeError(data),
            onPageError: (_, __) => nativeError(data),
            onRender: (pages) {
              if (!mounted || nativeData != data || ready) return;
              if (pages == null || pages < 1) return nativeError(data);
              nativeReady(data);
            },
          ),
          if (!ready) const Center(child: CircularProgressIndicator()),
        ],
      );
    }
    final pdf = controller;
    if (pdf == null) return const Center(child: CircularProgressIndicator());
    return PdfView(
      controller: pdf,
      scrollDirection: Axis.vertical,
      onDocumentLoaded: (_) => widget.onLoaded?.call(),
    );
  }
}
