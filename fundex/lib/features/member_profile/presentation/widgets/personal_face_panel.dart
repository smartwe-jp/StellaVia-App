import 'dart:math' as math;

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import 'personal_profile_step_widgets.dart';

class PersonalFacePanel extends StatelessWidget {
  const PersonalFacePanel({
    super.key,
    this.showProgress = true,
    this.verification = false,
    this.preview,
    this.hint,
    required this.instruction,
    required this.actions,
  });

  final bool showProgress, verification;
  final Widget? preview;
  final String instruction;
  final String? hint;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    const navy = AppColorTokens.brandNavy;
    const white = AppColorTokens.brandWhite;
    final text = Theme.of(context).textTheme;
    return ColoredBox(
      color: navy,
      child: Column(
        children: [
          if (showProgress) const PersonalIdentityProgress(),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (preview != null) ClipRect(child: preview),
                LayoutBuilder(
                  builder: (context, bounds) {
                    final bottom = MediaQuery.paddingOf(context).bottom;
                    final height = bounds.maxHeight - bottom;
                    final ovalHeight = math.min(
                      math.min(350.0, bounds.maxWidth * .82),
                      (height - 318).clamp(165.0, 350.0).toDouble(),
                    );
                    final top = math.max(72.0, (height - ovalHeight - 212) / 2);
                    final oval = Rect.fromCenter(
                      center: Offset(bounds.maxWidth / 2, top + ovalHeight / 2),
                      width: ovalHeight * .8,
                      height: ovalHeight,
                    );
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: bounds.maxHeight,
                        ),
                        child: CustomPaint(
                          painter: _FaceMask(oval),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                height: top,
                                child: _FaceStages(verification: verification),
                              ),
                              SizedBox(height: ovalHeight),
                              Padding(
                                padding: EdgeInsets.fromLTRB(
                                  16,
                                  18,
                                  16,
                                  12 + bottom,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Text(
                                      instruction,
                                      textAlign: TextAlign.center,
                                      style: text.titleMedium?.copyWith(
                                        color: white,
                                        height: 1.45,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      hint ??
                                          context.l10n.personalFaceAccessories,
                                      textAlign: TextAlign.center,
                                      style: text.bodyMedium?.copyWith(
                                        color: white.withValues(alpha: .9),
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    ...actions,
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FaceStages extends StatelessWidget {
  const _FaceStages({required this.verification});
  final bool verification;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    const white = AppColorTokens.brandWhite;
    Widget stage(String label, bool second) {
      final current = second == verification;
      final done = !second && verification;
      final ink = current || done ? white : white.withValues(alpha: .65);
      return Semantics(
        selected: current,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: current || done ? AppColorTokens.brandViolet : null,
                border: current || done ? null : Border.all(color: ink),
              ),
              child: done
                  ? const Icon(Icons.check_rounded, size: 17, color: white)
                  : Text(
                      second ? '2' : '1',
                      style: context.appTextTheme.numericBody.copyWith(
                        color: ink,
                        fontSize: 14,
                      ),
                    ),
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: ink,
                fontWeight: current ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          spacing: 12,
          children: [
            stage(l.personalFacePhotoStage, false),
            SizedBox(
              width: 36,
              child: Divider(color: white.withValues(alpha: .6)),
            ),
            stage(l.personalFaceVerifyStage, true),
          ],
        ),
      ),
    );
  }
}

class _FaceMask extends CustomPainter {
  const _FaceMask(this.oval);
  final Rect oval;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final shade = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(bounds)
      ..addOval(oval);
    const navy = AppColorTokens.brandNavy;
    canvas.drawPath(
      shade,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            navy.withValues(alpha: .68),
            navy.withValues(alpha: .42),
            navy.withValues(alpha: .8),
          ],
          stops: [0, oval.center.dy / size.height, oval.bottom / size.height],
        ).createShader(bounds),
    );
    canvas.drawOval(
      oval,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = AppColorTokens.brandViolet,
    );
  }

  @override
  bool shouldRepaint(_FaceMask oldDelegate) => oldDelegate.oval != oval;
}
