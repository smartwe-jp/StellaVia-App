import 'dart:math' as math;

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../localization/app_localizations_ext.dart';

class SplashAnimation extends StatelessWidget {
  const SplashAnimation({super.key, required this.elapsedMs});

  final double elapsedMs;

  double _progress(double start, double end) => Curves.easeInOut.transform(
    ((elapsedMs - start) / (end - start)).clamp(0.0, 1.0),
  );

  @override
  Widget build(BuildContext context) {
    const white = AppColorTokens.brandWhite;
    const purple = AppColorTokens.brandPurple;
    final wipe = _progress(1300, 2300);
    final slogan = _progress(2300, 2900);
    final tagline = _progress(2550, 3150);
    final name = context.l10n.splashBrandName.toUpperCase();
    final spacing = 4.08 * (1 + .22 * (1 - _progress(200, 1200)));
    final viewPadding = MediaQuery.viewPaddingOf(context);

    Widget layout(Color ink, {required bool covered}) => Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        viewPadding.top,
        16,
        math.max(48, viewPadding.bottom),
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        for (var i = 0; i < name.length; i++)
                          TextSpan(
                            text: name[i],
                            style: TextStyle(
                              color: ink.withValues(
                                alpha: _progress(
                                  200 + 125 * (i - (name.length - 1) / 2).abs(),
                                  700 + 125 * (i - (name.length - 1) / 2).abs(),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    semanticsLabel: name,
                    style: TextStyle(
                      fontFamily: 'Jost',
                      fontSize: 40,
                      height: 60 / 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: spacing,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Transform.translate(
                    offset: Offset(0, 5 * (1 - slogan)),
                    child: Opacity(
                      opacity: covered ? slogan : 0,
                      child: Text(
                        context.l10n.homeGuestBenefitsTitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: white,
                          fontSize: 14,
                          height: 21 / 14,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.04,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Opacity(
            opacity: covered ? tagline * .6 : 0,
            child: Text(
              context.l10n.guestGuideTagline,
              style: const TextStyle(
                color: white,
                fontFamily: 'Jost',
                fontSize: 13,
                height: 20 / 13,
                fontWeight: FontWeight.w500,
                letterSpacing: 1.8,
              ),
            ),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final radius =
            math.sqrt(math.pow(size.width / 2, 2) + math.pow(size.height, 2)) *
            wipe;
        final lightIcons = radius >= size.height - viewPadding.top / 2;
        final overlay = lightIcons
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlay.copyWith(statusBarColor: white.withValues(alpha: 0)),
          child: Material(
            color: white,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (wipe < 1) layout(purple, covered: false),
                if (wipe > 0)
                  ClipPath(
                    clipper: _BottomCircle(radius),
                    child: ExcludeSemantics(
                      excluding: wipe < 1,
                      child: ColoredBox(
                        color: purple,
                        child: layout(white, covered: true),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BottomCircle extends CustomClipper<Path> {
  const _BottomCircle(this.radius);
  final double radius;

  @override
  Path getClip(Size size) => Path()
    ..addOval(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height),
        radius: radius,
      ),
    );

  @override
  bool shouldReclip(_BottomCircle oldClipper) => oldClipper.radius != radius;
}
