import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/app_settings_icon.dart';

class MyPageShortcuts extends StatelessWidget {
  const MyPageShortcuts({
    super.key,
    required this.onSummary,
    required this.onFunds,
    required this.onTrades,
    required this.onMember,
    required this.onDocuments,
    required this.onMiles,
    required this.onBookings,
    required this.onSettings,
    required this.onFaq,
  });
  final VoidCallback onSummary,
      onFunds,
      onTrades,
      onMember,
      onDocuments,
      onMiles,
      onBookings,
      onSettings,
      onFaq;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 24,
        children: [
          _Group(l.myPageAssetMenu, [
            ('summary', l.myPageShortcutSummary, onSummary),
            ('funds', l.myPageShortcutFunds, onFunds),
            ('trades', l.secondaryMarketManage, onTrades),
            ('documents', l.myPageShortcutDocuments, onDocuments),
            ('miles', l.myPageShortcutMiles, onMiles),
          ]),
          _Group(l.mainTabHotel, [('bookings', l.mainTabBookings, onBookings)]),
          _Group(l.myPageSupportMenu, [
            ('member', l.menuItemEditProfile, onMember),
            ('security', l.myPageAccountSettings, onSettings),
            ('faq', l.myPageFaqContact, onFaq),
          ]),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group(this.title, this.rows);
  final String title;
  final List<(String, String, VoidCallback)> rows;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          title,
          style: context.appTextTheme.caption.copyWith(
            color: colors.textSecondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Material(
          color: Theme.of(context).brightness == Brightness.dark
              ? colors.surfaceAlt
              : AppColorTokens.travelBorderSoft,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (final row in rows) ...[
                if (row != rows.first)
                  Divider(
                    height: 1,
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                    color: colors.borderSoft,
                  ),
                InkWell(
                  onTap: row.$3,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: Row(
                        spacing: 12,
                        children: [
                          SizedBox.square(
                            dimension: 22,
                            child: Center(
                              child: row.$1 == 'security'
                                  ? const AppSettingsIcon()
                                  : SvgPicture.asset(
                                      switch (row.$1) {
                                        'miles' =>
                                          'assets/images/mypage-shortcut-miles.svg',
                                        'bookings' =>
                                          'assets/images/tab-bookings.svg',
                                        _ =>
                                          'assets/images/mypage-menu-${row.$1}.svg',
                                      },
                                      width: 22,
                                      colorFilter: ColorFilter.mode(
                                        colors.textPrimary,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              row.$2,
                              style: context.appTextTheme.bodyStrong.copyWith(
                                fontSize: 14,
                              ),
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/images/mypage-menu-chevron.svg',
                            width: 16,
                            height: 16,
                            colorFilter: ColorFilter.mode(
                              colors.textSecondary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
