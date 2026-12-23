import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/environment_provider.dart';
import '../../data/tutorial_document.dart';
import '../providers/launch_tutorial_provider.dart';
import '../widgets/tutorial_web_view.dart';

class LaunchTutorialPage extends ConsumerStatefulWidget {
  const LaunchTutorialPage({super.key, required this.onFinish});

  final VoidCallback onFinish;

  @override
  ConsumerState<LaunchTutorialPage> createState() => _LaunchTutorialPageState();
}

class _LaunchTutorialPageState extends ConsumerState<LaunchTutorialPage> {
  bool _ready = false;
  bool _bundled = false;

  void _recordDisplay() {
    if (_ready && ModalRoute.isCurrentOf(context) == true) {
      unawaited(ref.read(launchTutorialProvider).markShown());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The WebView can finish loading behind the splash curtain.
    _recordDisplay();
  }

  @override
  Widget build(BuildContext context) {
    final uri = tutorialDocumentUri(ref.watch(oaApiBaseUrlProvider));
    final locale = Localizations.localeOf(context).toLanguageTag();
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return TutorialWebView(
      key: ValueKey((uri, locale, scale, _bundled)),
      remote: _bundled ? null : uri,
      locale: locale,
      scale: scale,
      onReady: () {
        _ready = true;
        _recordDisplay();
      },
      onFallback: () => setState(() => _bundled = true),
      onFinish: () {
        // An explicit skip also counts if the local WebView failed.
        unawaited(ref.read(launchTutorialProvider).markShown());
        widget.onFinish();
      },
    );
  }
}
