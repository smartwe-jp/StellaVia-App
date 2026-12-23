import 'dart:convert';
import 'package:company_api_runtime/company_api_runtime.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/config/app_environment.dart';
import '../app/config/app_flavor.dart';
import '../app/config/environment_provider.dart';
import '../app/localization/app_localizations_ext.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/member_profile/presentation/pages/member_profile_edit_flow_page.dart';
import '../features/member_profile/presentation/pages/personal_application_received_page.dart';
import '../features/member_profile/presentation/pages/personal_review_modal.dart';
import '../features/member_profile/presentation/pages/personal_verification_complete_page.dart';
import '../features/member_profile/presentation/support/personal_review_status.dart';
import '../features/guest_onboarding/presentation/providers/welcome_campaign_provider.dart';
import '../features/guest_onboarding/data/welcome_campaign.dart';
import '../app/localization/app_locale_providers.dart';
import '../features/member_profile/presentation/providers/member_profile_providers.dart';
import '../features/member_profile/presentation/support/member_profile_edit_step_presenter.dart';
import '../features/settings/presentation/providers/settings_content_providers.dart';
import '../features/settings/presentation/providers/settings_two_factor_providers.dart';
import '../features/settings/presentation/support/settings_operating_company_content.dart';
import '../l10n/app_localizations.dart';
import 'verification_images.dart';
import 'verification_repository.dart';
import 'verification_scenario.dart';

class VerificationPreview extends StatefulWidget {
  const VerificationPreview({
    super.key,
    required this.page,
    required this.images,
  });
  final String page;
  final VerificationImages images;
  @override
  State<VerificationPreview> createState() => _VerificationPreviewState();
}

class _VerificationPreviewState extends State<VerificationPreview> {
  final pending = ValueNotifier(false);
  bool failFirst = const bool.fromEnvironment('VERIFY_FAIL_ONCE');
  late final router = GoRouter(
    initialLocation: widget.page == 'menu'
        ? '/home'
        : '/home/${VerificationScenario.parse(widget.page).id}',
    overridePlatformDefaultLocation: true,
    routes: [
      GoRoute(
        path: '/home',
        builder: (context, _) => _menu(context),
        routes: [
          GoRoute(
            path: ':page',
            pageBuilder: (context, state) {
              final id = state.pathParameters['page']!;
              final scenario = id == 'verification'
                  ? VerificationScenario.pending
                  : VerificationScenario.parse(id);
              final rejected = scenario == VerificationScenario.rejected;
              final modal =
                  rejected || scenario == VerificationScenario.pending;
              final l = context.l10n;
              if (scenario == VerificationScenario.approved) {
                return MaterialPage<void>(
                  key: state.pageKey,
                  fullscreenDialog: true,
                  child: PersonalVerificationCompletePage(
                    miles: 3000,
                    campaign: l.personalApprovedSampleCampaign,
                    onFunds: () => AppNotice.show(
                      context,
                      message:
                          '${l.verificationPreviewTitle} · ${l.personalApprovedFunds}',
                    ),
                  ),
                );
              }
              return MaterialPage<void>(
                key: state.pageKey,
                fullscreenDialog: modal,
                child: modal
                    ? PersonalReviewModal(
                        status: rejected
                            ? PersonalReviewStatus.rejected
                            : PersonalReviewStatus.pending,
                        registerTime: '2026-12-12 10:05',
                        baseinfoTime: '2026-12-12 14:20',
                        reasons: rejected
                            ? [
                                l.personalAuditSamplePhoto,
                                l.personalAuditSampleAddress,
                              ]
                            : const [],
                        onReapply: () => context.push('/home/03-02'),
                        onOpen: (_, title) => AppNotice.show(
                          context,
                          message: '${l.verificationPreviewTitle} · $title',
                        ),
                      )
                    : _PreviewFlow(
                        scenario: scenario,
                        images: widget.images,
                        failFirst: failFirst,
                        onSubmitted: () => pending.value = true,
                      ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/auth/real-person',
        builder: (context, _) => _faceResult(context),
      ),
    ],
  );

  @override
  void dispose() {
    router.dispose();
    pending.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    routerConfig: router,
    debugShowCheckedModeBanner: false,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('ja'),
    theme: AppThemeFactory.light(locale: const Locale('ja')),
  );

  Widget _menu(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.verificationPreviewTitle)),
      body: SafeArea(
        child: ListView(
          children: [
            ListTile(title: Text(l.verificationPreviewHint)),
            ValueListenableBuilder(
              valueListenable: pending,
              builder: (context, value, _) => value
                  ? ListTile(
                      leading: const Icon(Icons.hourglass_top),
                      title: Text(l.memberProfileOverviewStatusPending),
                    )
                  : const SizedBox.shrink(),
            ),
            for (final scenario in VerificationScenario.values)
              ListTile(
                leading: Icon(
                  scenario == VerificationScenario.camera
                      ? Icons.camera_alt_outlined
                      : Icons.play_circle_outline,
                ),
                title: Text(switch (scenario) {
                  VerificationScenario.guide => l.personalGuideNav,
                  VerificationScenario.camera => l.documentCameraTitle,
                  VerificationScenario.approved => l.personalApprovedTitle,
                  VerificationScenario.pending => l.personalAuditPendingTitle,
                  VerificationScenario.rejected =>
                    l.personalAuditRetryTitle.replaceAll('\n', ' '),
                  VerificationScenario.bank => l.personalBankTitle,
                  VerificationScenario.consent => l.personalReviewTitle,
                  VerificationScenario.received =>
                    l.personalReceivedTitle.replaceAll('\n', ' '),
                  _ => memberProfileEditStepTitle(
                    l,
                    scenario.step,
                    plain: true,
                  ),
                }),
                trailing: Text(scenario.id),
                onTap: () {
                  pending.value = false;
                  context.push('/home/${scenario.id}');
                },
              ),
            const Divider(),
            StatefulBuilder(
              builder: (context, update) => SwitchListTile(
                title: Text(l.verificationPreviewFailOnce),
                value: failFirst,
                onChanged: (v) => update(() => failFirst = v),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _faceResult(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.verificationPreviewTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(l.memberProfileStep5RealPersonTitle),
            const SizedBox(height: 24),
            AppButton(
              label: l.memberProfileOverviewStatusVerified,
              onPressed: () => context.pop(true),
            ),
            TextButton(
              onPressed: () {
                context.pop(false);
                AppNotice.show(
                  context,
                  message: l.memberProfileOverviewStatusFailed,
                );
              },
              child: Text(l.memberProfileOverviewStatusFailed),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewFlow extends StatefulWidget {
  const _PreviewFlow({
    required this.scenario,
    required this.images,
    required this.failFirst,
    required this.onSubmitted,
  });
  final VerificationScenario scenario;
  final VerificationImages images;
  final bool failFirst;
  final VoidCallback onSubmitted;
  @override
  State<_PreviewFlow> createState() => _PreviewFlowState();
}

class _PreviewFlowState extends State<_PreviewFlow> {
  final urls = <String>[];
  late final profile = widget.scenario.seed();
  late final repo = VerificationRepository(
    profile,
    (bytes) {
      if (!mounted) throw StateError('Expired preview');
      final url = widget.images.store(bytes);
      urls.add(url);
      return url;
    },
    failNextSubmission: widget.failFirst,
    onSubmitted: widget.onSubmitted,
  );

  @override
  void dispose() {
    widget.images.discard(urls);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProviderScope(
    key: ValueKey(widget.scenario),
    overrides: [
      appEnvironmentProvider.overrideWithValue(
        EnvironmentFactory.fromFlavor(
          AppFlavor.dev,
          memberApiBaseUrlOverride: previewImageBase,
        ),
      ),
      memberProfileRepositoryProvider.overrideWithValue(repo),
      welcomeCampaignProvider.overrideWith(
        (_) async => WelcomeCampaign.parse(
          jsonEncode({
            'enabled': true,
            resolveApiLanguageTagForLocale(Localizations.localeOf(context)): {
              'intro': context.l10n.guestWelcomeOfferIntro,
              'reward': context.l10n.guestWelcomeOfferReward,
            },
          }),
        ),
      ),
      currentAuthUserProvider.overrideWith((_) async => null),
      settingsRemoteVerificationStatusProvider.overrideWith(
        (_) async => AuthMemberLoginIndexDto.fromJson({'phone': profile.phone}),
      ),
      settingsRealPersonVerifiedProvider.overrideWith(
        (_) async => profile.faceVerified,
      ),
      settingsOperatingCompanyContentProvider.overrideWith(
        (_, locale) async => SettingsOperatingCompanyContent.fromJson(const {}),
      ),
    ],
    child: widget.scenario == VerificationScenario.received
        ? const PersonalApplicationReceivedPage()
        : MemberProfileEditFlowPage(
            initialStep: widget.scenario.step,
            showIntro: widget.scenario == VerificationScenario.guide,
            startWithCamera: widget.scenario == VerificationScenario.camera,
          ),
  );
}
