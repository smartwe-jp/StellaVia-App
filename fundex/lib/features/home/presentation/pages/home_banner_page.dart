import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/home_banners_provider.dart';
import '../support/miles_web_hotel_search.dart';
import '../support/fund_campaign_web_actions.dart';
import '../../../hotel_booking/domain/entities/hotel_models.dart';
import '../../../hotel_booking/presentation/providers/hotel_booking_providers.dart';
import '../../../hotel_booking/presentation/support/hotel_detail_route_args.dart';

bool _isStellaviaLink(Uri uri) =>
    uri.scheme == 'https' &&
    const {
      'staging.stellavia.co.jp',
      'stellavia.co.jp',
      'www.stellavia.co.jp',
    }.contains(uri.host);

bool _isFeaturesFaqLink(Uri target, Uri page) {
  if (_isStellaviaLink(target) &&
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

String? bannerHotelRoute(Uri uri) {
  if (!_isStellaviaLink(uri)) return null;
  final match = RegExp(r'^/hotels(?:/([0-9]+))?/?$').firstMatch(uri.path);
  if (match == null) return null;
  final id = match.group(1);
  return id == null ? '/hotel-booking/host-miles' : '/hotel-booking/$id';
}

class HomeBannerPage extends ConsumerWidget {
  const HomeBannerPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banners = ref.watch(homeBannersProvider);
    final banner = banners.asData?.value
        .where((item) => item.id == id)
        .firstOrNull;
    final l = context.l10n;
    final title = HomeBanner.titleFor(id, l);
    final texts = AppWebViewerTexts(
      loadingLabel: l.webViewerLoadingLabel,
      loadFailedLabel: l.webViewerLoadFailedLabel,
      retryLabel: l.commonRetry,
    );
    if (banner == null) {
      return AppWebPageScaffold(
        title: title,
        texts: texts,
        loading: banners.isLoading,
        failed: !banners.isLoading,
        onRetry: () => ref.invalidate(homeBannersProvider),
      );
    }
    final pageUri = Uri.parse(banner.url);
    final projectId = id == 'fund-campaign' && _isStellaviaLink(pageUri)
        ? RegExp(r'^/fund/([0-9]+)/?$').firstMatch(pageUri.path)?.group(1)
        : null;
    return AppWebViewerPage<void>(
      key: ValueKey(banner.url),
      pageUri: pageUri,
      useAppNavigation: true,
      configureController: id == 'miles' || projectId != null
          ? (controller) async {
              if (projectId != null) {
                await configureFundCampaign(
                  controller,
                  context,
                  ref,
                  projectId,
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
      assetKey: banner.asset ?? (pageUri.hasScheme ? null : banner.url),
      title: title,
      texts: texts,
      onInterceptNavigation: (uri) {
        if (id == 'features' && _isFeaturesFaqLink(uri, pageUri)) {
          context.push('/profile/settings/faq');
          return true;
        }
        if (_isStellaviaLink(uri) &&
            (uri.path == '/contact' || uri.path == '/contact/')) {
          context.push('/profile/settings/contact');
          return true;
        }
        final route = bannerHotelRoute(uri);
        if (route == null) return false;
        context.go(
          route,
          extra: route == '/hotel-booking/host-miles'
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
