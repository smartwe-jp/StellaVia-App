import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class RegisterPolicyRow extends StatelessWidget {
  const RegisterPolicyRow({
    super.key,
    required this.label,
    required this.checked,
    required this.onTap,
    required this.onActionTap,
  });

  final String label;
  final bool checked;
  final VoidCallback onTap;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Semantics(
          checked: checked,
          label: label,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 32,
              height: 36,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Icon(
                  checked ? Icons.check_box : Icons.check_box_outline_blank,
                  size: 18,
                  color: checked
                      ? context.appColors.primary
                      : context.appColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
        Flexible(
          child: InkWell(
            onTap: onActionTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(label, style: theme.textTheme.bodyMedium),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.chevron_right, size: 14),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
