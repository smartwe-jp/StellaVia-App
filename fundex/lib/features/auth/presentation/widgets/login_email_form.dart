import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

class LoginEmailForm extends StatelessWidget {
  const LoginEmailForm({
    super.key,
    required this.email,
    required this.error,
    required this.sending,
    required this.remainingSeconds,
    required this.onChanged,
    required this.onSend,
    required this.onResume,
    required this.onGuest,
  });

  final TextEditingController email;
  final String? error;
  final bool sending;
  final int remainingSeconds;
  final ValueChanged<String> onChanged;
  final VoidCallback? onSend, onResume;
  final VoidCallback onGuest;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    final colors = context.appColors;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.loginTitle,
            style: type.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l.loginEmailInstructions,
            style: type.bodyMedium?.copyWith(
              height: 1.7,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          AppTextField(
            inputKey: const Key('login_account_input'),
            controller: email,
            enabled: !sending,
            label: l.registerEmailAccountLabel,
            requiredLabel: l.corpFormRequired,
            hintText: l.loginEmailExample,
            errorText: error,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            onChanged: onChanged,
          ),
          const SizedBox(height: 20),
          AppButton(
            key: const Key('login_send_code_button'),
            label: remainingSeconds > 0
                ? l.loginResendCountdown(remainingSeconds)
                : l.loginRequestCode,
            minHeight: 54,
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            isLoading: sending,
            onPressed: onSend,
          ),
          if (onResume != null)
            TextButton(onPressed: onResume, child: Text(l.guestCodeHint)),
          const SizedBox(height: 20),
          AppButton(
            key: const Key('continue_as_guest_button'),
            label: l.loginBrowseAsGuest,
            variant: AppButtonVariant.secondary,
            minHeight: 52,
            style: OutlinedButton.styleFrom(shape: const StadiumBorder()),
            onPressed: onGuest,
          ),
        ],
      ),
    );
  }
}
