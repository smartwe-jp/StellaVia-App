import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../domain/entities/hotel_models.dart';
import '../providers/hotel_booking_providers.dart';
import '../support/hotel_booking_presenter.dart';
import 'hotel_search_conditions_sheet.dart';

class HotelHomeSearch extends ConsumerWidget {
  const HotelHomeSearch({
    super.key,
    required this.criteria,
    required this.onApply,
    this.allowMultiNightBenefits = false,
    this.leadTimeMonths,
    this.remainingBookingRooms,
    this.hints = const [],
    this.showRoomCount = true,
  });
  final bool showRoomCount;
  final List<String> hints;
  final bool allowMultiNightBenefits;
  final int? leadTimeMonths;
  final int? remainingBookingRooms;
  final HotelSearchCriteria criteria;
  final Future<void> Function(HotelSearchCriteria) onApply;

  Future<void> open(BuildContext context, WidgetRef ref) {
    final filters =
        ref.read(hotelBuildingFiltersProvider).valueOrNull ??
        const <HotelBuildingFilter>[];
    final presenter = HotelBookingPresenter(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (_) => HotelSearchConditionsSheet(
        allowMultiNightBenefits: allowMultiNightBenefits,
        leadTimeMonths: leadTimeMonths,
        remainingBookingRooms: remainingBookingRooms,
        hints: hints,
        criteria: criteria,
        presenter: presenter,
        buildingFilters: filters,
        onApply: onApply,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final presenter = HotelBookingPresenter(
      Localizations.localeOf(context).toLanguageTag(),
    );
    ref.watch(hotelBuildingFiltersProvider);
    final l = context.l10n;
    final guests = [
      if (criteria.occupancy > 0) l.hotelSummaryAdults(criteria.occupancy),
      if (criteria.kids > 0) l.hotelSummaryChildren(criteria.kids),
      if (showRoomCount && criteria.roomCount > 0)
        l.hotelSummaryRooms(criteria.roomCount),
    ].join(' · ');
    final colors = context.appColors;
    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.borderSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: const Key('hotel_home_search'),
        onTap: () => open(context, ref),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${presenter.stayRange(criteria)} · ${l.hotelSearchNights(criteria.nights)}',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      guests,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 21,
                backgroundColor: colors.primary,
                child: Icon(Icons.search, color: colors.onDark),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HotelHomeFilters extends StatelessWidget {
  const HotelHomeFilters({
    super.key,
    required this.criteria,
    required this.onApply,
    this.sortByMiles = false,
  });
  final bool sortByMiles;
  final HotelSearchCriteria criteria;
  final Future<void> Function(HotelSearchCriteria) onApply;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ascending = sortByMiles
        ? l.hotelSortMilesAscending
        : l.hotelSortPriceAscending;
    final descending = sortByMiles
        ? l.hotelSortMilesDescending
        : l.hotelSortPriceDescending;
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        PopupMenuButton<HotelPriceSort>(
          initialValue: criteria.priceSort,
          onSelected: (sort) => onApply(criteria.copyWith(priceSort: sort)),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: HotelPriceSort.none,
              child: Text(context.l10n.hotelSortNone),
            ),
            PopupMenuItem(
              value: HotelPriceSort.ascending,
              child: Text(ascending),
            ),
            PopupMenuItem(
              value: HotelPriceSort.descending,
              child: Text(descending),
            ),
          ],
          child: _FilterPill(
            label: switch (criteria.priceSort) {
              HotelPriceSort.none =>
                sortByMiles ? l.hotelSortMiles : l.hotelToolbarSort,
              HotelPriceSort.ascending => ascending,
              HotelPriceSort.descending => descending,
            },
          ),
        ),
        PopupMenuButton<String>(
          initialValue: criteria.area,
          onSelected: (area) => onApply(criteria.copyWith(area: area)),
          itemBuilder: (_) => [
            for (final area in hotelAreaOptions(context))
              PopupMenuItem(value: area.value, child: Text(area.label)),
          ],
          child: _FilterPill(
            label: criteria.area.isEmpty
                ? context.l10n.hotelHomeArea
                : hotelAreaLabel(context, criteria.area),
          ),
        ),
      ],
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 36, minWidth: 100),
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
    decoration: BoxDecoration(
      border: Border.all(color: context.appColors.borderSoft),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(label, style: Theme.of(context).textTheme.labelMedium),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.keyboard_arrow_down, size: 14),
      ],
    ),
  );
}
