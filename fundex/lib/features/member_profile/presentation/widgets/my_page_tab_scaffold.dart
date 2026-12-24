import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../main_shell/presentation/widgets/main_tab_navigation_bar.dart';
import 'my_page_asset_summary.dart' show MyPageHeaderAction;

class MyPageTabScaffold extends StatelessWidget {
  const MyPageTabScaffold({
    super.key,
    required this.unread,
    required this.onNotifications,
    required this.onSettings,
    required this.onRefresh,
    required this.scrollController,
    required this.children,
  });

  final int unread;
  final VoidCallback onNotifications;
  final VoidCallback onSettings;
  final RefreshCallback onRefresh;
  final ScrollController scrollController;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.background,
      appBar: MainTabNavigationBar(
        title: Text(l.mainTabProfile),
        actions: [
          IconButton(
            onPressed: onNotifications,
            tooltip: l.notificationsTitle,
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text(unread > 99 ? '99+' : '$unread'),
              backgroundColor: colors.brandPrimaryBright,
              child: SvgPicture.asset(
                'assets/images/home-unverified-bell.svg',
                width: 20,
                height: 26,
              ),
            ),
          ),
          MyPageHeaderAction(icon: Symbols.settings, onTap: onSettings),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          child: ListView(
            key: const Key('profile_tab_content'),
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 16),
            children: children,
          ),
        ),
      ),
    );
  }
}
