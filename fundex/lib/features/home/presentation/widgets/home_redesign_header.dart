import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../member_profile/presentation/widgets/my_page_asset_summary.dart'
    show MyPageHeaderAction;
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../notifications/presentation/providers/notifications_providers.dart';
import 'home_menu.dart';

class HomeTabHeader extends ConsumerWidget {
  const HomeTabHeader({super.key, required this.isAuthenticated});
  final bool isAuthenticated;

  @override
  Widget build(BuildContext context, WidgetRef ref) => HomeRedesignHeader(
    isAuthenticated: isAuthenticated,
    unreadCount: isAuthenticated
        ? ref.watch(
            notificationsControllerProvider.select(
              (state) => state.unreadCount,
            ),
          )
        : 0,
    onMenu: () => showHomeMenu(context, ref),
    onLogin: () => context.push('/login'),
    onSettings: () => context.push('/profile/settings'),
    onNotifications: () => context.push('/profile/notifications'),
  );
}

class HomeRedesignHeader extends StatelessWidget {
  const HomeRedesignHeader({
    super.key,
    required this.isAuthenticated,
    required this.unreadCount,
    required this.onMenu,
    this.showGuestActions = false,
    required this.onLogin,
    required this.onSettings,
    required this.onNotifications,
  });
  final bool isAuthenticated;
  final int unreadCount;
  final VoidCallback onMenu;
  final bool showGuestActions;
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
          height: isAuthenticated ? 52 : 56,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isAuthenticated ? 20 : 16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: FittedBox(
                    alignment: AlignmentDirectional.centerStart,
                    fit: BoxFit.scaleDown,
                    child: StellaviaWordmark(color: colors.primary),
                  ),
                ),
                const SizedBox(width: 12),
                if (isAuthenticated)
                  IconButton(
                    tooltip: context.l10n.notificationsTitle,
                    onPressed: onNotifications,
                    alignment: Alignment.center,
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
                else if (showGuestActions) ...[
                  AppButton(
                    label: context.l10n.loginSubmit,
                    onPressed: onLogin,
                    variant: AppButtonVariant.secondary,
                    fullWidth: false,
                    minHeight: 36,
                  ),
                  MyPageHeaderAction(icon: Symbols.settings, onTap: onSettings),
                ],
                IconButton(
                  tooltip: context.l10n.menuTitle,
                  onPressed: onMenu,
                  icon: Icon(Icons.menu, color: colors.primary, size: 26),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
