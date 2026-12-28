import 'dart:async';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'web_viewer_history.dart';

class AppWebViewerTexts {
  const AppWebViewerTexts({
    this.pageTitle = 'Web',
    this.loadingLabel = 'Loading page...',
    this.loadFailedLabel = 'Failed to load page.',
    this.retryLabel = 'Retry',
    this.invalidUrlNotice = 'Invalid page URL.',
  });

  final String pageTitle;
  final String loadingLabel;
  final String loadFailedLabel;
  final String retryLabel;
  final String invalidUrlNotice;
}

typedef AppWebViewerResultMatcher<T> = T? Function(Uri uri);
typedef AppWebViewerExitGuard = Future<bool> Function(BuildContext context);

Future<T?> openAppWebViewer<T>(
  BuildContext context, {
  required String url,
  String? title,
  AppWebViewerTexts texts = const AppWebViewerTexts(),
  bool useRootNavigator = true,
  bool preferWebHistory = false,
  AppWebViewerResultMatcher<T>? onPageFinishedResult,
  AppWebViewerExitGuard? onExitRequested,
}) async {
  final normalizedUrl = url.trim();
  final uri = Uri.tryParse(normalizedUrl);
  if (uri == null || (!uri.isScheme('https') && !uri.isScheme('http'))) {
    AppNotice.show(context, message: texts.invalidUrlNotice);
    return null;
  }

  final navigator = Navigator.of(context, rootNavigator: useRootNavigator);
  return navigator.push<T>(
    MaterialPageRoute<T>(
      builder: (BuildContext context) => AppWebViewerPage<T>(
        pageUri: uri,
        title: title?.trim().isNotEmpty == true
            ? title!.trim()
            : texts.pageTitle,
        texts: texts,
        preferWebHistory: preferWebHistory,
        onPageFinishedResult: onPageFinishedResult,
        onExitRequested: onExitRequested,
      ),
      settings: const RouteSettings(name: 'app_web_viewer'),
    ),
  );
}

class AppWebViewerPage<T> extends StatefulWidget {
  const AppWebViewerPage({
    super.key,
    required this.pageUri,
    this.assetKey,
    this.fallbackAssetKey,
    this.loadPageHtml,
    this.configureController,
    this.onPageFinished,
    this.useAppNavigation = false,
    this.preferWebHistory = false,
    this.onInterceptNavigation,
    required this.title,
    this.texts = const AppWebViewerTexts(),
    this.onPageFinishedResult,
    this.onExitRequested,
  });

  final Uri pageUri;
  final String? assetKey;

  /// Local copy used only if the remote document fails to load.
  final String? fallbackAssetKey;

  /// Fetch and validate HTML before rendering. Throw to use the bundled fallback.
  final Future<String> Function(Uri)? loadPageHtml;
  final bool useAppNavigation;

  /// Back navigates the document first. Close and root Back respect the exit guard.
  final bool preferWebHistory;
  final Future<void> Function(WebViewController)? configureController;
  final Future<void> Function(WebViewController, Uri)? onPageFinished;
  final bool Function(Uri uri)? onInterceptNavigation;
  final String title;
  final AppWebViewerTexts texts;
  final AppWebViewerResultMatcher<T>? onPageFinishedResult;
  final AppWebViewerExitGuard? onExitRequested;

  @override
  State<AppWebViewerPage<T>> createState() => _AppWebViewerPageState<T>();
}

class _AppWebViewerPageState<T> extends State<AppWebViewerPage<T>> {
  late final WebViewController _controller;

  late final _history = WebViewerHistory(
    canGoBack: _controller.canGoBack,
    goBack: _controller.goBack,
  );

  bool _usingFallback = false;
  bool _hasMainFrameError = false;
  bool _pageLoaded = false;
  bool _allowRoutePop = false;
  bool _isHandlingExit = false;
  int _progress = 0;
  Color? _lastAppliedBackgroundColor;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    unawaited(_initialize());
  }

  Future<void> _initialize() async {
    await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await widget.configureController?.call(_controller);
    if (widget.preferWebHistory) {
      final platform = _controller.platform;
      if (platform is WebKitWebViewController) {
        await platform.setOnCanGoBackChange((value) {
          if (mounted && _history.update(value)) setState(() {});
        });
        await platform.setAllowsBackForwardNavigationGestures(true);
      }
    }
    await _controller.setNavigationDelegate(
      NavigationDelegate(
        onNavigationRequest: widget.onInterceptNavigation == null
            ? null
            : (request) {
                final uri = Uri.tryParse(request.url);
                if (mounted &&
                    request.isMainFrame &&
                    uri != null &&
                    widget.onInterceptNavigation!(uri)) {
                  return NavigationDecision.prevent;
                }
                return NavigationDecision.navigate;
              },
        onUrlChange: widget.preferWebHistory
            ? (_) => unawaited(_refreshHistory())
            : null,
        onProgress: (int progress) {
          if (!mounted) {
            return;
          }
          setState(() {
            _progress = progress.clamp(0, 100);
          });
        },
        onPageStarted: (_) {
          if (!mounted) {
            return;
          }
          setState(() {
            _hasMainFrameError = false;
            // Keep the last frame visible during in-page navigation and swipes.
            if (!widget.preferWebHistory) _pageLoaded = false;
            _progress = _progress == 0 || _progress == 100 ? 5 : _progress;
          });
        },
        onPageFinished: (String url) {
          if (!mounted) {
            return;
          }
          if (widget.preferWebHistory) unawaited(_refreshHistory());
          final matcher = widget.onPageFinishedResult;
          final uri = Uri.tryParse(url);
          if (matcher != null) {
            final result = uri == null ? null : matcher(uri);
            if (result != null) {
              _allowRoutePop = true;
              Navigator.of(context).pop<T>(result);
              return;
            }
          }
          if (uri != null) {
            unawaited(widget.onPageFinished?.call(_controller, uri));
          }
          setState(() {
            _hasMainFrameError = false;
            _pageLoaded = true;
            _progress = 100;
          });
        },
        onHttpError: widget.fallbackAssetKey == null
            ? null
            : (error) {
                final uri = error.request?.uri ?? error.response?.uri;
                // WebKit may report the HTTP status without an associated URL.
                if (uri == null || uri == widget.pageUri) _tryFallback();
              },
        onWebResourceError: (WebResourceError error) {
          if (error.isForMainFrame != true || !mounted) {
            return;
          }
          if (widget.preferWebHistory) unawaited(_refreshHistory());
          if (_tryFallback()) return;
          setState(() {
            _hasMainFrameError = true;
            _pageLoaded = false;
            _progress = 0;
          });
        },
      ),
    );
    if (mounted) await _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final backgroundColor = Theme.of(context).appColors.surface;
    if (_lastAppliedBackgroundColor == backgroundColor) {
      return;
    }
    _lastAppliedBackgroundColor = backgroundColor;
    unawaited(_controller.setBackgroundColor(backgroundColor));
  }

  Future<void> _reload() async {
    setState(() {
      _hasMainFrameError = false;
      _pageLoaded = false;
      _progress = 0;
    });
    await _load();
  }

  bool _tryFallback() {
    if (!mounted || _usingFallback || widget.fallbackAssetKey == null)
      return false;
    _usingFallback = true;
    unawaited(_load(fallback: true));
    return true;
  }

  Future<void> _load({bool fallback = false}) async {
    if (!fallback) _usingFallback = false;
    try {
      final asset = fallback ? widget.fallbackAssetKey : widget.assetKey;
      if (asset != null) {
        try {
          await _controller.loadFlutterAsset(asset);
        } on PlatformException catch (error) {
          // Hot reload can add Dart assets before iOS can resolve their bundle URLs.
          if (error.code != 'FWFURLParsingError') rethrow;
          final html = await rootBundle.loadString(asset, cache: false);
          if (mounted) await _controller.loadHtmlString(html);
        }
      } else {
        final loadHtml = widget.loadPageHtml;
        if (loadHtml == null) {
          await _controller.loadRequest(widget.pageUri);
        } else {
          final html = await loadHtml(widget.pageUri);
          if (!mounted) return;
          await _controller.loadHtmlString(
            html,
            baseUrl: widget.pageUri.toString(),
          );
        }
      }
    } catch (_) {
      if (_tryFallback()) return;
      if (mounted) setState(() => _hasMainFrameError = true);
    }
  }

  Future<void> _refreshHistory() async {
    if (!mounted) return;
    final changed = await _history.refresh();
    if (mounted && changed) setState(() {});
  }

  Future<void> _handleExitRequest({bool close = false}) async {
    if (_isHandlingExit || _allowRoutePop) return;
    _isHandlingExit = true;
    try {
      if (!close && widget.preferWebHistory && await _history.tryBack()) {
        await _refreshHistory();
        return;
      }
      if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
      final guard = widget.onExitRequested;
      if (guard != null && !await guard(context)) return;
      if (!mounted || ModalRoute.isCurrentOf(context) != true) return;
      _allowRoutePop = true;
      Navigator.of(context).pop<T>();
    } finally {
      _isHandlingExit = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    final hasHistory = widget.preferWebHistory && _history.available;
    final VoidCallback? back = widget.preferWebHistory
        ? () => unawaited(_handleExitRequest())
        : null;
    final VoidCallback? close = hasHistory
        ? () => unawaited(_handleExitRequest(close: true))
        : null;
    // Let iOS use its route gesture at the root and WebKit's gesture inside.
    final interceptBack =
        widget.preferWebHistory &&
        (hasHistory || theme.platform == TargetPlatform.android);
    return PopScope<T>(
      canPop:
          _allowRoutePop || (widget.onExitRequested == null && !interceptBack),
      onPopInvokedWithResult: (bool didPop, T? result) {
        if (!didPop) {
          unawaited(_handleExitRequest());
        }
      },
      child: widget.useAppNavigation
          ? AppWebPageScaffold(
              title: widget.title,
              texts: widget.texts,
              loading: !_pageLoaded,
              failed: _hasMainFrameError,
              onRetry: _reload,
              onBack: back,
              onClose: close,
              progress:
                  widget.preferWebHistory && _progress > 0 && _progress < 100
                  ? _progress / 100
                  : null,
              child: WebViewWidget(controller: _controller),
            )
          : Scaffold(
              appBar: AppBar(
                leadingWidth: hasHistory ? 96 : null,
                leading: back == null
                    ? null
                    : Row(
                        children: [
                          BackButton(onPressed: back),
                          if (close != null) CloseButton(onPressed: close),
                        ],
                      ),
                title: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              body: Stack(
                children: <Widget>[
                  if (_hasMainFrameError)
                    _WebLoadErrorPanel(
                      message: widget.texts.loadFailedLabel,
                      retryLabel: widget.texts.retryLabel,
                      onRetry: _reload,
                    )
                  else
                    WebViewWidget(controller: _controller),
                  if (!_hasMainFrameError && !_pageLoaded)
                    Container(
                      color: colors.surface.withValues(alpha: 0.94),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const CircularProgressIndicator.adaptive(),
                          const SizedBox(height: 12),
                          Text(widget.texts.loadingLabel, style: appText.body),
                        ],
                      ),
                    ),
                  if (!_hasMainFrameError && _progress > 0 && _progress < 100)
                    Align(
                      alignment: Alignment.topCenter,
                      child: LinearProgressIndicator(
                        value: _progress / 100,
                        minHeight: 2,
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

/// Shared navigation and load states for app-hosted web content.
class AppWebPageScaffold extends StatelessWidget {
  const AppWebPageScaffold({
    super.key,
    required this.title,
    required this.texts,
    required this.loading,
    required this.failed,
    required this.onRetry,
    this.onBack,
    this.onClose,
    this.progress,
    this.child,
  });

  final String title;
  final AppWebViewerTexts texts;
  final bool loading;
  final bool failed;
  final VoidCallback onRetry;
  final VoidCallback? onBack, onClose;
  final double? progress;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppNavigationBar.standardBack(
        context,
        title: title,
        onClose: onClose,
        onBack:
            onBack ??
            (Navigator.of(context).canPop()
                ? () => Navigator.of(context).maybePop()
                : null),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (child != null) child!,
          if (failed)
            ColoredBox(
              color: colors.surface,
              child: _WebLoadErrorPanel(
                message: texts.loadFailedLabel,
                retryLabel: texts.retryLabel,
                onRetry: onRetry,
              ),
            )
          else if (loading)
            ColoredBox(
              color: colors.surface,
              child: Center(
                child: Semantics(
                  label: texts.loadingLabel,
                  liveRegion: true,
                  child: const AppLoadingIndicator(),
                ),
              ),
            ),
          if (!failed && !loading && progress != null)
            Align(
              alignment: Alignment.topCenter,
              child: LinearProgressIndicator(value: progress, minHeight: 2),
            ),
        ],
      ),
    );
  }
}

class _WebLoadErrorPanel extends StatelessWidget {
  const _WebLoadErrorPanel({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appText = theme.appTextTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(message, textAlign: TextAlign.center, style: appText.body),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: onRetry, child: Text(retryLabel)),
          ],
        ),
      ),
    );
  }
}
