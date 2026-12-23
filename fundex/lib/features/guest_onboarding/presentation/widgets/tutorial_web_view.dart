import 'dart:async';
import 'dart:convert';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../data/tutorial_document.dart';
import '../support/tutorial_state.dart';

class TutorialWebView extends StatefulWidget {
  const TutorialWebView({
    super.key,
    required this.remote,
    required this.locale,
    required this.scale,
    required this.onReady,
    required this.onFallback,
    required this.onFinish,
  });

  final Uri? remote;
  final String locale;
  final double scale;
  final VoidCallback onReady;
  final VoidCallback onFallback;
  final VoidCallback onFinish;

  @override
  State<TutorialWebView> createState() => _TutorialWebViewState();
}

class _TutorialWebViewState extends State<TutorialWebView> {
  WebViewController? _controller;
  TutorialState? _slide;
  Timer? _timeout;
  bool _failed = false;
  bool _advancing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_load());
    });
  }

  Future<void> _load() async {
    if (WebViewPlatform.instance == null) {
      _fail();
      return;
    }
    final remote = widget.remote;
    try {
      final html = remote == null
          ? await rootBundle.loadString('assets/banner-h5/tutorial.html')
          : await fetchTutorialDocument(remote);
      if (!mounted) return;
      if (html == null) {
        _fail();
        return;
      }
      _timeout = Timer(const Duration(seconds: 4), _fail);
      final controller = WebViewController();
      await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await controller.addJavaScriptChannel(
        'TutorialState',
        onMessageReceived: (message) => _receive(message.message),
      );
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) =>
              request.url == 'about:blank' ||
                  request.url.startsWith('data:text/html')
              ? NavigationDecision.navigate
              : NavigationDecision.prevent,
          onPageFinished: (_) async {
            if (!mounted || _failed || _slide != null) return;
            try {
              await controller.runJavaScript(
                'window.StellaTutorial.init(${jsonEncode(widget.locale)},${widget.scale});',
              );
            } catch (_) {
              _fail();
            }
          },
        ),
      );
      if (!mounted || _failed) return;
      setState(() => _controller = controller);
      await controller.loadHtmlString(html);
    } catch (_) {
      _fail();
    }
  }

  void _receive(String message) {
    if (!mounted || _failed) return;
    final slide = TutorialState.parse(message);
    if (slide == null) return;
    if (_advancing && _slide?.index == slide.index) return;
    _timeout?.cancel();
    final first = _slide == null;
    setState(() {
      _slide = slide;
      _advancing = false;
    });
    if (first) widget.onReady();
  }

  void _fail() {
    if (!mounted || _failed) return;
    _timeout?.cancel();
    setState(() => _failed = true);
    if (widget.remote != null) widget.onFallback();
  }

  Future<void> _advance() async {
    if (_advancing) return;
    if (_failed || _slide!.last) {
      widget.onFinish();
      return;
    }
    final reduce = MediaQuery.disableAnimationsOf(context);
    setState(() => _advancing = true);
    _timeout = Timer(const Duration(seconds: 3), _fail);
    try {
      await _controller!.runJavaScript('window.StellaTutorial.next($reduce);');
    } catch (_) {
      _fail();
    }
  }

  @override
  void dispose() {
    _timeout?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final dark = _slide?.dark ?? false;
    const white = AppColorTokens.brandWhite;
    const purple = AppColorTokens.brandPurple;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: dark ? AppColorTokens.brandNavy : white,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (!_failed && _controller != null)
                      WebViewWidget(controller: _controller!),
                    if (_failed)
                      Center(child: Text(l.webViewerLoadFailedLabel))
                    else if (_slide == null)
                      const ColoredBox(
                        color: white,
                        child: Center(child: AppLoadingIndicator()),
                      )
                    else if (_slide!.skip)
                      Positioned(
                        top: 0,
                        right: 8,
                        child: TextButton(
                          onPressed: widget.onFinish,
                          style: TextButton.styleFrom(foregroundColor: white),
                          child: Text(l.tutorialSkip),
                        ),
                      ),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                minimum: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: _slide == null && !_failed
                    ? const SizedBox(height: 54)
                    : AppButton(
                        label: _failed
                            ? l.tutorialSkip
                            : _slide!.last
                            ? l.tutorialStart
                            : l.commonNext,
                        minHeight: 54,
                        style: FilledButton.styleFrom(
                          backgroundColor: dark ? white : purple,
                          foregroundColor: dark ? purple : white,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: _advancing && !_failed ? null : _advance,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
