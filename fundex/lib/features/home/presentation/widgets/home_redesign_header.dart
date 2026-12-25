import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';
import '../../../main_shell/presentation/widgets/main_tab_navigation_bar.dart';
import '../../../member_profile/presentation/widgets/my_page_asset_summary.dart'
    show MyPageHeaderAction;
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
    onMenu: (button) => showHomeMenu(context, ref, button),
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
  final ValueChanged<BuildContext> onMenu;
  final bool showGuestActions;
  final VoidCallback onLogin;
  final VoidCallback onSettings;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return MainTabNavigationBar(
      title: StellaviaWordmark(color: colors.primary),
      backgroundColor: isAuthenticated
          ? colors.surface
          : colors.background.withValues(alpha: 0),
      actions: [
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
        Builder(
          builder: (button) => IconButton(
            tooltip: context.l10n.menuTitle,
            onPressed: () => onMenu(button),
            icon: Icon(Icons.menu, color: colors.primary, size: 26),
          ),
        ),
      ],
    );
  }
}
