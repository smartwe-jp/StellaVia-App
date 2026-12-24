import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/network/app_network_connectivity_providers.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';
import '../../../home/presentation/widgets/home_member_fund_card.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../providers/fund_project_providers.dart';
import '../support/fund_list_filter.dart';
import '../widgets/fund_list_empty_state.dart';
import '../widgets/fund_list_header.dart';

class InvestmentTabPage extends ConsumerStatefulWidget {
  const InvestmentTabPage({super.key}) : _standalone = false;
  const InvestmentTabPage.standalone({super.key}) : _standalone = true;

  final bool _standalone;

  @override
  ConsumerState<InvestmentTabPage> createState() => _InvestmentTabPageState();
}

class _InvestmentTabPageState extends ConsumerState<InvestmentTabPage> {
  final ScrollController _scrollController = ScrollController();
  FundListFilter _filter = FundListFilter.all;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final state = ref.watch(fundProjectListProvider);
    final projects = state.valueOrNull;
    final visible = projects
        ?.where((p) => _filter.matches(p.projectStatus))
        .toList(growable: false);
    void selectFilter(FundListFilter value) {
      if (_filter != value) setState(() => _filter = value);
    }

    Widget results() {
      if (visible == null) {
        return SliverToBoxAdapter(
          child: state.hasError
              ? Column(
                  children: [
                    Text(l.fundListLoadError, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => ref.invalidate(fundProjectListProvider),
                      child: Text(l.fundListRetry),
                    ),
                  ],
                )
              : const Center(child: CircularProgressIndicator.adaptive()),
        );
      }
      if (visible.isEmpty) {
        return SliverToBoxAdapter(
          child: FundListEmptyState(
            isPreparing: projects!.isEmpty && _filter == FundListFilter.all,
          ),
        );
      }
      return SliverList.builder(
        itemCount: visible.length + 1,
        itemBuilder: (context, index) {
          if (index == visible.length) {
            return Text(
              l.fundListRiskNotice,
              style: context.appTextTheme.caption.copyWith(
                height: 19 / 12,
                color: colors.textSecondary,
              ),
            );
          }
          final project = visible[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: HomeMemberFundCard(
              key: ValueKey(project.id),
              project: project,
            ),
          );
        },
      );
    }

    final list = RefreshIndicator(
      onRefresh: () => _refreshInvestmentTab(ref),
      child: CustomScrollView(
        key: const Key('investment_tab_content'),
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FundListHeader(filter: _filter, onChanged: selectFilter),
            ),
          ),
          FundListPinnedFilters(filter: _filter, onChanged: selectFilter),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: results(),
          ),
        ],
      ),
    );
    if (widget._standalone) {
      return Scaffold(
        backgroundColor: colors.background,
        appBar: AppNavigationBar.standardBack(
          context,
          title: l.fundListTitle,
          onBack: () => context.pop(),
        ),
        body: SafeArea(top: false, child: list),
      );
    }
    return MainShellTabRefreshScope(
      tabIndex: MainShellTab.investment.index,
      onRefresh: _refreshInvestmentTab,
      scrollController: _scrollController,
      child: ColoredBox(
        color: colors.background,
        child: Column(
          children: [
            ColoredBox(
              color: colors.surface,
              child: SafeArea(
                bottom: false,
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  alignment: AlignmentDirectional.centerStart,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: StellaviaWordmark(color: colors.primary),
                  ),
                ),
              ),
            ),
            Expanded(child: SafeArea(top: false, child: list)),
          ],
        ),
      ),
    );
  }
}

Future<void> _refreshInvestmentTab(WidgetRef ref) async {
  if (shouldSkipAppNetworkRefresh(ref)) return;
  await ref
      .refresh(fundProjectListProvider.future)
      .then<void>((_) {}, onError: (Object _) {});
}
