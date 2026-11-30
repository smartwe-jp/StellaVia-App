import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../member_profile/presentation/widgets/my_page_asset_summary.dart'
    show MyPageHeaderAction;
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeRedesignHeader extends StatelessWidget {
  const HomeRedesignHeader({
    super.key,
    required this.isAuthenticated,
    this.beforeVerification = false,
    required this.unreadCount,
    required this.onLogin,
    required this.onSettings,
    required this.onNotifications,
  });
  final bool isAuthenticated;
  final bool beforeVerification;
  final int unreadCount;
  final VoidCallback onLogin;
  final VoidCallback onSettings;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return ColoredBox(
      color: isAuthenticated
          ? colors.surface
          : colors.background.withValues(alpha: 0),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: beforeVerification ? 52 : 56,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: beforeVerification ? 20 : 16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: FittedBox(
                    alignment: AlignmentDirectional.centerStart,
                    fit: BoxFit.scaleDown,
                    child: beforeVerification
                        ? Text(
                            context.l10n.splashBrandName.toUpperCase(),
                            style: context.appTextTheme.pageTitle.copyWith(
                              fontFamily: 'Jost',
                              fontSize: 15,
                              letterSpacing: 2.4,
                              color: colors.brandPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : StellaviaWordmark(color: colors.primary),
                  ),
                ),
                const SizedBox(width: 12),
                if (beforeVerification)
                  IconButton(
                    tooltip: context.l10n.notificationsTitle,
                    onPressed: onNotifications,
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.zero,
                    icon: Badge(
                      isLabelVisible: unreadCount > 0,
                      backgroundColor: colors.brandPrimaryBright,
                      label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
                      child: SvgPicture.asset(
                        'assets/images/home-unverified-bell.svg',
                        width: 20,
                        height: 26,
                      ),
                    ),
                  )
                else if (isAuthenticated)
                  Badge(
                    isLabelVisible: unreadCount > 0,
                    label: Text(unreadCount > 99 ? '99+' : '$unreadCount'),
                    child: IconButton(
                      tooltip: context.l10n.notificationsTitle,
                      onPressed: onNotifications,
                      icon: Icon(
                        Icons.notifications_none_rounded,
                        color: colors.primary,
                      ),
                    ),
                  )
                else ...[
                  AppButton(
                    label: context.l10n.loginSubmit,
                    onPressed: onLogin,
                    variant: AppButtonVariant.secondary,
                    fullWidth: false,
                    minHeight: 36,
                  ),
                  MyPageHeaderAction(icon: Symbols.settings, onTap: onSettings),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
