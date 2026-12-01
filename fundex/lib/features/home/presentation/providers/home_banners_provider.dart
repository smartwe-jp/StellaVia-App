import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';

class HomeBanner {
  const HomeBanner(this.id, this.image, this.url, {this.showOnHome = true});

  final String id;
  final String image;
  final String url;
  final bool showOnHome;

  String title(AppLocalizations l) => titleFor(id, l);

  static String titleFor(String id, AppLocalizations l) => switch (id) {
    'features' => l.featuresDetailTitle,
    'faq' => l.featuresFaqTitle,
    'miles' => l.homeServiceTitle,
    _ => l.homeCampaignTitle,
  };
}

final homeBannersProvider = FutureProvider<List<HomeBanner>>((ref) async {
  final json = await rootBundle.loadString(
    'assets/content/home_banners.json',
    cache: false,
  );
  return [
    for (final item in (jsonDecode(json) as List).cast<Map<String, dynamic>>())
      HomeBanner(
        item['id'] as String,
        item['image'] as String,
        item['url'] as String,
        showOnHome: item['showOnHome'] as bool? ?? true,
      ),
  ];
});

final homeCarouselProvider = Provider(
  (ref) => ref
      .watch(homeBannersProvider)
      .whenData(
        (items) =>
            items.where((item) => item.showOnHome).toList(growable: false),
      ),
);
