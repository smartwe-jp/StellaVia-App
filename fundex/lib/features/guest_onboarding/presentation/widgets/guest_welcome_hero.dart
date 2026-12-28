import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import 'guest_welcome_campaign.dart';

class GuestWelcomeHero extends StatelessWidget {
  const GuestWelcomeHero({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    const white = AppColorTokens.brandWhite;
    const purple = AppColorTokens.brandPurple;
    final buttonStyle = FilledButton.styleFrom(
      backgroundColor: purple,
      foregroundColor: white,
      shape: const StadiumBorder(),
      textStyle: type.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.guestWelcomeTitle,
          style: type.headlineSmall?.copyWith(
            color: white,
            fontSize: 22,
            height: 1.45,
            letterSpacing: .6,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l.guestWelcomeSubtitle,
          style: type.bodyMedium?.copyWith(color: white, height: 1.5),
        ),
        const GuestWelcomeCampaign(),
        const SizedBox(height: 30),
        AppButton(
          label: l.homeServiceStep1Title,
          minHeight: 54,
          style: buttonStyle,
          onPressed: () => context.push('/guest-guide/register'),
        ),
        const SizedBox(height: 12),
        AppButton(
          label: l.loginSubmit,
          minHeight: 54,
          style: buttonStyle.copyWith(
            foregroundColor: const WidgetStatePropertyAll(purple),
            backgroundColor: const WidgetStatePropertyAll(white),
          ),
          onPressed: () => context.push('/login'),
        ),
        const SizedBox(height: 6),
        AppButton(
          variant: AppButtonVariant.text,
          style: TextButton.styleFrom(
            foregroundColor: white,
            textStyle: type.labelLarge,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          ),
          onPressed: onBrowse,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(l.loginBrowseAsGuest, textAlign: TextAlign.center),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded, size: 18),
            ],
          ),
        ),
      ],
    );
  }
}
