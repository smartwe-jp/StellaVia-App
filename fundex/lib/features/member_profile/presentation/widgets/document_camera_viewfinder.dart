import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';

import '../support/document_capture_plan.dart';

class DocumentCameraViewfinder extends StatelessWidget {
  const DocumentCameraViewfinder({
    super.key,
    required this.camera,
    required this.side,
    required this.onGallery,
    required this.onCapture,
  });
  final CameraController camera;
  final DocumentSide side;
  final VoidCallback? onGallery;
  final VoidCallback? onCapture;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    const white = AppColorTokens.brandWhite;
    final text = Theme.of(context).textTheme;
    return Stack(
      fit: StackFit.expand,
      children: [
        ValueListenableBuilder(
          valueListenable: camera,
          builder: (context, value, child) {
            if (!value.isInitialized || value.previewSize == null) {
              return const SizedBox.shrink();
            }
            final size = value.previewSize!;
            final portrait =
                MediaQuery.orientationOf(context) == Orientation.portrait;
            return ClipRect(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: portrait ? size.height : size.width,
                  height: portrait ? size.width : size.height,
                  child: child,
                ),
              ),
            );
          },
          child: CameraPreview(camera),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final landscape = constraints.maxWidth > constraints.maxHeight;
            final width = math
                .min(
                  constraints.maxWidth - (landscape ? 170 : 40),
                  constraints.maxHeight * (landscape ? 0.87 : .68),
                )
                .clamp(1.0, 540.0)
                .toDouble();
            final frame = Rect.fromCenter(
              center: Offset(
                constraints.maxWidth / 2,
                constraints.maxHeight * (landscape ? 0.51 : .45),
              ),
              width: width,
              height: width / 1.62,
            );
            return Stack(
              fit: StackFit.expand,
              children: [
                IgnorePointer(
                  child: CustomPaint(painter: _DocumentMask(frame)),
                ),
                Positioned(
                  bottom: landscape ? null : 32,
                  top: landscape ? constraints.maxHeight / 2 - 24 : null,
                  left: 12,
                  child: IconButton(
                    tooltip: l.profileDocumentPickFromGallery,
                    color: white,
                    onPressed: onGallery,
                    icon: const Icon(Icons.photo_library_outlined),
                  ),
                ),
                Positioned(
                  left: landscape ? 80 : 20,
                  right: landscape ? 80 : 20,
                  top: frame.bottom + 10,
                  bottom: landscape ? 4 : 106,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(
                          side == DocumentSide.oblique
                              ? l.memberProfilePhotoDocumentObliqueDescription
                              : l.documentCameraAlign,
                          textAlign: TextAlign.center,
                          style: text.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: white,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          l.documentCameraHint,
                          textAlign: TextAlign.center,
                          style: text.bodySmall?.copyWith(
                            color: white,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: landscape
                      ? Alignment.centerRight
                      : Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: landscape ? 8 : 0,
                      bottom: landscape ? 0 : 20,
                    ),
                    child: Semantics(
                      button: true,
                      label: l.profileDocumentTakePhoto,
                      enabled: onCapture != null,
                      child: Material(
                        shape: const CircleBorder(
                          side: BorderSide(color: white, width: 3),
                        ),
                        color: AppColorTokens.brandNavy,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: onCapture,
                          child: Padding(
                            padding: const EdgeInsets.all(9),
                            child: SizedBox.square(
                              dimension: 58,
                              child: onCapture == null
                                  ? const Center(
                                      child: CircularProgressIndicator(
                                        color: white,
                                      ),
                                    )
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
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _DocumentMask extends CustomPainter {
  const _DocumentMask(this.frame);
  final Rect frame;

  @override
  void paint(Canvas canvas, Size size) {
    final guide = RRect.fromRectAndRadius(frame, const Radius.circular(16));
    final mask = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(guide);
    canvas.drawPath(
      mask,
      Paint()..color = AppColorTokens.brandNavy.withValues(alpha: .82),
    );
    canvas.drawRRect(
      guide,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..color = AppColorTokens.brandWhite,
    );
  }

  @override
  bool shouldRepaint(_DocumentMask oldDelegate) => frame != oldDelegate.frame;
}
