import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../hotel_booking/domain/entities/hotel_models.dart';

Future<void> configureMilesHotelSearch(
  WebViewController controller,
  Future<List<PointsHotel>> Function(int points) search,
  bool Function() isMounted,
) {
  return controller.addJavaScriptChannel(
    'StellaMilesSearch',
    onMessageReceived: (message) async {
      if (!isMounted()) return;
      Object? request;
      try {
        request = jsonDecode(message.message);
      } on FormatException {
        return;
      }
      if (request case {
        'requestId': int id,
        'points': int points,
      } when id > 0 && points > 0) {
        List<Map<String, Object>>? rows;
        try {
          final hotels = await search(points);
          rows = [
            for (final hotel in hotels)
              {
                'id': hotel.id,
                'name': hotel.name,
                'image': hotel.imageUrl,
                'area': hotel.location,
                'points': hotel.nightlyPoints,
              },
          ];
        } catch (_) {
          // The H5 distinguishes a failed request from a successful empty list.
        }
        if (!isMounted()) return;
        try {
          await controller.runJavaScript(
            'window.receiveMilesHotels?.($id, ${jsonEncode(rows)});',
          );
        } on PlatformException {
          // The WebView may have navigated away during the request.
        }
      }
    },
  );
}
