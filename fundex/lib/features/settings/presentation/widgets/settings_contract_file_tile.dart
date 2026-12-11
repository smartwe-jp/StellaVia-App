import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../support/settings_contract_text_styles.dart';

class SettingsContractFileTile extends StatelessWidget {
  const SettingsContractFileTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.badge,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.appColors;
    return AppCard(
      borderColor: colors.borderSoft,
      padding: const EdgeInsets.all(12),
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: SettingsContractTextStyles.fileTitle(context),
                    ),
                    if (badge case final chip?) chip,
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.appTextTheme.helper.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: UiTokens.spacing8),
            Icon(Icons.chevron_right_rounded, color: colors.textTertiary),
          ],
        ],
      ),
    );
  }
}
