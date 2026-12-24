import 'dart:async';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../app/localization/app_localizations_ext.dart';
import '../features/auth/domain/entities/auth_user.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/host_miles/domain/usecases/load_host_miles_home_usecase.dart';
import '../features/host_miles/presentation/providers/host_miles_providers.dart';
import '../features/hotel_booking/domain/entities/hotel_models.dart';
import '../features/hotel_booking/presentation/controllers/hotel_host_miles_controller.dart';
import '../features/hotel_booking/presentation/pages/hotel_booking_tab_page.dart';
import '../features/hotel_booking/presentation/pages/hotel_detail_page.dart';
import '../features/hotel_booking/presentation/providers/hotel_booking_providers.dart';
import '../features/hotel_booking/presentation/providers/hotel_host_miles_provider.dart';
import '../features/hotel_booking/presentation/support/hotel_booking_presenter.dart';
import '../features/hotel_booking/presentation/support/hotel_detail_route_args.dart';
import '../features/hotel_booking/presentation/widgets/hotel_search_conditions_sheet.dart';
import '../features/member_profile/presentation/support/member_profile_action_guard.dart';
import '../features/member_profile/presentation/widgets/my_page_summary_rank_card.dart';
import '../l10n/app_localizations.dart';
import 'hotel_preview_repository.dart';

class HotelPreview extends StatefulWidget {
  const HotelPreview({super.key, required this.page});
  final HotelPreviewPage page;
  @override
  State<HotelPreview> createState() => _HotelPreviewState();
}

class _HotelPreviewState extends State<HotelPreview> {
  late final criteria = HotelSearchCriteria.initial(DateTime.now()).copyWith(
    occupancy: 2,
    roomCount: widget.page == HotelPreviewPage.quota ? 3 : 1,
    stayBenefit: true,
    area: switch (widget.page) {
      HotelPreviewPage.results => 'kyoto',
      HotelPreviewPage.empty => 'nagano',
      _ => '',
    },
    buildingCode: widget.page == HotelPreviewPage.empty ? '1' : null,
  );
  late final router = GoRouter(
    initialLocation: widget.page == HotelPreviewPage.detail
        ? '/hotel-booking/1'
        : '/hotel-booking',
    routes: [
      GoRoute(
        path: '/profile/miles',
        builder: (context, _) {
          void previewOnly() =>
              AppNotice.show(context, message: context.l10n.hotelMilesPreview);
          return Scaffold(
            appBar: AppNavigationBar.standardBack(
              context,
              title: context.l10n.myPageShortcutMiles,
              onBack: () => context.pop(),
            ),
            body: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                MyPageSummaryRankCard(
                  tier: PreviewMiles.tier,
                  management: true,
                  onRankTap: previewOnly,
                  onExpiryTap: previewOnly,
                ),
                const SizedBox(height: 16),
                Text(context.l10n.hotelMilesPreview),
              ],
            ),
          );
        },
      ),
      GoRoute(
        path: '/hotel-booking',
        builder: (_, __) =>
            _Home(openSearch: widget.page == HotelPreviewPage.search),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) {
              final args = state.extra as HotelDetailRouteArgs?;
              return HotelDetailPage(
                hotelId: state.pathParameters['id']!,
                initialCriteria: args?.criteria ?? criteria,
                mode: HotelBookingMode.hostMiles,
                buildingCode: args?.buildingCode ?? '1',
              );
            },
          ),
        ],
      ),
    ],
  );

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProviderScope(
    overrides: [
      isAuthenticatedProvider.overrideWithValue(const AsyncData(true)),
      currentAuthUserProvider.overrideWith(
        (_) async => const AuthUser(username: 'preview', userId: 1),
      ),
      hotelLocaleLanguageCodeProvider.overrideWithValue('JP'),
      hostMilesRepositoryProvider.overrideWith((_) => PreviewMiles()),
      hotelBookingRepositoryProvider.overrideWith((ref) {
        final l = lookupAppLocalizations(const Locale('ja'));
        return PreviewHotels(widget.page, [
          HotelBuildingFilter(code: '1', name: l.hotelBuildingTypeApartment),
          HotelBuildingFilter(code: '2', name: l.hotelBuildingTypeTownhouse),
        ]);
      }),
      memberProfileActionGuardProvider.overrideWith((_) => _PreviewGuard()),
      hotelHostMilesProvider.overrideWith((ref, seed) {
        final controller = HotelHostMilesController(
          initialCriteria: seed ?? criteria,
          search: ref.watch(searchHotelsUseCaseProvider),
          membership: LoadHostMilesHomeUseCase(
            ref.watch(hostMilesRepositoryProvider),
          ),
          languageCode: 'JP',
          canLoadMembership: true,
        );
        scheduleMicrotask(() {
          if (controller.mounted) unawaited(controller.initialize());
        });
        return controller;
      }),
    ],
    child: MaterialApp.router(
      routerConfig: router,
      locale: const Locale('ja'),
      theme: AppThemeFactory.light(locale: const Locale('ja')),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    ),
  );
}

class _Home extends ConsumerStatefulWidget {
  const _Home({required this.openSearch});
  final bool openSearch;
  @override
  ConsumerState<_Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<_Home> {
  @override
  void initState() {
    super.initState();
    if (widget.openSearch) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openSearch());
    }
  }

  Future<void> _openSearch() async {
    if (!mounted) return;
    final filters = await ref.read(hotelBuildingFiltersProvider.future);
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    final controller = ref.read(hotelHostMilesProvider(null).notifier);
    const tier = PreviewMiles.tier;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => HotelSearchConditionsSheet(
        criteria: ref.read(hotelHostMilesProvider(null)).hotels.criteria,
        presenter: HotelBookingPresenter('ja'),
        buildingFilters: filters,
        allowMultiNightBenefits: true,
        leadTimeMonths: tier.leadTimeMonths,
        remainingBookingRooms: tier.remainingBookingRooms,
        hints: [context.l10n.hotelMilesAdvanceMonths(tier.leadTimeMonths!)],
        onApply: controller.applyCriteria,
      ),
    );
  }

  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: HotelBookingTabPage());
}

class _PreviewGuard implements MemberProfileActionGuard {
  @override
  Future<bool> ensureCompleted(
    BuildContext context, {
    String? actionLabel,
  }) async {
    AppNotice.show(context, message: context.l10n.hotelMilesPreview);
    return false;
  }
}
