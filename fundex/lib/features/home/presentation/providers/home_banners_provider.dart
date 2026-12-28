import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/environment_provider.dart';
import '../../../../app/storage/app_storage_providers.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/repositories/home_banner_repository.dart';
import '../../data/rank_details_document.dart';
import '../../data/home_banner_document.dart';
import '../../domain/entities/home_banner.dart';

export '../../domain/entities/home_banner.dart';

extension HomeBannerTitle on HomeBanner {
  String title(AppLocalizations l) => titleFor(id, l);

  static String titleFor(String id, AppLocalizations l) => switch (id) {
    'about' => l.homeMenuAbout,
    'news' => l.homeMenuNews,
    'features' => l.featuresDetailTitle,
    'faq' => l.featuresFaqTitle,
    'miles' => l.homeServiceTitle,
    _ => l.homeCampaignTitle,
  };
}

final aboutDocumentLoaderProvider = Provider<Future<String> Function(Uri)>(
  (ref) =>
      (uri) => fetchHomeBannerDocument(uri, validateAboutDocument),
);

final rankDetailsDocumentLoaderProvider =
    Provider<Future<String> Function(Uri)>((ref) => fetchRankDetailsDocument);

final homeBannerManifestProvider = Provider<Uri>((ref) {
  const override = String.fromEnvironment('HOME_BANNERS_URL');
  if (override.trim().isNotEmpty) return Uri.parse(override.trim());
  return Uri.parse(
    ref.watch(oaApiBaseUrlProvider),
  ).resolve('/c-assets/home_banners.json');
});

final homeBannerRepositoryProvider = Provider<HomeBannerRepository>((ref) {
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
    manifest: ref.watch(homeBannerManifestProvider),
    useRemoteCacheOnFailure: ref.watch(appEnvironmentProvider).isProduction,
    storage: ref.watch(sharedPrefsStorageProvider),
    fetch: (uri) async => (await client.getUri<String>(uri)).data ?? '',
    loadBundled: () =>
        rootBundle.loadString('assets/content/home_banners.json', cache: false),
  );
});

final homeBannersProvider = FutureProvider<List<HomeBanner>>(
  (ref) => ref.watch(homeBannerRepositoryProvider).load(),
);
