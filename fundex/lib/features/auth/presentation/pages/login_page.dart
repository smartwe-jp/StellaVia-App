import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/auth_providers.dart';
import '../state/auth_state.dart';
import '../support/code_send_cooldown.dart';
import '../widgets/auth_entry_app_bar.dart';
import '../widgets/login_email_form.dart';
import '../widgets/login_verification_form.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key, this.initialAccount});

  final String? initialAccount;

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _accountController = TextEditingController();
  final _codeController = TextEditingController();
  late final _cooldown = CodeSendCooldown(
    onChanged: () {
      if (mounted) setState(() {});
    },
  );
  bool _verifying = false;
  bool _invalidEmail = false;
  String? _sentTo;

  String get _email => _accountController.text.trim();
  bool _looksLikeEmail(String value) =>
      value.contains('@') && value.contains('.');

  @override
  void initState() {
    super.initState();
    _prefill();
  }

  @override
  void didUpdateWidget(covariant LoginPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialAccount != widget.initialAccount) _prefill();
  }

  void _prefill() {
    final initial = widget.initialAccount?.trim() ?? '';
    _accountController.text = _looksLikeEmail(initial) ? initial : '';
    _codeController.clear();
    _sentTo = null;
    _verifying = false;
    _invalidEmail = false;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final controller = ref.read(authControllerProvider.notifier);
      controller.onAccountChanged(_email);
      controller.onCodeChanged('');
      if (initial.isNotEmpty || _email.isNotEmpty) return;
      final account = await ref
          .read(authLocalDataSourceProvider)
          .readLastSignedOutAccount();
      if (!mounted ||
          _email.isNotEmpty ||
          account == null ||
          !_looksLikeEmail(account.trim()) ||
          _verifying) {
        return;
      }
      _accountController.text = account.trim();
      controller.onAccountChanged(_email);
    });
  }

  @override
  void dispose() {
    _cooldown.dispose();
    _accountController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _changeEmail(String value) {
    final controller = ref.read(authControllerProvider.notifier);
    if (_invalidEmail) setState(() => _invalidEmail = false);
    if (_email != _sentTo && _codeController.text.isNotEmpty) {
      _codeController.clear();
      controller.onCodeChanged('');
    }
    controller.onAccountChanged(value);
  }

  Future<void> _sendCode() async {
    final email = _email;
    if (!_looksLikeEmail(email)) {
      setState(() => _invalidEmail = true);
      return;
    }
    final resending = _verifying;
    final sent = await ref.read(authControllerProvider.notifier).sendCode();
    if (!mounted || !sent || email != _email) return;
    _sentTo = email;
    _cooldown.start();
    if (!resending) setState(() => _verifying = true);
    AppNotice.show(context, message: context.l10n.loginSendCodeSuccess);
  }

  void _backToEmail() {
    FocusScope.of(context).unfocus();
    ref.read(authControllerProvider.notifier).onAccountChanged(_email);
    setState(() => _verifying = false);
  }

  void _continueWithoutLogin() => context.go('/guest-guide/discover');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final state = ref.watch(authControllerProvider);
    final controller = ref.read(authControllerProvider.notifier);
    final error = _invalidEmail
        ? l.loginEmailAccountInvalid
        : state.errorMessage ??
              switch (state.errorKey) {
                AuthErrorKey.sendCodeFailed => l.loginErrorSendCodeFailed,
                AuthErrorKey.loginFailed => l.loginErrorInvalidCode,
                null => null,
              };
    final canSend = state.canSendCode && !_cooldown.isActive;
    ref.listen<AuthState>(authControllerProvider, (previous, next) {
      if (next.session != null &&
          previous?.session != next.session &&
          mounted) {
        ref.read(authSessionProvider.notifier).markAuthenticated();
        context.go('/home');
      }
    });

    return PopScope(
      canPop: !_verifying,
      onPopInvokedWithResult: (popped, _) {
        if (!popped && _verifying) _backToEmail();
      },
      child: Scaffold(
        key: const Key('login_page'),
        backgroundColor: context.appColors.surface,
        appBar: _verifying
            ? AppNavigationBar.standardBack(
                context,
                title: l.guestCodeHint,
                onBack: _backToEmail,
              )
            : AuthEntryAppBar(
                closeKey: const Key('login_close_button'),
                onClose: _continueWithoutLogin,
              ),
        body: SafeArea(
          top: false,
          child: _verifying
              ? LoginVerificationForm(
                  email: _email,
                  code: _codeController,
                  error: error,
                  remainingSeconds: _cooldown.remainingSeconds,
                  sending: state.isSendingCode,
                  loggingIn: state.isLoggingIn,
                  onChanged: controller.onCodeChanged,
                  onResend: canSend ? _sendCode : null,
                  onLogin: state.canLogin ? () => controller.login() : null,
                )
              : LoginEmailForm(
                  email: _accountController,
                  error: error,
                  sending: state.isSendingCode,
                  remainingSeconds: _cooldown.remainingSeconds,
                  onChanged: _changeEmail,
                  onSend: canSend ? _sendCode : null,
                  onResume: _sentTo == _email
                      ? () => setState(() => _verifying = true)
                      : null,
                  onGuest: _continueWithoutLogin,
                ),
        ),
      ),
    );
  }
}
