import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

/// Root tab chrome. Each tab owns its scroll and reveal behavior.
class MainTabNavigationBar extends StatelessWidget
    implements PreferredSizeWidget {
  const MainTabNavigationBar({
    super.key,
    required this.title,
    this.titleStyle,
    this.backgroundColor,
    this.onBack,
    this.actions = const [],
  });

  static const size = Size.fromHeight(52);
  static const horizontalPadding = 20.0;

  final Widget title;
  final TextStyle? titleStyle;
  final Color? backgroundColor;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Size get preferredSize => size;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return ColoredBox(
      color: backgroundColor ?? colors.surface,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: size.height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Row(
              children: [
                if (onBack != null) BackButton(onPressed: onBack),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: FittedBox(
                      alignment: AlignmentDirectional.centerStart,
                      fit: BoxFit.scaleDown,
                      child: DefaultTextStyle(
                        style: (titleStyle ?? context.appTextTheme.pageTitle)
                            .copyWith(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                        child: title,
                      ),
                    ),
                  ),
                ),
                ...actions,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
