import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/widgets/stellavia_wordmark.dart';

class AuthEntryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AuthEntryAppBar({
    super.key,
    required this.closeKey,
    required this.onClose,
  });

  final Key closeKey;
  final VoidCallback? onClose;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      backgroundColor: colors.surface,
      foregroundColor: colors.textPrimary,
      surfaceTintColor: colors.surface,
      titleSpacing: 20,
      toolbarHeight: kToolbarHeight,
      title: StellaviaWordmark(color: colors.primary),
      actions: [
        IconButton(
          key: closeKey,
          tooltip: context.l10n.commonClose,
          onPressed: onClose,
          icon: const Icon(Icons.close_rounded),
        ),
        const SizedBox(width: 8),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, color: colors.borderSoft),
      ),
    );
  }
}
