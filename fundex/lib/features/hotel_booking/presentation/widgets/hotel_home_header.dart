import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../controllers/hotel_booking_controller.dart';
import '../../domain/entities/hotel_models.dart';
import 'hotel_home_search.dart';

class HotelHomeHeader extends StatelessWidget {
  const HotelHomeHeader({
    super.key,
    required this.state,
    required this.onApply,
  });
  final HotelBookingState state;
  final Future<void> Function(HotelSearchCriteria) onApply;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HotelHomeSearch(criteria: state.criteria, onApply: onApply),
            const SizedBox(height: 16),
            HotelHomeFilters(criteria: state.criteria, onApply: onApply),
            const SizedBox(height: 8),
            if (!state.isLoading && state.error == null)
              Text(
                context.l10n.hotelHomeResults(state.totalCount),
                style: Theme.of(context).textTheme.labelLarge,
              ),
          ],
        ),
      ),
    ],
  );
}
