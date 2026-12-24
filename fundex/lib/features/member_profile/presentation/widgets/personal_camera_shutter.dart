import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import '../../../../app/localization/app_localizations_ext.dart';

class PersonalCameraShutter extends StatelessWidget {
  const PersonalCameraShutter({super.key, required this.onCapture});
  final VoidCallback? onCapture;
  @override
  Widget build(BuildContext context) {
    const white = AppColorTokens.brandWhite;
    final l = context.l10n;
    return Semantics(
      button: true,
      label: l.profileDocumentTakePhoto,
      enabled: onCapture != null,
      child: Material(
        shape: const CircleBorder(side: BorderSide(color: white, width: 3)),
        color: AppColorTokens.brandNavy,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onCapture,
          child: Padding(
            padding: const EdgeInsets.all(9),
            child: SizedBox.square(
              dimension: 58,
              child: onCapture == null
                  ? const Center(child: CircularProgressIndicator(color: white))
                  : const DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: white,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
