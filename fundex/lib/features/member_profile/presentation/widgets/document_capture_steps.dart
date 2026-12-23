import 'dart:io';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/document_capture_plan.dart';

String _label(BuildContext context, DocumentSide side) => switch (side) {
  DocumentSide.front => context.l10n.documentCameraFront,
  DocumentSide.oblique => context.l10n.documentCameraTilt,
  DocumentSide.back => context.l10n.documentCameraBack,
};

class DocumentCaptureSteps extends StatelessWidget {
  const DocumentCaptureSteps({
    super.key,
    required this.sides,
    required this.side,
    required this.completed,
  });
  final List<DocumentSide> sides;
  final DocumentSide? side;
  final Set<DocumentSide> completed;

  @override
  Widget build(BuildContext context) {
    const white = AppColorTokens.brandWhite;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Stack(
        children: [
          if (side != null)
            Positioned.fill(
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                alignment: Alignment(
                  2 * sides.indexOf(side!) / (sides.length - 1) - 1,
                  0,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / sides.length,
                  heightFactor: 1,
                  child: const DecoratedBox(
                    decoration: ShapeDecoration(
                      color: AppColorTokens.brandViolet,
                      shape: StadiumBorder(),
                    ),
                  ),
                ),
              ),
            ),
          Row(
            children: [
              for (final item in sides)
                Expanded(
                  child: Semantics(
                    selected: side == item,
                    liveRegion: side == item,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 9,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (completed.contains(item))
                            const Icon(
                              Icons.check_rounded,
                              color: white,
                              size: 16,
                            ),
                          Flexible(
                            child: Text(
                              _label(context, item),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(
                                    color:
                                        side == item || completed.contains(item)
                                        ? white
                                        : white.withValues(alpha: .72),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class DocumentCapturePrompt extends StatelessWidget {
  const DocumentCapturePrompt({super.key, required this.side});
  final DocumentSide? side;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        transitionBuilder: (child, animation) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(opacity: animation, child: child),
        ),
        child: side == null
            ? const SizedBox.shrink()
            : Padding(
                key: ValueKey(side),
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  switch (side!) {
                    DocumentSide.front =>
                      l.memberProfilePhotoDocumentFrontTitle,
                    DocumentSide.oblique =>
                      l.memberProfilePhotoDocumentObliqueTitle,
                    DocumentSide.back => l.memberProfilePhotoDocumentBackTitle,
                  },
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColorTokens.brandWhite,
                  ),
                ),
              ),
      ),
    );
  }
}

class DocumentCaptureReview extends StatelessWidget {
  const DocumentCaptureReview({
    super.key,
    required this.path,
    required this.onConfirm,
    required this.onRetake,
  });
  final String path;
  final VoidCallback onConfirm, onRetake;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        Expanded(child: Image.file(File(path), fit: BoxFit.contain)),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                l.documentCameraReview,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColorTokens.brandWhite,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColorTokens.brandWhite,
                      ),
                      onPressed: onRetake,
                      child: Text(l.documentCameraRetake),
                    ),
                  ),
                  Expanded(
                    child: AppButton(
                      label: l.documentCameraUse,
                      onPressed: onConfirm,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DocumentCaptureSummary extends StatelessWidget {
  const DocumentCaptureSummary({
    super.key,
    required this.sides,
    required this.photos,
    required this.nextLabel,
    required this.onRetake,
    required this.onNext,
  });
  final List<DocumentSide> sides;
  final Map<DocumentSide, String> photos;
  final String nextLabel;
  final ValueChanged<DocumentSide> onRetake;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = Theme.of(context).textTheme;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              Text(
                l.documentCameraReview,
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: AppColorTokens.brandWhite,
                ),
              ),
              for (final item in sides) ...[
                const SizedBox(height: 14),
                AppCard(
                  padding: const EdgeInsets.all(12),
                  onTap: () => onRetake(item),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _label(context, item),
                              style: text.titleSmall,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () => onRetake(item),
                            icon: const Icon(Icons.camera_alt_outlined),
                            label: Text(l.documentCameraRetake),
                          ),
                        ],
                      ),
                      Image.network(
                        photos[item]!,
                        height: 144,
                        fit: BoxFit.contain,
                        errorBuilder: (_, error, stack) =>
                            const Icon(Icons.broken_image_outlined),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            child: AppButton(label: nextLabel, onPressed: onNext),
          ),
        ),
      ],
    );
  }
}
