import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/localization/app_localizations_ext.dart';
import '../app/support/app_permission_dialogs.dart';
import '../features/auth/presentation/providers/identity_auth_sdk_providers.dart';
import '../features/auth/presentation/support/identity_auth_message_resolver.dart';
import '../features/member_profile/presentation/widgets/personal_face_panel.dart';

class VerificationLivenessPreview extends ConsumerStatefulWidget {
  const VerificationLivenessPreview({super.key, required this.onFinish});

  final ValueChanged<bool> onFinish;

  @override
  ConsumerState<VerificationLivenessPreview> createState() => _LivenessState();
}

class _LivenessState extends ConsumerState<VerificationLivenessPreview> {
  bool _busy = false;
  bool _captured = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        _collect();
      }
    });
  }

  Future<void> _collect() async {
    if (_busy) return;
    final l = context.l10n;
    setState(() {
      _busy = true;
      _captured = false;
      _error = null;
    });
    try {
      // Keep the image out of preview state and the identity coordinator.
      final collector = ref.read(identityAuthLivenessCollectorProvider);
      if (collector == null) {
        _error = l.identityAuthLivenessNotConfigured;
        return;
      }
      final result = await collector.collect();
      if (!mounted) return;
      _captured = result.isSuccess;
      if (!_captured) {
        _error = resolveIdentityAuthMessage(
          l,
          reasonCode: 'liveness_collect_failed',
          errorMessage: result.errorMessage,
          fallbackMessage: l.identityAuthCollectFailed,
        );
        if (isIdentityAuthPermissionSettingsRequired(result.errorMessage)) {
          await showAppPermissionSettingsDialog(
            context,
            permission: AppPermissionKind.camera,
          );
        }
      }
    } catch (_) {
      _error = l.identityAuthCollectFailed;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final style = TextButton.styleFrom(
      foregroundColor: AppColorTokens.brandWhite,
    );
    return PopScope(
      canPop: !_busy,
      child: Scaffold(
        appBar: AppBar(title: Text(l.verificationPreviewTitle)),
        body: PersonalFacePanel(
          verification: true,
          instruction: _captured
              ? l.verificationPreviewCaptured
              : _error ?? l.personalFaceVerifyStage,
          hint: l.verificationPreviewNoSubmit,
          actions: [
            if (_captured) ...[
              AppButton(
                label: l.commonNext,
                onPressed: () => widget.onFinish(true),
              ),
              TextButton(
                style: style,
                onPressed: _collect,
                child: Text(l.commonRetry),
              ),
            ] else ...[
              AppButton(
                label: l.verificationPreviewLiveness,
                isLoading: _busy,
                onPressed: _collect,
              ),
              Wrap(
                alignment: WrapAlignment.center,
                children: [
                  for (final success in [true, false])
                    TextButton(
                      style: style,
                      onPressed: _busy ? null : () => widget.onFinish(success),
                      child: Text(
                        success
                            ? l.verificationPreviewSimulateSuccess
                            : l.verificationPreviewSimulateFailure,
                      ),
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
