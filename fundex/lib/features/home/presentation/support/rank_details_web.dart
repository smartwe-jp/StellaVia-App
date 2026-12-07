import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../host_miles/domain/entities/host_miles_models.dart';

Future<void> configureRankDetailsWeb(
  WebViewController controller, {
  required String locale,
  required Future<List<HostMilesTierRule>> Function() load,
  required bool Function() mounted,
}) {
  var loading = false;
  return controller.addJavaScriptChannel(
    'StellaRankDetails',
    onMessageReceived: (message) async {
      if (message.message != 'load' || !mounted() || loading) return;
      loading = true;
      final rows = <Map<String, Object?>>[];
      try {
        for (final rule in await load()) {
          rows.add({
            'tierCode': rule.tierCode,
            'minAum': rule.minAum,
            'maxAum': rule.maxAum,
            'pointRate': rule.pointRate,
            'expireMonths': rule.expireMonths,
            'leadTimeMonths': rule.leadTimeMonths,
            'maxRooms': rule.maxRooms,
          });
        }
      } catch (_) {
        // The HTML renders its localized empty/error state and a retry action.
      } finally {
        loading = false;
      }
      if (!mounted()) return;
      try {
        await controller.runJavaScript(
          'window.receiveRankDetails?.(${jsonEncode(locale)},${jsonEncode(rows)});',
        );
      } on PlatformException {
        // The page can close while its rules are being loaded.
      }
    },
  );
}
