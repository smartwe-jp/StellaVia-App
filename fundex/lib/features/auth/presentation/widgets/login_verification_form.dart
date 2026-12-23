import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import 'auth_code_input.dart';

class LoginVerificationForm extends StatelessWidget {
  const LoginVerificationForm({
    super.key,
    required this.email,
    required this.code,
    required this.error,
    required this.remainingSeconds,
    required this.sending,
    required this.loggingIn,
    required this.onChanged,
    required this.onResend,
    required this.onLogin,
  });

  final String email;
  final TextEditingController code;
  final String? error;
  final int remainingSeconds;
  final bool sending, loggingIn;
  final ValueChanged<String> onChanged;
  final VoidCallback? onResend, onLogin;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    final colors = context.appColors;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.loginCodeInstructions(email),
                  style: type.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 20),
                AuthCodeInput(
                  autofocus: true,
                  inputKey: const Key('login_code_input'),
                  inputFormatters: const [VerificationCodeInputFormatter()],
                  key: const Key('login_code_field'),
                  controller: code,
                  onChanged: onChanged,
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l.loginCodeMissing,
                      style: type.bodySmall?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    TextButton(
                      key: const Key('login_resend_code_button'),
                      onPressed: onResend,
                      child: sending
                          ? const SizedBox.square(
                              dimension: 16,
                              child: AppLoadingIndicator(),
                            )
                          : Text(
                              remainingSeconds > 0
                                  ? l.loginResendCountdown(remainingSeconds)
                                  : l.loginResend,
                            ),
                    ),
                  ],
                ),
                if (error != null)
                  Text(
                    error!,
                    style: type.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                const SizedBox(height: 24),
                const Spacer(),
                AppButton(
                  key: const Key('login_submit_button'),
                  label: l.loginSubmit,
                  minHeight: 54,
                  style: FilledButton.styleFrom(shape: const StadiumBorder()),
                  isLoading: loggingIn,
                  onPressed: onLogin,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
