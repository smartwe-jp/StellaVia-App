import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/home_banners_provider.dart';
import '../support/miles_web_hotel_search.dart';
import '../support/miles_web_rank_validity.dart';
import '../../../host_miles/presentation/providers/host_miles_providers.dart';
import '../support/fund_campaign_web_actions.dart';
import '../../../hotel_booking/domain/entities/hotel_models.dart';
import '../../../hotel_booking/presentation/providers/hotel_booking_providers.dart';
import '../../../hotel_booking/presentation/support/hotel_detail_route_args.dart';

bool _isStellaviaLink(Uri uri, [Uri? manifest]) =>
    uri.scheme == 'https' &&
    (uri.origin == manifest?.origin ||
        const {
          'staging.stellavia.co.jp',
          'stellavia.co.jp',
          'www.stellavia.co.jp',
        }.contains(uri.host));

bool _isFeaturesFaqLink(Uri target, Uri page, Uri manifest) {
  if (_isStellaviaLink(target, manifest) &&
      (target.path == '/faq' || target.path == '/faq/')) {
    return true;
  }
  if (page.isScheme('https')) {
    return target.replace(query: '', fragment: '') ==
        page.resolve('faq.html').replace(query: '', fragment: '');
  }
  return target.isScheme('file') &&
      target.path.endsWith('/assets/banner-h5/faq.html');
}

String? bannerHotelRoute(Uri uri, [Uri? manifest]) {
  if (!_isStellaviaLink(uri, manifest)) return null;
  final match = RegExp(r'^/hotels(?:/([0-9]+))?/?$').firstMatch(uri.path);
  if (match == null) return null;
  final id = match.group(1);
  return id == null ? hotelMilesTabLocation : '/hotel-booking/$id?mode=miles';
}

class HomeBannerPage extends ConsumerWidget {
  const HomeBannerPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final manifest = ref.watch(homeBannerManifestProvider);
    final l = context.l10n;
    final title = HomeBannerTitle.titleFor(id, l);
    final texts = AppWebViewerTexts(
      loadingLabel: l.webViewerLoadingLabel,
      loadFailedLabel: l.webViewerLoadFailedLabel,
      retryLabel: l.commonRetry,
    );
    if (id == 'news') {
      return AppWebViewerPage<void>(
        pageUri: Uri.parse('https://stellavia.co.jp/app/news'),
        preferWebHistory: true,
        title: title,
        texts: texts,
        useAppNavigation: true,
      );
    }
    if (id == 'about') {
      final uri = manifest.resolve('banners/pages/about.html');
      return AppWebViewerPage<void>(
        key: ValueKey(uri),
        pageUri: uri,
        title: title,
        texts: texts,
        useAppNavigation: true,
        loadPageHtml: ref.watch(aboutDocumentLoaderProvider),
        fallbackAssetKey: 'assets/banner-h5/about.html',
      );
    }
    final banners = ref.watch(homeBannersProvider);
    final items = banners.asData?.value;
    String? urlFor(String key) =>
        items?.where((item) => item.id == key).firstOrNull?.url;
    var url = urlFor(id);
    if (url == null && id == 'fund-campaign') url = urlFor('campaign');
    if (url == null && id == 'faq' && !banners.isLoading) {
      final features = urlFor('features');
      url =
          features != null &&
              Uri.parse(features).isScheme('https') &&
              _isStellaviaLink(Uri.parse(features), manifest)
          ? Uri.parse(features).resolve('faq.html').toString()
          : 'assets/banner-h5/faq.html';
    }
    if (url == null) {
      return AppWebPageScaffold(
        title: title,
        texts: texts,
        loading: banners.isLoading,
        failed: !banners.isLoading,
        onRetry: () => ref.invalidate(homeBannersProvider),
      );
    }
    final pageUri = Uri.parse(url);
    final bundledFund = url == bundledFundCampaignAsset;
    final hostedFund = isHostedFundCampaign(pageUri, manifest);
    final miles =
        id == 'miles' &&
        (url == 'assets/banner-h5/miles.html' ||
            _isStellaviaLink(pageUri, manifest));
    return AppWebViewerPage<void>(
      key: ValueKey(url),
      pageUri: pageUri,
      useAppNavigation: true,
      onPageFinished: hostedFund || bundledFund
          ? (controller, current) =>
                bindCampaignInvestment(controller, current, pageUri)
          : null,
      configureController: hostedFund || bundledFund || miles
          ? (controller) async {
              if (hostedFund || bundledFund) {
                await configureFundCampaign(controller, context, pageUri);
                if (hostedFund || !context.mounted) return;
              }
              if (id == 'miles') {
                await configureMilesRankValidity(
                  controller,
                  ref.read(hostMilesRepositoryProvider).fetchTierRules,
                  () => context.mounted,
                );
                if (!context.mounted) return;
              }
              await configureMilesHotelSearch(
                controller,
                ref.read(hotelBookingRepositoryProvider).searchHotelsByPoints,
                () => context.mounted,
              );
            }
          : null,
      assetKey: pageUri.hasScheme ? null : url,
      title: title,
      texts: texts,
      onInterceptNavigation: (uri) {
        if (id == 'features' && _isFeaturesFaqLink(uri, pageUri, manifest)) {
          context.push('/profile/settings/faq');
          return true;
        }
        if (_isStellaviaLink(uri, manifest) &&
            (uri.path == '/contact' || uri.path == '/contact/')) {
          context.push('/profile/settings/contact');
          return true;
        }
        final route = bannerHotelRoute(uri, manifest);
        if (route == null) return false;
        context.go(
          route,
          extra: route == hotelMilesTabLocation
              ? null
              : HotelDetailRouteArgs(
                  criteria: HotelSearchCriteria.initial(
                    DateTime.now(),
                  ).copyWith(stayBenefit: true),
                  buildingCode: '',
                  mode: HotelBookingMode.hostMiles,
                ),
        );
        return true;
      },
    );
  }
}
