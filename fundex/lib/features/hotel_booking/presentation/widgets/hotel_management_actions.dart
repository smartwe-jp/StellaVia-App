import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../support/hotel_management_styles.dart';

class HotelManagementActions extends StatelessWidget {
  const HotelManagementActions({
    super.key,
    required this.onOrders,
    required this.onCheckIn,
    required this.onCoupons,
    required this.onContacts,
  });
  final VoidCallback onOrders, onCheckIn, onCoupons, onContacts;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final items = [
      ('orders', l.hotelQuickActionOrders, onOrders),
      ('checkin', l.hotelQuickActionCheckIn, onCheckIn),
      ('coupons', l.hotelQuickActionCoupons, onCoupons),
      ('contacts', l.hotelOrderDetailGuestInfo, onContacts),
    ];
    return LayoutBuilder(
      builder: (context, constraints) => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          for (final item in items)
            SizedBox(
              width: (constraints.maxWidth - 10) / 2,
              child: AppCard(
                onTap: item.$3,
                padding: const EdgeInsets.fromLTRB(8, 15, 8, 13),
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  children: [
                    SvgPicture.asset(
                      'assets/images/hotel-management-${item.$1}.svg',
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        context.appColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.$2,
                      textAlign: TextAlign.center,
                      style: HotelManagementStyles.label(
                        context,
                      ).copyWith(fontSize: 13, height: 20 / 13),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
