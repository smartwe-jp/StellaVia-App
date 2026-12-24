import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class HotelGuestStepperRow extends StatelessWidget {
  const HotelGuestStepperRow({
    super.key,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final String? subtitle;
  final int value, min, max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = Theme.of(context).textTheme;
    final buttonStyle =
        IconButton.styleFrom(
          fixedSize: const Size.square(40),
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
          foregroundColor: colors.textTertiary.withValues(alpha: 0.6),
          disabledForegroundColor: colors.textTertiary.withValues(alpha: 0.2),
        ).copyWith(
          side: WidgetStateProperty.resolveWith(
            (states) => BorderSide(
              color: states.contains(WidgetState.disabled)
                  ? colors.borderSoft.withValues(alpha: 0.35)
                  : colors.borderSoft,
            ),
          ),
        );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  label,
                  style: text.titleMedium?.copyWith(
                    color: colors.brandPrimaryDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (subtitle case final hint?)
                  Text(
                    hint,
                    style: text.bodySmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          IconButton.outlined(
            style: buttonStyle,
            onPressed: value <= min ? null : () => onChanged(value - 1),
            icon: const Icon(Icons.remove_rounded),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 36),
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: text.titleMedium?.copyWith(
                color: colors.brandPrimaryDark,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          IconButton.outlined(
            style: buttonStyle,
            onPressed: value >= max ? null : () => onChanged(value + 1),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}
