import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class PersonalDocumentSelection extends StatelessWidget {
  const PersonalDocumentSelection({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: items
          .map((item) {
            final selected = item.value == value;
            return Semantics(
              checked: selected,
              inMutuallyExclusiveGroup: true,
              child: AppCard(
                key: ValueKey(item.value),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                borderRadius: BorderRadius.circular(8),
                borderColor: selected ? colors.primary : colors.border,
                borderWidth: selected ? 1.5 : 1,
                backgroundColor: selected
                    ? colors.primarySubtle
                    : colors.surface,
                onTap: onChanged == null || !item.enabled
                    ? null
                    : () => onChanged!(item.value),
                child: Row(
                  children: [
                    Icon(
                      selected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      size: 22,
                      color: selected ? colors.primary : colors.textSecondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DefaultTextStyle.merge(
                        style: context.appTextTheme.inputText.copyWith(
                          color: colors.textPrimary,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                        child: item.child,
                      ),
                    ),
                  ],
                ),
              ),
            );
          })
          .toList(growable: false),
    );
  }
}
