import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../host_miles/domain/entities/host_miles_models.dart';

Future<void> configureMilesRankValidity(
  WebViewController controller,
  Future<List<HostMilesTierRule>> Function() loadRules,
  bool Function() mounted,
) {
  return controller.addJavaScriptChannel(
    'StellaMilesRanks',
    onMessageReceived: (_) async {
      if (!mounted()) return;
      Map<String, int?> months = {};
      try {
        for (final rule in await loadRules()) {
          final code = rule.tierCode?.trim().toUpperCase();
          if (code != null) months[code] = rule.expireMonths;
        }
      } catch (_) {
        // Missing rules display a dash in the rank table.
      }
      if (!mounted()) return;
      try {
        await controller.runJavaScript(
          'window.receiveMilesRankMonths?.(${jsonEncode(months)});',
        );
      } on PlatformException {
        // The WebView may have navigated away.
      }
    },
  );
}
