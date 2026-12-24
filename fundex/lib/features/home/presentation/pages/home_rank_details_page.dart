import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../host_miles/presentation/providers/host_miles_providers.dart';
import '../support/rank_details_web.dart';
import '../providers/home_banners_provider.dart';
import '../../../../app/config/environment_provider.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../widgets/home_rank_details_section.dart';

class HomeRankDetailsPage extends ConsumerWidget {
  const HomeRankDetailsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final l = context.l10n;
    if (WebViewPlatform.instance != null) {
      final url = Uri.parse(
        ref.watch(oaApiBaseUrlProvider),
      ).resolve('/c-assets/banners/pages/ranks.html');
      return AppWebViewerPage<void>(
        key: ValueKey((locale, url)),
        title: l.homeRankDetails,
        pageUri: url,
        loadPageHtml: ref.watch(rankDetailsDocumentLoaderProvider),
        fallbackAssetKey: 'assets/banner-h5/ranks.html',
        useAppNavigation: true,
        texts: AppWebViewerTexts(
          loadingLabel: l.webViewerLoadingLabel,
          loadFailedLabel: l.webViewerLoadFailedLabel,
          retryLabel: l.commonRetry,
        ),
        configureController: (controller) => configureRankDetailsWeb(
          controller,
          locale: locale,
          load: ref.read(hostMilesRepositoryProvider).fetchTierRules,
          mounted: () => context.mounted,
        ),
      );
    }
    return Scaffold(
      appBar: AppNavigationBar(
        title: context.l10n.homeRankDetails,
        backgroundColor: context.appColors.surface,
        foregroundColor: context.appColors.textPrimary,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          backgroundColor: context.appColors.surface.withValues(alpha: 0),
          foregroundColor: context.appColors.textPrimary,
          onTap: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
      ),
      body: const SafeArea(
        top: false,
        child: SingleChildScrollView(
          key: PageStorageKey('home_rank_details'),
          child: HomeRankDetailsSection(),
        ),
      ),
    );
  }
}
