import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class RegistrationApplicantCard extends StatelessWidget {
  const RegistrationApplicantCard({
    super.key,
    required this.title,
    required this.summary,
    required this.items,
    required this.selected,
    required this.onTap,
  });

  final String title, summary;
  final List<String> items;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    return Semantics(
      checked: selected,
      inMutuallyExclusiveGroup: true,
      child: AppCard(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        backgroundColor: selected ? colors.primarySubtle : colors.surface,
        borderColor: selected ? colors.primary : colors.border,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: type.titleMedium?.copyWith(
                      color: selected ? colors.primary : colors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  size: 22,
                  color: selected ? colors.primary : colors.border,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              summary,
              style: type.bodyMedium?.copyWith(
                color: colors.textSecondary,
                height: 1.55,
              ),
            ),
            if (selected) ...[
              Divider(height: 24, color: colors.primary.withValues(alpha: .16)),
              Column(
                spacing: 8,
                children: [
                  for (final item in items)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8, right: 10),
                          child: Icon(
                            Icons.circle,
                            size: 5,
                            color: colors.primary,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item,
                            style: type.bodyMedium?.copyWith(height: 1.55),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
