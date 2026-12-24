import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../controllers/hotel_booking_controller.dart';
import '../../domain/entities/hotel_models.dart';
import 'hotel_home_search.dart';
import '../support/hotel_home_text_styles.dart';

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

class HotelHomeNavigationBar extends StatelessWidget
    implements PreferredSizeWidget {
  const HotelHomeNavigationBar({super.key, this.onBack});
  final VoidCallback? onBack;
  @override
  Size get preferredSize => const Size.fromHeight(57);
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                if (onBack != null) BackButton(onPressed: onBack),
                Text(
                  context.l10n.homeFeaturedHotelsTitle,
                  style: HotelHomeTextStyles.pageTitle(context),
                ),
              ],
            ),
          ),
        ),
      ),
      const Divider(height: 1),
    ],
  );
}
