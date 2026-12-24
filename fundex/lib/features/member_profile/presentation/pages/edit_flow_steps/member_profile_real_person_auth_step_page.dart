import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../../app/localization/app_localizations_ext.dart';
import '../../widgets/personal_face_panel.dart';
import '../../widgets/personal_selfie_camera.dart';

class MemberProfileRealPersonAuthStepPage extends StatelessWidget {
  const MemberProfileRealPersonAuthStepPage({
    super.key,
    required this.isProcessing,
    required this.showProgress,
    required this.verified,
    required this.onRetake,
    required this.onGallery,
    required this.selfieUploaded,
    required this.onCapture,
    required this.primaryButtonEnabled,
    required this.primaryButtonLabelOverride,
    this.selfiePreviewUrl,
    this.previewActionLabel,
    this.secondaryButtonLabelOverride,
    this.onSecondaryPressed,
    this.onUploadSelfie,
    this.onStartVerification,
  });

  final bool verified;
  final VoidCallback onRetake;
  final Future<void> Function() onGallery;
  final bool isProcessing, showProgress, selfieUploaded, primaryButtonEnabled;
  final String? selfiePreviewUrl,
      previewActionLabel,
      secondaryButtonLabelOverride;
  final String primaryButtonLabelOverride;
  final VoidCallback? onSecondaryPressed;
  final Future<void> Function()? onStartVerification;
  final Future<String?> Function()? onUploadSelfie;
  final Future<String?> Function(String) onCapture;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final link = TextButton.styleFrom(
      foregroundColor: AppColorTokens.brandWhite,
    );
    final footer = [
      if (secondaryButtonLabelOverride case final label?)
        TextButton(
          style: link,
          onPressed: isProcessing ? null : onSecondaryPressed,
          child: Text(label),
        ),
    ];
    final url = selfiePreviewUrl;
    final verify = onStartVerification;
    final pick = onUploadSelfie;
    return PersonalSelfieCamera(
      showProgress: showProgress,
      busy: isProcessing,
      onPick: pick,
      onGallery: onGallery,
      onConfirm: onCapture,
      footer: footer,
      guideBuilder: !selfieUploaded
          ? null
          : (preview, pause) => PersonalFacePanel(
              preview: preview,
              verification: true,
              hint: verified ? l.personalFaceAccessories : l.personalFaceNext,
              showProgress: showProgress,
              instruction: verified
                  ? l.identityAuthVerifySuccess
                  : l.personalFaceReady,
              actions: [
                AppButton(
                  label: primaryButtonLabelOverride,
                  isLoading: isProcessing,
                  onPressed: primaryButtonEnabled && verify != null
                      ? () => pause(verify)
                      : null,
                ),
                Wrap(
                  alignment: WrapAlignment.center,
                  children: [
                    if (url != null)
                      TextButton(
                        style: link,
                        onPressed: isProcessing
                            ? null
                            : () => pause(
                                () => openAppImageViewer(
                                  context,
                                  items: [AppImageViewerItem(source: url)],
                                ),
                              ),
                        child: Text(
                          previewActionLabel ??
                              l.memberProfilePhotoPreviewAction,
                        ),
                      ),
                    TextButton(
                      style: link,
                      onPressed: isProcessing ? null : onRetake,
                      child: Text(l.personalFaceRetake),
                    ),
                    ...footer,
                  ],
                ),
              ],
            ),
    );
  }
}
