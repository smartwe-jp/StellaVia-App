import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'hotel_today_checkin_widgets.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_management_styles.dart';
import '../controllers/hotel_today_checkin_controller.dart';
import '../support/hotel_booking_presenter.dart';

class HotelManagementCheckIns extends StatelessWidget {
  const HotelManagementCheckIns({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onSearch,
    required this.onCheckIn,
  });
  final HotelTodayCheckInState state;
  final Future<void> Function() onRetry;
  final VoidCallback onSearch;
  final ValueChanged<String> onCheckIn;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final presenter = HotelBookingPresenter(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.hotelTodayCheckInTitle,
          style: HotelManagementStyles.nextTitle(context),
        ),
        const SizedBox(height: 12),
        for (final item in state.items) ...[
          if (item != state.items.first) const SizedBox(height: 12),
          HotelTodayCheckInCard(
            item: item,
            presenter: presenter,
            onTap: item.id.isEmpty ? null : () => onCheckIn(item.id),
            onCheckIn: item.id.isEmpty ? null : () => onCheckIn(item.id),
          ),
        ],
        if (!state.hasContent && state.error == null && !state.isLoading)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
            decoration: BoxDecoration(
              color: Color.alphaBlend(
                colors.textPrimary.withValues(alpha: .045),
                colors.surface,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  l.hotelTodayCheckInEmpty,
                  style: context.appTextTheme.bodyMuted.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: onSearch,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    backgroundColor: colors.brandPrimaryDark,
                    foregroundColor: colors.brandWhite,
                  ),
                  child: Text(l.homeFindHotels),
                ),
              ],
            ),
          )
        else if (state.isLoading && !state.hasContent)
          const Center(child: CircularProgressIndicator.adaptive()),
        if (state.error != null)
          TextButton(
            onPressed: onRetry,
            child: Text('${l.hotelLoadFailed} · ${l.commonRetry}'),
          ),
      ],
    );
  }
}
