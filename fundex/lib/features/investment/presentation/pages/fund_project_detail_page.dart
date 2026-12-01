import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../support/investment_verification_guard.dart';
import '../../../../app/config/environment_provider.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/fund_project.dart';
import '../providers/fund_project_favorite_providers.dart';
import '../providers/fund_project_providers.dart';
import '../support/fund_project_detail_view_data.dart';
import '../widgets/fund_project_web_content.dart';
import '../widgets/fund_project_web_navigation.dart';

class FundProjectDetailPage extends ConsumerStatefulWidget {
  const FundProjectDetailPage({super.key, required this.projectId});

  final String projectId;

  @override
  ConsumerState<FundProjectDetailPage> createState() =>
      _FundProjectDetailPageState();
}

class _FundProjectDetailPageState extends ConsumerState<FundProjectDetailPage> {
  bool _webNavigationVisible = true;
  bool _didRequestInitialRefresh = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didRequestInitialRefresh) {
      return;
    }
    _didRequestInitialRefresh = true;
    _refreshInitialDetailData();
  }

  void _refreshInitialDetailData() {
    final projectId = widget.projectId;
    ref.invalidate(fundProjectDetailProvider(projectId));
    ref.invalidate(fundProjectApplyDetailProvider(projectId));
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
      return;
    }
    context.go('/funds');
  }

  Future<void> _shareFundProject(FundProject project) {
    final title = project.projectName.trim();
    final url = _buildFundProjectShareUrl(
      baseUrl: ref.read(oaApiBaseUrlProvider),
      projectId: widget.projectId,
    );
    final text = title.isEmpty ? url : '$title\n$url';
    return AppShare.shareText(
      context,
      text: text,
      title: title,
      subject: title,
      unavailableNotice: context.l10n.fundDetailShareFailedNotice,
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectId = widget.projectId;
    final detailAsync = ref.watch(fundProjectDetailProvider(projectId));
    final applyDetailAsync = ref.watch(
      fundProjectApplyDetailProvider(projectId),
    );
    final isAuthenticated =
        ref.watch(isAuthenticatedProvider).asData?.value ?? false;
    final favoriteProjectIds = ref.watch(
      fundProjectFavoritesControllerProvider,
    );
    final favoriteAddedMessage = context.l10n.favoriteAddedToast;
    final favoriteRemovedMessage = context.l10n.favoriteRemovedToast;

    FundDetailStickyActionBar buildActionBar(FundProject project) =>
        FundDetailStickyActionBar(
          label: resolveFundDetailActionLabel(context, project),
          enabled: isFundDetailActionEnabled(project),
          onTap: () => openFundApplication(
            context,
            ref,
            projectId,
            isAuthenticated: isAuthenticated,
          ),
        );
    final environment = ref.watch(appEnvironmentProvider);
    final project = detailAsync.asData?.value;
    final favoriteProjectId = project?.id.trim().isNotEmpty == true
        ? project!.id.trim()
        : projectId;
    final isFavorite = favoriteProjectIds.contains(favoriteProjectId);
    final webOrigin = environment.isProduction
        ? Uri.https('stellavia.co.jp')
        : Uri.parse(environment.oaApiBaseUrl);
    final uri = webOrigin.replace(pathSegments: ['app', 'fund', projectId]);
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: FundProjectWebNavigation(
        visible: _webNavigationVisible,
        isFavorite: isFavorite,
        onBack: _handleBack,
        onFavorite: () {
          ref
              .read(fundProjectFavoritesControllerProvider.notifier)
              .toggleFavorite(favoriteProjectId);
          AppNotice.show(
            context,
            message: isFavorite ? favoriteRemovedMessage : favoriteAddedMessage,
          );
        },
        onShare: project == null ? null : () => _shareFundProject(project),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: FundProjectWebContent(
          key: ValueKey(uri),
          uri: uri,
          onNavigationVisibilityChanged: (visible) {
            if (mounted && visible != _webNavigationVisible) {
              setState(() => _webNavigationVisible = visible);
            }
          },
        ),
      ),
      bottomNavigationBar:
          project != null &&
              applyDetailAsync.hasValue &&
              !applyDetailAsync.hasError &&
              !applyDetailAsync.isLoading
          ? buildActionBar(project)
          : SafeArea(
              top: false,
              child: SizedBox(
                height: 56,
                child: Center(
                  child: detailAsync.hasError || applyDetailAsync.hasError
                      ? TextButton(
                          onPressed: _refreshInitialDetailData,
                          child: Text(context.l10n.fundListRetry),
                        )
                      : const AppLoadingIndicator(),
                ),
              ),
            ),
    );
  }
}

String _buildFundProjectShareUrl({
  required String baseUrl,
  required String projectId,
}) {
  final normalizedProjectId = projectId.trim();
  final uri = Uri.tryParse(baseUrl.trim());
  if (uri == null || uri.scheme.isEmpty || uri.host.isEmpty) {
    return 'https://stellavia.co.jp/fund/$normalizedProjectId';
  }
  return uri.replace(path: '/fund/$normalizedProjectId', query: '').toString();
}
