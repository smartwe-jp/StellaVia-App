import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/host_fund_management.dart';

class HostFundCategories extends StatelessWidget {
  const HostFundCategories({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final HostFundTab value;
  final ValueChanged<HostFundTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final theme = Theme.of(context);
    final idle = theme.brightness == Brightness.dark
        ? colors.surfaceAlt
        : AppColorTokens.travelBorderSoft;
    const tabs = HostFundTab.values;

    Widget button(HostFundTab tab) {
      final selected = value == tab;
      return Expanded(
        child: Semantics(
          selected: selected,
          child: TextButton(
            onPressed: () => onChanged(tab),
            style: TextButton.styleFrom(
              minimumSize: const Size(0, 38),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              backgroundColor: selected ? colors.brandPrimaryBright : idle,
              foregroundColor: selected
                  ? colors.brandWhite
                  : colors.textPrimary,
              textStyle: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            child: Text(tab.label(context.l10n), textAlign: TextAlign.center),
          ),
        ),
      );
    }

    return ColoredBox(
      color: colors.surface,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          spacing: 4,
          children: [
            for (var i = 0; i < tabs.length; i += 2)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 4,
                  children: [
                    button(tabs[i]),
                    if (i + 1 < tabs.length)
                      button(tabs[i + 1])
                    else
                      const Spacer(),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
