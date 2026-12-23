import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/member_profile_option_item.dart';

class SuitabilityDropdown extends StatelessWidget {
  const SuitabilityDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(
          label: label,
          requiredLabel: context.l10n.corpFormRequired,
        ),
        const SizedBox(height: 8),
        Semantics(
          label: label,
          child: DropdownButtonFormField<String>(
            initialValue: value,
            isExpanded: true,
            isDense: false,
            itemHeight: null,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
            ),
            style: context.appTextTheme.inputText,
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: colors.textSecondary,
            ),
            dropdownColor: colors.surface,
            borderRadius: BorderRadius.circular(12),
            items: items,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class InvestmentExperienceField extends StatefulWidget {
  const InvestmentExperienceField({
    super.key,
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  final List<MemberProfileOptionItem> options;
  final Set<String> selected;
  final ValueChanged<String>? onToggle;

  @override
  State<InvestmentExperienceField> createState() =>
      _InvestmentExperienceFieldState();
}

class _InvestmentExperienceFieldState extends State<InvestmentExperienceField> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final labels = [
      for (final option in widget.options)
        if (widget.selected.contains(option.value)) option.label,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppFieldLabel(
          label: l.memberProfileInvestmentExperienceLabel,
          requiredLabel: l.corpFormRequired,
        ),
        const SizedBox(height: 8),
        Semantics(
          button: true,
          expanded: expanded,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: widget.onToggle == null
                ? null
                : () {
                    FocusScope.of(context).unfocus();
                    setState(() => expanded = !expanded);
                  },
            child: InputDecorator(
              isFocused: expanded,
              decoration: InputDecoration(
                suffixIcon: Icon(
                  expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: colors.textSecondary,
                ),
              ),
              child: Text(
                labels.isEmpty ? l.personalExperienceHint : labels.join(' / '),
                style: context.appTextTheme.inputText.copyWith(
                  color: labels.isEmpty
                      ? colors.textSecondary
                      : colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
        if (expanded) ...[
          const SizedBox(height: 6),
          AppCard(
            padding: EdgeInsets.zero,
            borderRadius: BorderRadius.circular(8),
            child: Column(
              children: [
                for (final option in widget.options)
                  CheckboxListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                    title: Text(
                      option.label,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    value: widget.selected.contains(option.value),
                    onChanged: widget.onToggle == null
                        ? null
                        : (_) => widget.onToggle!(option.value),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class SuitabilityChoices extends StatelessWidget {
  const SuitabilityChoices({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });
  final String label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppFieldLabel(
          label: label,
          requiredLabel: context.l10n.corpFormRequired,
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final item in items)
              ChoiceChip(
                label: item.child,
                selected: value == item.value,
                onSelected: !item.enabled || onChanged == null
                    ? null
                    : (_) => onChanged!(item.value),
                showCheckmark: false,
                shape: const StadiumBorder(),
                side: BorderSide(
                  color: value == item.value ? colors.primary : colors.border,
                ),
                selectedColor: colors.primarySubtle,
                backgroundColor: colors.surface,
                labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: value == item.value
                      ? colors.primary
                      : colors.textPrimary,
                  fontWeight: value == item.value
                      ? FontWeight.bold
                      : FontWeight.normal,
                  height: 1.5,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
