import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class PersonalFieldPair extends StatelessWidget {
  const PersonalFieldPair({
    super.key,
    required this.first,
    required this.second,
  });
  final Widget first, second;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 280 * scale) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 14,
            children: [first, second],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 10,
          children: [
            Expanded(child: first),
            Expanded(child: second),
          ],
        );
      },
    );
  }
}

class PersonalSexOptions extends StatelessWidget {
  const PersonalSexOptions({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
  });
  final int? value;
  final List<DropdownMenuItem<int>> items;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(
          label: l.memberProfileSexLabel,
          requiredLabel: l.corpFormRequired,
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          children: [
            for (final item in items)
              ChoiceChip(
                label: item.child,
                selected: value == item.value,
                onSelected: item.enabled ? (_) => onChanged(item.value) : null,
                showCheckmark: false,
                shape: const StadiumBorder(),
                side: BorderSide(
                  color: value == item.value ? colors.primary : colors.border,
                ),
                selectedColor: colors.primarySubtle,
                backgroundColor: colors.surface,
                labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: value == item.value
                      ? colors.primary
                      : colors.textSecondary,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
