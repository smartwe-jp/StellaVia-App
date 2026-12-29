import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../guest_onboarding/presentation/widgets/guest_account_layout.dart';

import 'auth_code_input.dart';
import 'auth_entry_app_bar.dart';
import 'register_policy_row.dart';
import 'registration_step_header.dart';
import 'registration_intro.dart';

class GuestRegistrationForm extends StatefulWidget {
  static const codeLength = 6;

  const GuestRegistrationForm({
    super.key,
    required this.intent,
    required this.onIntentChanged,
    required this.email,
    required this.code,
    required this.invite,
    required this.codeSent,
    required this.busy,
    required this.privacyRow,
    required this.policyRows,
    required this.remainingSeconds,
    required this.onSend,
    required this.onSubmit,
    required this.onChanged,
    required this.onChangeEmail,
  });
  final TextEditingController email, code, invite;
  final bool codeSent, busy;
  final RegisterPolicyRow privacyRow;
  final InvestorIntent intent;
  final ValueChanged<InvestorIntent> onIntentChanged;
  final List<Widget> policyRows;
  final int remainingSeconds;
  final VoidCallback? onSend, onSubmit;
  final VoidCallback onChanged, onChangeEmail;
  @override
  State<GuestRegistrationForm> createState() => _GuestRegistrationFormState();
}

class _GuestRegistrationFormState extends State<GuestRegistrationForm> {
  late bool _showInvite = widget.invite.text.isNotEmpty;
  bool _showEmail = false;

  void _back() {
    if (widget.busy) return;
    if (widget.codeSent) {
      widget.onChangeEmail();
    } else if (_showEmail) {
      FocusScope.of(context).unfocus();
      setState(() => _showEmail = false);
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/guest-guide');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_showEmail && !widget.busy,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && _showEmail) _back();
      },
      child: _showEmail
          ? _buildForm(context)
          : Scaffold(
              backgroundColor: context.appColors.surface,
              appBar: AuthEntryAppBar(
                closeKey: const Key('register_close_button'),
                onClose: _back,
              ),
              body: SafeArea(
                top: false,
                child: RegistrationIntro(
                  intent: widget.intent,
                  onIntentChanged: widget.onIntentChanged,
                  onStart: () => setState(() => _showEmail = true),
                  privacyRow: widget.privacyRow,
                ),
              ),
            ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final l = context.l10n;
    final type = Theme.of(context).textTheme;
    final colors = context.appColors;
    final muted = type.bodySmall?.copyWith(
      color: colors.textSecondary,
      height: 1.6,
    );
    final codeSent = widget.codeSent;
    final remaining = widget.remainingSeconds;
    return GuestAccountLayout(
      key: ValueKey(codeSent),
      appBar: AppNavigationBar.standardBack(
        context,
        title: codeSent ? l.registerCodeLabel : l.authEmailRegisterTitle,
        onBack: _back,
      ),
      children: [
        RegistrationStepHeader(
          verification: codeSent,
          email: widget.email.text.trim(),
        ),
        const SizedBox(height: 24),
        if (!codeSent) ...[
          AppTextField(
            controller: widget.email,
            enabled: !widget.busy,
            label: l.registerEmailAccountLabel,
            requiredLabel: l.corpFormRequired,
            hintText: l.loginEmailExample,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            onChanged: (_) => widget.onChanged(),
          ),
          const SizedBox(height: 24),
          const Spacer(),
          AppButton(
            label: remaining > 0 ? l.guestResendIn(remaining) : l.guestSendCode,
            minHeight: 54,
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            onPressed: widget.onSend,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: widget.busy
                ? null
                : () => context.push('/login', extra: widget.email.text.trim()),
            child: Text(l.guestExistingLogin, textAlign: TextAlign.center),
          ),
        ] else ...[
          AuthCodeInput(
            inputKey: const Key('register_code_input'),
            controller: widget.code,
            fixedLength: GuestRegistrationForm.codeLength,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            enabled: !widget.busy,
            onChanged: (_) => widget.onChanged(),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l.loginCodeMissing, style: muted),
              TextButton(
                onPressed: widget.onSend,
                child: Text(
                  remaining > 0
                      ? l.loginResendCountdown(remaining)
                      : l.loginResend,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: .05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 18, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(l.guestSpamHint, style: muted)),
              ],
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              icon: Icon(_showInvite ? Icons.remove : Icons.add),
              label: Text(l.guestInviteToggle),
              onPressed: () => setState(() => _showInvite = !_showInvite),
            ),
          ),
          if (_showInvite)
            AppTextField(
              controller: widget.invite,
              enabled: !widget.busy,
              hintText: l.registerInviteCodeHint,
              onChanged: (_) => widget.onChanged(),
            ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.guestAgreements,
                  style: type.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...widget.policyRows,
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(l.guestSubmitHint, style: muted, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          const Spacer(),
          AppButton(
            key: const Key('guest_register_submit'),
            label: l.registerSubmit,
            minHeight: 54,
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            onPressed: widget.onSubmit,
          ),
        ],
      ],
    );
  }
}
