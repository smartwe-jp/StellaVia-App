import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/storage/app_storage_providers.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/repositories/home_banner_repository.dart';
import '../../domain/entities/home_banner.dart';

export '../../domain/entities/home_banner.dart';

extension HomeBannerTitle on HomeBanner {
  String title(AppLocalizations l) => titleFor(id, l);

  static String titleFor(String id, AppLocalizations l) => switch (id) {
    'features' => l.featuresDetailTitle,
    'faq' => l.featuresFaqTitle,
    'miles' => l.homeServiceTitle,
    _ => l.homeCampaignTitle,
  };
}

final homeBannerRepositoryProvider = Provider<HomeBannerRepository>((ref) {
  const url = String.fromEnvironment(
    'HOME_BANNERS_URL',
    defaultValue: 'https://stellavia.co.jp/c-assets/home_banners.json',
  );
  final client = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 4),
      receiveTimeout: const Duration(seconds: 4),
      responseType: ResponseType.plain,
      headers: {'Cache-Control': 'no-cache'},
    ),
  );
  ref.onDispose(() => client.close(force: true));
  return HomeBannerRepository(
    manifest: Uri.parse(url),
    storage: ref.watch(sharedPrefsStorageProvider),
    fetch: (uri) async => (await client.getUri<String>(uri)).data ?? '',
    loadBundled: () =>
        rootBundle.loadString('assets/content/home_banners.json', cache: false),
  );
});

final homeBannersProvider = FutureProvider<List<HomeBanner>>(
  (ref) => ref.watch(homeBannerRepositoryProvider).load(),
);
