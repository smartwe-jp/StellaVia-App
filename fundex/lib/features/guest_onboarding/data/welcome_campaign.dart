import 'dart:convert';

import 'package:dio/dio.dart';

typedef WelcomeOffer = ({String intro, String reward});

class WelcomeCampaign {
  const WelcomeCampaign._(this.enabled, this.offers);

  final bool enabled;
  final Map<String, WelcomeOffer> offers;

  static WelcomeCampaign? parse(String body) {
    final Object? json;
    try {
      json = jsonDecode(body);
    } on FormatException {
      return null;
    }
    if (json is! Map<String, dynamic> || json['enabled'] is! bool) return null;
    final offers = <String, WelcomeOffer>{};
    for (final entry in json.entries) {
      if (entry.value case {'intro': String intro, 'reward': String reward}) {
        if (intro.trim().isNotEmpty && reward.trim().isNotEmpty) {
          offers[entry.key] = (intro: intro.trim(), reward: reward.trim());
        }
      }
    }
    return WelcomeCampaign._(json['enabled'] as bool, offers);
  }
}

Future<WelcomeCampaign?> loadWelcomeCampaign(String oaBaseUrl) async {
  final uri = Uri.parse(oaBaseUrl).resolve('/c-assets/welcome_campaign.json');
  if (!uri.isScheme('https')) return null;
  final client = Dio(
    BaseOptions(
      responseType: ResponseType.plain,
      followRedirects: false,
      headers: {'Cache-Control': 'no-cache'},
    ),
  );
  try {
    final response = await client
        .getUri<String>(uri)
        .timeout(const Duration(seconds: 4));
    return WelcomeCampaign.parse(response.data ?? '');
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}
