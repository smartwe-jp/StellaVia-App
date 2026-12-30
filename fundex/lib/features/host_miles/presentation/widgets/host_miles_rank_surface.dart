import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../support/host_miles_rank_theme.dart';
import '../support/rank_card_finish.dart';

class HostMilesRankSurface extends StatelessWidget {
  const HostMilesRankSurface({
    super.key,
    required this.rank,
    required this.padding,
    required this.child,
  });

  final HostMilesRankTheme rank;
  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      variant: AppCardVariant.filled,
      backgroundColor: rank.header,
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          if (rank != HostMilesRankTheme.unknown)
            Positioned.fill(
              child: IgnorePointer(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _MetalPainter(rank),
                    child: _EmbossedMark(rank),
                  ),
                ),
              ),
            ),
          Padding(padding: padding, child: child),
        ],
      ),
    );
  }
}

/// Two offset impressions give the existing transparent mark a fine bevel.
class _EmbossedMark extends StatelessWidget {
  const _EmbossedMark(this.rank);
  final HostMilesRankTheme rank;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final side = math.min(constraints.maxWidth * .49, 204.0);
        Widget mark(Color color) => Image.asset(
          'assets/images/stellavia.logo.light.png',
          width: side,
          color: color,
          excludeFromSemantics: true,
        );
        return Stack(
          children: [
            Positioned(
              right: -side * .11,
              top: -side * .09,
              child: Stack(
                children: [
                  Transform.translate(
                    offset: const Offset(.6, 1),
                    child: mark(rank.glint.withValues(alpha: .24)),
                  ),
                  ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (bounds) => LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        HostMilesRankTheme.ink.withValues(alpha: .32),
                        HostMilesRankTheme.ink.withValues(alpha: .13),
                        HostMilesRankTheme.ink.withValues(alpha: .28),
                      ],
                    ).createShader(bounds),
                    child: mark(AppColorTokens.brandWhite),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MetalPainter extends CustomPainter {
  const _MetalPainter(this.rank);
  final HostMilesRankTheme rank;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final bounds = Offset.zero & size;
    canvas.drawRect(bounds, Paint()..shader = rank.metal.createShader(bounds));
    final glint = rank.glint;
    final reflection = RadialGradient(
      colors: [glint.withValues(alpha: .32), glint.withValues(alpha: 0)],
    );
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = reflection.createShader(
          Rect.fromCircle(
            center: Offset(size.width * .83, -18),
            radius: size.width * .43,
          ),
        ),
    );
    _grain(canvas, size);
    final edge = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        rank.leadingEdge,
        glint.withValues(alpha: .16),
        HostMilesRankTheme.ink.withValues(alpha: .20),
      ],
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        bounds.deflate(.5),
        const Radius.circular(UiTokens.radius16 - .5),
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..shader = edge.createShader(bounds),
    );
  }

  // Batch the grain into two draw calls. A fixed seed keeps the texture
  // stable when loading data changes the height of the card.
  void _grain(Canvas canvas, Size size) {
    final satin =
        rank == HostMilesRankTheme.regular || rank == HostMilesRankTheme.master;
    final random = math.Random(73);
    final count = (size.width * size.height / (satin ? 16 : 70)).round();
    final stride = satin ? 2 : 4;
    final points = Float32List(count * stride);
    for (final color in [rank.glint, HostMilesRankTheme.ink]) {
      for (var i = 0; i < points.length; i += stride) {
        final x =
            random.nextDouble() * (size.width + (satin ? 0 : 48)) -
            (satin ? 0 : 48);
        final y = random.nextDouble() * size.height;
        points[i] = x;
        points[i + 1] = y;
        if (!satin) {
          points[i + 2] = x + 6 + random.nextDouble() * 76;
          points[i + 3] = y;
        }
      }
      canvas.drawRawPoints(
        satin ? ui.PointMode.points : ui.PointMode.lines,
        points,
        Paint()
          ..strokeWidth = satin ? .62 : .36
          ..color = color.withValues(alpha: satin ? .085 : .065),
      );
    }
  }

  @override
  bool shouldRepaint(_MetalPainter oldDelegate) => rank != oldDelegate.rank;
}
