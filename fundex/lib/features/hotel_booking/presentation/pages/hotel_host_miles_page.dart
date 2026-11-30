import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/hotel_models.dart';
import '../providers/hotel_host_miles_provider.dart';
import '../support/hotel_booking_presenter.dart';
import '../support/hotel_detail_route_args.dart';
import '../widgets/hotel_home_card.dart';
import '../widgets/hotel_host_miles_header.dart';
import '../widgets/hotel_state_views.dart';

class HotelHostMilesPage extends ConsumerStatefulWidget {
  const HotelHostMilesPage({
    super.key,
    this.initialCriteria,
    this.scrollController,
    this.active = true,
  });
  final ScrollController? scrollController;
  final bool active;
  final HotelSearchCriteria? initialCriteria;
  @override
  ConsumerState<HotelHostMilesPage> createState() => _HotelHostMilesPageState();
}

class _HotelHostMilesPageState extends ConsumerState<HotelHostMilesPage>
    with WidgetsBindingObserver {
  bool _loadMoreScheduled = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (widget.active &&
        state == AppLifecycleState.resumed &&
        (ModalRoute.of(context)?.isCurrent ?? false)) {
      ref
          .read(hotelHostMilesProvider(widget.initialCriteria).notifier)
          .refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(hotelHostMilesProvider(widget.initialCriteria));
    final controller = ref.read(
      hotelHostMilesProvider(widget.initialCriteria).notifier,
    );
    final hotels = state.hotels;
    final presenter = HotelBookingPresenter(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final list = RefreshIndicator(
      onRefresh: controller.refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: (notice) {
          if (widget.active &&
              notice.depth == 0 &&
              notice.metrics.extentAfter < 400 &&
              hotels.loadMoreError == null &&
              !_loadMoreScheduled) {
            // Layout-induced scroll notifications must not synchronously
            // mutate Riverpod while the widget tree is building.
            _loadMoreScheduled = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _loadMoreScheduled = false;
              if (mounted &&
                  widget.active &&
                  (ModalRoute.of(context)?.isCurrent ?? false)) {
                ref
                    .read(
                      hotelHostMilesProvider(widget.initialCriteria).notifier,
                    )
                    .loadMore();
              }
            });
          }
          return false;
        },
        child: ListView(
          controller: widget.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(18),
          children: [
            HotelHostMilesHeader(
              state: state,
              authenticated:
                  ref.watch(isAuthenticatedProvider).asData?.value == true,
              onLogin: () async {
                await context.push('/login');
                if (mounted) {
                  ref
                      .read(
                        hotelHostMilesProvider(widget.initialCriteria).notifier,
                      )
                      .refresh();
                }
              },
              onRetry: controller.refreshMembership,
              onApply: controller.applyCriteria,
            ),
            if (hotels.error != null)
              HotelInlineErrorNotice(onRetry: controller.refreshHotels),
            if (hotels.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (hotels.hotels.isEmpty && hotels.error == null)
              const HotelEmptyList(),
            for (final hotel in hotels.hotels)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: HotelHomeCard(
                  hotel: hotel,
                  presenter: presenter,
                  hostMilesMode: true,
                  memberRoomLimit:
                      state.tier.valueOrNull?.remainingBookingRooms,
                  onTap: () => context.push(
                    '/hotel-booking/${Uri.encodeComponent(hotel.id)}',
                    extra: HotelDetailRouteArgs(
                      criteria: hotels.criteria,
                      buildingCode: hotel.buildingCode,
                      mode: HotelBookingMode.hostMiles,
                    ),
                  ),
                ),
              ),
            if (hotels.isLoadingMore)
              const Center(child: CircularProgressIndicator())
            else if (hotels.hasMore)
              AppButton(
                label: hotels.loadMoreError == null
                    ? context.l10n.hotelMilesLoadMore
                    : context.l10n.commonRetry,
                onPressed: controller.loadMore,
                variant: AppButtonVariant.text,
              ),
            const SizedBox(height: 16),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
    if (widget.scrollController != null) return list;
    return Scaffold(
      appBar: AppNavigationBar(
        title: context.l10n.homeBookWithMiles,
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
              context.go('/hotel-booking');
            }
          },
        ),
      ),
      body: list,
    );
  }
}
