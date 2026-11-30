import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../support/fund_project_status_style.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/network/app_network_connectivity_providers.dart';
import '../../domain/entities/fund_project.dart';
import '../../../main_shell/presentation/providers/main_shell_providers.dart';
import '../../../main_shell/presentation/widgets/main_shell_chrome_visibility.dart';
import '../../../main_shell/presentation/widgets/main_shell_tab_refresh_scope.dart';
import '../providers/fund_project_favorite_providers.dart';
import '../providers/fund_project_providers.dart';
import '../support/fund_project_gain_type_label.dart';
import '../support/fund_project_yield_display.dart';
import '../widgets/fund_list_card.dart';
import '../widgets/fund_list_empty_state.dart';

enum _FundListFilter {
  all,
  upcoming,
  opening,
  completed,
  operating,
  operatingEnded,
  favorites,
}

extension on _FundListFilter {
  int? get projectStatusCode {
    switch (this) {
      case _FundListFilter.all:
        return null;
      case _FundListFilter.upcoming:
        return 0;
      case _FundListFilter.opening:
        return 1;
      case _FundListFilter.completed:
        return 7;
      case _FundListFilter.operating:
        return 4;
      case _FundListFilter.operatingEnded:
        return 5;
      case _FundListFilter.favorites:
        return null;
    }
  }
}

class _FundListFilterOption {
  const _FundListFilterOption({
    required this.filter,
    required this.label,
    this.style = AppFilterBarItemStyle.primary,
    this.leadingIcon,
  });

  final _FundListFilter filter;
  final String label;
  final AppFilterBarItemStyle style;
  final IconData? leadingIcon;
}

class InvestmentTabPage extends ConsumerStatefulWidget {
  const InvestmentTabPage({super.key}) : _standalone = false;
  const InvestmentTabPage.standalone({super.key}) : _standalone = true;

  final bool _standalone;

  @override
  ConsumerState<InvestmentTabPage> createState() => _InvestmentTabPageState();
}

class _InvestmentTabPageState extends ConsumerState<InvestmentTabPage> {
  final ScrollController _scrollController = ScrollController();
  _FundListFilter _selectedFilter = _FundListFilter.all;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  _FundListFilter get _effectiveSelectedFilter =>
      _selectedFilter == _FundListFilter.completed
      ? _FundListFilter.all
      : _selectedFilter;

  List<_FundListFilterOption> _buildFilterOptions(BuildContext context) {
    final l10n = context.l10n;
    return <_FundListFilterOption>[
      _FundListFilterOption(
        filter: _FundListFilter.all,
        label: l10n.fundListFilterAll,
      ),
      _FundListFilterOption(
        filter: _FundListFilter.upcoming,
        label: l10n.fundListFilterUpcoming,
      ),
      _FundListFilterOption(
        filter: _FundListFilter.opening,
        label: l10n.fundListFilterOpen,
      ),
      _FundListFilterOption(
        filter: _FundListFilter.operating,
        label: l10n.fundListFilterOperating,
      ),
      _FundListFilterOption(
        filter: _FundListFilter.operatingEnded,
        label: l10n.fundListFilterOperatingEnded,
      ),
      _FundListFilterOption(
        filter: _FundListFilter.favorites,
        label: l10n.fundListFilterFavorites,
        style: AppFilterBarItemStyle.accent,
        leadingIcon: Icons.star_rounded,
      ),
    ];
  }

  Future<void> _refreshProjects() async {
    if (shouldSkipAppNetworkRefresh(ref)) {
      return;
    }
    ref.invalidate(fundProjectListProvider);
    await ref.read(fundProjectListProvider.future);
  }

  List<FundProject> _applyFilter(
    List<FundProject> projects,
    Set<String> favoriteIds,
  ) {
    final effectiveFilter = _effectiveSelectedFilter;
    if (effectiveFilter == _FundListFilter.favorites) {
      return projects
          .where(
            (FundProject project) => favoriteIds.contains(project.id.trim()),
          )
          .toList(growable: false);
    }
    final statusCode = effectiveFilter.projectStatusCode;
    if (statusCode == null) {
      return projects;
    }
    return projects
        .where((FundProject project) => project.projectStatus == statusCode)
        .toList(growable: false);
  }

  String _formatCurrency(int? amount, NumberFormat formatter) {
    if (amount == null) {
      return '-';
    }
    return formatter.format(amount);
  }

  String _formatProgressPercent(double? ratio) {
    if (ratio == null || !ratio.isFinite) {
      return '--';
    }
    final percentage = ratio * 100;
    final truncated = (percentage * 100).truncate() / 100;
    return '${truncated.toStringAsFixed(2)}%';
  }

  DateTime? _parseDateTime(String? raw) {
    if (raw == null || raw.trim().isEmpty) {
      return null;
    }
    final normalized = raw.trim().replaceAll(' ', 'T');
    return DateTime.tryParse(normalized);
  }

  String _formatDateForLocale(DateTime value, Locale locale) {
    final languageCode = locale.languageCode;
    if (languageCode == 'ja') {
      return DateFormat.yMMMMd('ja').format(value);
    }
    if (languageCode == 'zh') {
      return DateFormat.yMd('zh').format(value);
    }
    return DateFormat.yMMMd(locale.toLanguageTag()).format(value);
  }

  List<Color> _heroGradient(BuildContext context, int? status) {
    final colors = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final openAccentColor = isDark
        ? colors.primaryAlt
        : Color.alphaBlend(
            colors.brandPrimaryDark.withValues(alpha: 0.20),
            colors.primary,
          );
    switch (status) {
      case 4: // 运用中
        return <Color>[colors.infoForeground, colors.primary];
      case 5: // 运用结束
        return <Color>[colors.heroMiddle, colors.heroEnd];
      case 1: // 募集中
        return <Color>[colors.brandPrimaryDark, openAccentColor];
      case 0: // 募集前
        return <Color>[colors.heroStart, colors.heroEnd];
      case 3: // 募集结束
        return <Color>[colors.heroMiddle, colors.heroEnd];
      case 7: // 募集完成
        return <Color>[colors.brandPrimaryDark, colors.primary];
      case 2: // 募集失败
        return <Color>[colors.dangerForeground, colors.danger];
      default:
        return <Color>[colors.heroMiddle, colors.heroEnd];
    }
  }

  String _resolveMethodLabel(BuildContext context, String? gainType) {
    return resolveFundProjectGainTypeLabel(context, gainType);
  }

  ({String label, bool isOpeningDate}) _resolveAmountBanner(
    BuildContext context,
    FundProject project,
    NumberFormat currencyFormatter,
  ) {
    final l10n = context.l10n;
    if (project.projectStatus == 0) {
      final openDate =
          _parseDateTime(project.offeringStartDatetime) ??
          _parseDateTime(project.scheduledStartDate);
      if (openDate != null) {
        final text = _formatDateForLocale(
          openDate,
          Localizations.localeOf(context),
        );
        return (label: l10n.fundListOpenStartAt(text), isOpeningDate: true);
      }
    }

    final amount = _formatCurrency(
      project.seniorInvestorApplication,
      currencyFormatter,
    );
    final progress = _formatProgressPercent(project.seniorRate);
    return (
      label: l10n.fundListAppliedAmount(amount, progress),
      isOpeningDate: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final appText = context.appTextTheme;
    final locale = Localizations.localeOf(context);
    final currencyFormatter = NumberFormat.currency(
      locale: locale.toLanguageTag(),
      symbol: '¥',
      decimalDigits: 0,
    );
    final favoriteAddedMessage = l10n.favoriteAddedToast;
    final favoriteRemovedMessage = l10n.favoriteRemovedToast;
    final favoriteProjectIds = ref.watch(
      fundProjectFavoritesControllerProvider,
    );

    final asyncProjects = ref.watch(fundProjectListProvider);
    final filterOptions = _buildFilterOptions(context);

    Widget wrapList(Widget child) => widget._standalone
        ? child
        : MainShellTabRefreshScope(
            tabIndex: MainShellTab.investment.index,
            onRefresh: _refreshInvestmentTab,
            scrollController: _scrollController,
            child: child,
          );

    Widget wrapHeader(Widget child) =>
        widget._standalone ? child : MainShellChromeVisibility(child: child);

    final content = AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: colors.surface.withValues(alpha: 0),
      ),
      child: ColoredBox(
        color: colors.surface,
        child: SafeArea(
          child: ColoredBox(
            color: colors.background,
            child: wrapList(
              Container(
                key: const Key('investment_tab_content'),
                color: colors.background,
                child: Column(
                  children: <Widget>[
                    wrapHeader(
                      Container(
                        width: double.infinity,
                        color: colors.surface,
                        padding: const EdgeInsets.fromLTRB(0, 14, 0, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            if (!widget._standalone)
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                ),
                                child: Text(
                                  l10n.fundListTitle,
                                  style: appText.pageTitle.copyWith(
                                    color: colors.textPrimary,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 10),
                            AppFilterBar<_FundListFilter>(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              value: _effectiveSelectedFilter,
                              onChanged: (_FundListFilter value) {
                                setState(() {
                                  _selectedFilter = value;
                                });
                              },
                              items: filterOptions
                                  .map(
                                    (_FundListFilterOption option) =>
                                        AppFilterBarItem<_FundListFilter>(
                                          value: option.filter,
                                          label: option.label,
                                          style: option.style,
                                          leadingIcon: option.leadingIcon,
                                        ),
                                  )
                                  .toList(growable: false),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Divider(height: 1, thickness: 1, color: colors.border),
                    Expanded(
                      child: asyncProjects.when(
                        skipError: true,
                        loading: () => const Center(
                          child: CircularProgressIndicator.adaptive(),
                        ),
                        error: (Object error, StackTrace stackTrace) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    l10n.fundListLoadError,
                                    textAlign: TextAlign.center,
                                    style: appText.bodyMuted.copyWith(
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: UiTokens.spacing12),
                                  OutlinedButton(
                                    onPressed: () =>
                                        ref.invalidate(fundProjectListProvider),
                                    child: Text(l10n.fundListRetry),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        data: (List<FundProject> projects) {
                          final visibleProjects = _applyFilter(
                            projects,
                            favoriteProjectIds,
                          );
                          if (visibleProjects.isEmpty) {
                            return RefreshIndicator(
                              onRefresh: _refreshProjects,
                              child: ListView(
                                controller: _scrollController,
                                physics: const AlwaysScrollableScrollPhysics(),
                                children: <Widget>[
                                  FundListEmptyState(
                                    isPreparing:
                                        projects.isEmpty &&
                                        _effectiveSelectedFilter ==
                                            _FundListFilter.all,
                                  ),
                                ],
                              ),
                            );
                          }

                          return RefreshIndicator(
                            onRefresh: _refreshProjects,
                            child: ListView.separated(
                              controller: _scrollController,
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                14,
                                16,
                                20,
                              ),
                              itemCount: visibleProjects.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (BuildContext context, int index) {
                                final project = visibleProjects[index];
                                final projectId = project.id.trim();
                                final heroGradient = _heroGradient(
                                  context,
                                  project.projectStatus,
                                );
                                final statusLabel = fundProjectStatusLabel(
                                  context.l10n,
                                  project.projectStatus,
                                );
                                final gainType = _resolveMethodLabel(
                                  context,
                                  project.gainType,
                                );
                                final minimumInvestmentText =
                                    resolveMinimumInvestmentText(
                                      context,
                                      project,
                                      locale,
                                    );
                                final periodText = resolvePeriodValue(project);

                                return FundListCard(
                                  project: project,
                                  isFavorite: favoriteProjectIds.contains(
                                    projectId,
                                  ),
                                  heroGradient: heroGradient,
                                  statusLabel: statusLabel,
                                  methodLabel: project.offeringMethod ?? '--',
                                  gainTypeLabel: gainType,

                                  fundingTargetText: _formatCurrency(
                                    project.seniorInvestorTotal,
                                    currencyFormatter,
                                  ),
                                  banner: _resolveAmountBanner(
                                    context,
                                    project,
                                    currencyFormatter,
                                  ),
                                  annualYieldText:
                                      resolveFundProjectYieldDisplay(project),
                                  periodValueText: periodText,
                                  minimumInvestmentText: minimumInvestmentText,
                                  onFavoriteTap: () {
                                    ref
                                        .read(
                                          fundProjectFavoritesControllerProvider
                                              .notifier,
                                        )
                                        .toggleFavorite(projectId);
                                  },
                                  favoriteAddedMessage: favoriteAddedMessage,
                                  favoriteRemovedMessage:
                                      favoriteRemovedMessage,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!widget._standalone) return content;
    return Scaffold(
      appBar: AppNavigationBar(
        title: l10n.fundListTitle,
        backgroundColor: colors.surface,
        foregroundColor: colors.textPrimary,
        leading: AppNavigationIconButton(
          icon: Icons.arrow_back_rounded,
          backgroundColor: colors.surface.withValues(alpha: 0),
          foregroundColor: colors.textPrimary,
          onTap: () => context.pop(),
        ),
      ),
      body: content,
    );
  }
}

Future<void> _refreshInvestmentTab(WidgetRef ref) async {
  if (shouldSkipAppNetworkRefresh(ref)) {
    return;
  }
  ref.invalidate(fundProjectListProvider);
  await ref.refresh(fundProjectListProvider.future).then((_) {});
}
