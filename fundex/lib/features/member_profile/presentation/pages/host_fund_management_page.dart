import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/host_fund_management_providers.dart';
import '../providers/mypage_membership_providers.dart';
import '../support/host_fund_management.dart';
import '../support/host_fund_theme.dart';
import '../support/mypage_section_support.dart';
import '../widgets/host_fund_applications.dart';
import '../widgets/host_fund_categories.dart';
import '../widgets/host_fund_holdings.dart';
import '../widgets/host_fund_returns.dart';
import 'my_page_section_list_page.dart';

class HostFundManagementPage extends ConsumerWidget {
  const HostFundManagementPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppNavigationBar(
      title: context.l10n.myPageShortcutFunds,
      backgroundColor: context.appColors.surface,
      foregroundColor: context.appColors.textPrimary,
      leading: AppNavigationIconButton(
        icon: Icons.arrow_back_rounded,
        backgroundColor: context.appColors.surface,
        foregroundColor: context.appColors.textPrimary,
        onTap: () => popMyPageSection(context),
      ),
    ),
    body: SafeArea(
      top: false,
      bottom: false,
      child: _FundSections(
        key: ValueKey(ref.watch(myPageMembershipIdentityProvider)),
      ),
    ),
  );
}

class _FundSections extends ConsumerStatefulWidget {
  const _FundSections({super.key});
  @override
  ConsumerState<_FundSections> createState() => _FundSectionsState();
}

class _FundSectionsState extends ConsumerState<_FundSections> {
  Future<void> refreshHoldings(HostFundTab selected) async {
    try {
      final request = ref.refresh(hostFundHoldingsProvider(selected).future);
      await request;
    } catch (_) {
      // HostFundHoldings displays the provider error and retry action.
    }
  }

  HostFundTab tab = HostFundTab.applying;
  final ranges = <HostFundTab, int>{};
  @override
  Widget build(BuildContext context) {
    final categories = HostFundCategories(
      value: tab,
      onChanged: (value) => setState(() => tab = value),
    );
    if (tab == HostFundTab.forecast || tab == HostFundTab.dividends) {
      return SafeArea(top: false, child: _list(categories));
    }
    return ColoredBox(
      color: HostFundTheme(context).background,
      child: _list(
        categories,
        bottomInset: MediaQuery.paddingOf(context).bottom,
      ),
    );
  }

  Widget _list(Widget categories, {double bottomInset = 0}) {
    if (tab == HostFundTab.running) {
      return MyPageSectionListPage.operating(
        header: categories,
        operatingChart: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: HostFundHoldings(tab: tab),
        ),
        onRefreshHeader: () => refreshHoldings(HostFundTab.running),
      );
    }
    final list = ListView(
      key: ValueKey(tab),
      padding: EdgeInsets.only(bottom: bottomInset),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        categories,
        Padding(
          padding: tab == HostFundTab.forecast || tab == HostFundTab.dividends
              ? const EdgeInsets.fromLTRB(16, 12, 16, 24)
              : const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: switch (tab) {
            HostFundTab.beforeOperation ||
            HostFundTab.running => HostFundHoldings(tab: tab),
            HostFundTab.applying || HostFundTab.pending => HostFundApplications(
              key: ValueKey(tab),
              pending: tab == HostFundTab.pending,
            ),
            HostFundTab.forecast || HostFundTab.dividends => HostFundReturns(
              key: ValueKey(tab),
              forecast: tab == HostFundTab.forecast,
              years: ranges[tab] ?? 1,
              onYearsChanged: (value) => setState(() => ranges[tab] = value),
            ),
          },
        ),
      ],
    );
    if (tab != HostFundTab.beforeOperation) return list;
    return RefreshIndicator(
      onRefresh: () => refreshHoldings(HostFundTab.beforeOperation),
      child: list,
    );
  }
}
