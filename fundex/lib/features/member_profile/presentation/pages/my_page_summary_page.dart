import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/network/app_network_connectivity_providers.dart';
import '../../../main_shell/presentation/widgets/main_tab_navigation_bar.dart';
import '../../domain/entities/mypage_chart.dart';
import '../providers/mypage_chart_providers.dart';
import '../providers/mypage_membership_providers.dart';
import '../providers/mypage_providers.dart';
import '../widgets/my_page_summary_section.dart';

class MyPageSummaryPage extends ConsumerWidget {
  const MyPageSummaryPage({super.key}) : _isTab = false;
  const MyPageSummaryPage.assetsTab({super.key}) : _isTab = true;

  static const assetsLocation = '/assets';
  final bool _isTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: _isTab
        ? MainTabNavigationBar(title: Text(context.l10n.mainTabAssets))
        : AppNavigationBar(
            title: context.l10n.myPageShortcutSummary,
            backgroundColor: context.appColors.surface,
            foregroundColor: context.appColors.textPrimary,
            statusBarIconBrightness:
                Theme.of(context).brightness == Brightness.light
                ? Brightness.dark
                : Brightness.light,
            leading: AppNavigationIconButton(
              icon: Icons.arrow_back_rounded,
              backgroundColor: context.appColors.surface,
              foregroundColor: context.appColors.textPrimary,
              onTap: () => context.pop(),
            ),
          ),
    body: RefreshIndicator(
      onRefresh: () async {
        if (shouldSkipAppNetworkRefresh(ref)) return;
        ref.invalidate(myPageAccountStatisticProvider);
        await Future.wait([
          ref.read(myPageTierProvider.notifier).refresh(),
          ref
              .refresh(myPageMilesExpiryProvider.future)
              .then<void>((_) {}, onError: (Object _) {}),
          ref.read(myPageMilesAccountProvider.notifier).refresh(),
          for (final kind in MyPageChartKind.values)
            ref.read(myPageChartProvider(kind).notifier).refresh(),
        ]);
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 24),
        child: MyPageSummarySection(
          path: _isTab ? assetsLocation : '/profile/summary',
        ),
      ),
    ),
  );
}
