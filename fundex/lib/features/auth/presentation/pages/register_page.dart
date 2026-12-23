import 'package:company_api_runtime/company_api_runtime.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';
import '../../../member_profile/presentation/providers/verification_entry_provider.dart';
import '../../../settings/presentation/providers/settings_content_providers.dart';
import '../../domain/repositories/auth_repository.dart';
import '../providers/auth_providers.dart';
import '../support/code_send_cooldown.dart';
import '../widgets/guest_registration_form.dart';
import '../widgets/register_policy_row.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key, this.initialInviteCode});
  final String? initialInviteCode;

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  late final TextEditingController _accountController;
  late final TextEditingController _codeController;
  late final TextEditingController _inviteCodeController;
  InvestorIntent _intent = InvestorIntent.personal;
  bool _acceptPolicy = false;
  bool _acceptMileageTerms = false;
  bool _acceptElectronicDelivery = false;
  bool _acceptAntiSocial = false;
  bool _acceptPersonalInformation = false;
  bool _codeSent = false;
  bool _isSubmitting = false;
  bool _isSendingCode = false;
  late final CodeSendCooldown _sendCodeCooldown;

  @override
  void initState() {
    super.initState();
    _accountController = TextEditingController();
    _codeController = TextEditingController();
    _inviteCodeController = TextEditingController(
      text: widget.initialInviteCode,
    );
    _sendCodeCooldown = CodeSendCooldown(
      onChanged: () {
        if (mounted) {
          setState(() {});
        }
      },
    );
  }

  @override
  void dispose() {
    _sendCodeCooldown.dispose();
    _accountController.dispose();
    _codeController.dispose();
    _inviteCodeController.dispose();
    super.dispose();
  }

  bool _looksLikeEmail(String value) {
    final normalized = value.trim();
    return normalized.contains('@') && normalized.contains('.');
  }

  String get _accountValue => _accountController.text.trim();

  bool get _isAccountFormatValid => _looksLikeEmail(_accountValue);

  bool get _canSendCode {
    return _isAccountFormatValid &&
        !_isSendingCode &&
        !_sendCodeCooldown.isActive;
  }

  bool get _canSubmit {
    final hasRequiredFields =
        _isAccountFormatValid && _codeController.text.trim().isNotEmpty;
    return hasRequiredFields &&
        _acceptPolicy &&
        _acceptMileageTerms &&
        _acceptElectronicDelivery &&
        _acceptAntiSocial &&
        _acceptPersonalInformation &&
        !_isSubmitting;
  }

  Future<bool> _ensureValidAccountInput() async {
    if (_isAccountFormatValid) {
      return true;
    }
    if (!mounted) {
      return false;
    }
    AppNotice.show(context, message: context.l10n.registerEmailAccountInvalid);
    return false;
  }

  Future<void> _showPolicySheet({required String title, required String? url}) {
    final l10n = context.l10n;
    final normalizedUrl = url?.trim() ?? '';
    if (normalizedUrl.isEmpty) {
      AppNotice.show(context, message: l10n.pdfViewerInvalidUrlNotice);
      return Future<void>.value();
    }
    return openAppPdfViewer(context, url: normalizedUrl, title: title);
  }

  Future<void> _sendCode() async {
    final l10n = context.l10n;
    if (!await _ensureValidAccountInput()) {
      return;
    }

    setState(() {
      _isSendingCode = true;
    });

    try {
      await ref
          .read(sendRegisterCodeUseCaseProvider)
          .call(
            account: _accountValue,
            intlCode: AuthApiDefaults.defaultIntlCode,
          );

      if (!mounted) {
        return;
      }
      _sendCodeCooldown.start();
      setState(() => _codeSent = true);
      AppNotice.show(context, message: l10n.registerSendCodeSuccess);
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: authErrorMessage(error) ?? l10n.loginErrorSendCodeFailed,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSendingCode = false;
        });
      }
    }
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    if (!await _ensureValidAccountInput()) {
      return;
    }
    if (!mounted || !_canSubmit) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    final intents = ref.read(investorIntentStoreProvider);
    final email = _accountValue;
    try {
      await ref
          .read(registerAccountUseCaseProvider)
          .call(
            account: _accountValue,
            code: _codeController.text.trim(),
            intlCode: AuthApiDefaults.defaultIntlCode,
            inviteCode: _inviteCodeController.text.trim(),
          );
    } on RegistrationSignInRequired catch (error) {
      await intents.registered(email, _intent);
      if (!mounted) return;
      AppNotice.show(
        context,
        message: [l10n.registerSuccessMessage, ?error.serverMessage].join('\n'),
      );
      context.go('/login', extra: _accountValue);
      return;
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSubmitting = false;
      });
      await AppDialogs.showAdaptiveAlert<void>(
        context: context,
        title: l10n.registerPolicyTitle,
        message: authErrorMessage(error) ?? l10n.registerSubmitFailed,
        actions: <AppDialogAction<void>>[
          AppDialogAction<void>(label: l10n.commonOk, isDefaultAction: true),
        ],
      );
      return;
    }

    if (!mounted) {
      return;
    }

    await intents.registered(email, _intent);
    if (!mounted) return;
    final router = GoRouter.of(context);
    ref.read(authSessionProvider.notifier).markAuthenticated();
    router.go('/guest-registration-complete', extra: _intent);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final operatingCompanyContent = ref
        .watch(settingsOperatingCompanyContentProvider(localeTag))
        .asData
        ?.value;
    RegisterPolicyRow privacyRow(String label) => RegisterPolicyRow(
      checked: _acceptPersonalInformation,
      label: label,
      onTap: () => setState(
        () => _acceptPersonalInformation = !_acceptPersonalInformation,
      ),
      onActionTap: () => _showPolicySheet(
        title: l10n.registerPersonalInformationDocumentTitle,
        url: operatingCompanyContent?.personalInformationUrl,
      ),
    );
    final policyRows = <Widget>[
      RegisterPolicyRow(
        checked: _acceptPolicy,
        label: l10n.settingsCompanyLinkTerms,
        onTap: () => setState(() => _acceptPolicy = !_acceptPolicy),
        onActionTap: () => _showPolicySheet(
          title: l10n.registerPolicyTitle,
          url: operatingCompanyContent?.termsConditionsUrl,
        ),
      ),
      RegisterPolicyRow(
        checked: _acceptElectronicDelivery,
        label: l10n.guestElectronic,
        onTap: () => setState(
          () => _acceptElectronicDelivery = !_acceptElectronicDelivery,
        ),
        onActionTap: () => _showPolicySheet(
          title: l10n.registerElectronicDeliveryDocumentTitle,
          url: operatingCompanyContent?.electronicInformationUrl,
        ),
      ),
      RegisterPolicyRow(
        checked: _acceptAntiSocial,
        label: l10n.guestAntiSocial,
        onTap: () => setState(() => _acceptAntiSocial = !_acceptAntiSocial),
        onActionTap: () => _showPolicySheet(
          title: l10n.registerAntiSocialDocumentTitle,
          url: operatingCompanyContent?.antiSocialRuleUrl,
        ),
      ),
      privacyRow(l10n.guestPersonal),
      RegisterPolicyRow(
        checked: _acceptMileageTerms,
        label: l10n.settingsCompanyLinkMileageTerms,
        onTap: () => setState(() => _acceptMileageTerms = !_acceptMileageTerms),
        onActionTap: () => _showPolicySheet(
          title: l10n.settingsCompanyLinkMileageTerms,
          url: operatingCompanyContent?.mileageTermsConditionsUrl,
        ),
      ),
    ];
    return GuestRegistrationForm(
      intent: _intent,
      onIntentChanged: (value) => setState(() => _intent = value),
      email: _accountController,
      code: _codeController,
      invite: _inviteCodeController,
      codeSent: _codeSent,
      busy: _isSendingCode || _isSubmitting,
      privacyRow: privacyRow(l10n.signupPrivacy),
      policyRows: policyRows,
      remainingSeconds: _sendCodeCooldown.remainingSeconds,
      onSend: _canSendCode && !_isSubmitting ? _sendCode : null,
      onSubmit: _canSubmit && !_isSendingCode ? _submit : null,
      onChanged: () => setState(() {}),
      onChangeEmail: () => setState(() {
        _codeSent = false;
        _codeController.clear();
      }),
    );
  }
}
