import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

class RegistrationTimeline extends StatelessWidget {
  const RegistrationTimeline({
    super.key,
    required this.title,
    required this.steps,
  });
  final String title;
  final List<(String, String)> steps;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final type = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: type.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          for (final (index, (label, note)) in steps.indexed)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 20,
                    child: Column(
                      children: [
                        if (index == 0)
                          Icon(
                            Icons.check_circle,
                            size: 20,
                            color: colors.primary,
                          )
                        else
                          SizedBox(
                            height: 20,
                            child: Center(
                              child: CircleAvatar(
                                radius: 5,
                                backgroundColor: colors.border,
                              ),
                            ),
                          ),
                        if (index < steps.length - 1)
                          Expanded(
                            child: VerticalDivider(
                              width: 1,
                              thickness: 1,
                              color: colors.border,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: index == steps.length - 1 ? 0 : 16,
                      ),
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            label,
                            style: type.bodyMedium?.copyWith(
                              fontWeight: index == 0
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                            ),
                          ),
                          if (note.isNotEmpty)
                            Text(
                              note,
                              style: type.bodySmall?.copyWith(
                                color: index == 0
                                    ? colors.primary
                                    : colors.textSecondary,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
