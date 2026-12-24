import 'package:flutter/material.dart';

import 'app_theme_extensions.dart';
import 'ui_tokens.dart';

class AppMenuSection extends StatelessWidget {
  const AppMenuSection({
    super.key,
    required this.title,
    required this.children,
    this.grouped = false,
  });

  final String title;
  final List<Widget> children;
  final bool grouped;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Text(
              title,
              style: appText.bodyStrong.copyWith(
                color: colors.textTertiary,
                letterSpacing: 1,
              ),
            ),
          ),
          if (grouped)
            _GroupedMenu(
              child: Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(UiTokens.radius16),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (var i = 0; i < children.length; i++) ...[
                      if (i > 0)
                        Divider(
                          height: 1,
                          thickness: 1,
                          indent: 16,
                          endIndent: 16,
                          color: colors.borderSoft,
                        ),
                      children[i],
                    ],
                  ],
                ),
              ),
            )
          else
            ...children,
        ],
      ),
    );
  }
}

class _GroupedMenu extends InheritedWidget {
  const _GroupedMenu({required super.child});

  @override
  bool updateShouldNotify(_GroupedMenu oldWidget) => false;
}

class AppMenuItem extends StatelessWidget {
  const AppMenuItem({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    this.iconBackgroundColor,
    this.iconForegroundColor,
    this.showChevron = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? iconBackgroundColor;
  final Color? iconForegroundColor;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    final appText = theme.appTextTheme;
    final effectiveIconBackgroundColor =
        iconBackgroundColor ?? colors.surfaceAlt;
    final effectiveIconForegroundColor =
        iconForegroundColor ?? colors.textSecondary;

    final grouped =
        context.dependOnInheritedWidgetOfExactType<_GroupedMenu>() != null;
    final radius = BorderRadius.circular(UiTokens.radius12);
    final row = InkWell(
      borderRadius: grouped ? null : radius,
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: grouped
            ? null
            : BoxDecoration(
                borderRadius: radius,
                border: Border.all(color: colors.border),
              ),
        child: Row(
          children: <Widget>[
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: effectiveIconBackgroundColor,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, size: 16, color: effectiveIconForegroundColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: appText.cardTitle.copyWith(color: colors.textPrimary),
              ),
            ),
            if (trailing != null) ...<Widget>[
              trailing!,
              if (showChevron) const SizedBox(width: 8),
            ],
            if (showChevron)
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: colors.textTertiary,
              ),
          ],
        ),
      ),
    );
    if (grouped) return row;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(color: colors.surface, borderRadius: radius, child: row),
    );
  }
}
