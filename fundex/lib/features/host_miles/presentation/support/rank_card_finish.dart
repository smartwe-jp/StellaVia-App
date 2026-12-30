import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import 'host_miles_rank_theme.dart';

/// Material treatment for the member's own card, not the rank catalogue.
extension RankCardFinish on HostMilesRankTheme {
  bool get lightMetal =>
      this == HostMilesRankTheme.regular || this == HostMilesRankTheme.silver;

  Color get cardInk => lightMetal ? HostMilesRankTheme.ink : headerInk;

  Color get inset => lightMetal
      ? AppColorTokens.brandWhite.withValues(alpha: .36)
      : HostMilesRankTheme.ink.withValues(alpha: .15);

  LinearGradient get metal {
    // The broad reflection sits right of the main balance. Keep the
    // original tier color as a stop even on the lighter silver finish.
    final tones = switch (this) {
      HostMilesRankTheme.regular => [
        const Color(0xFFD2C6B6),
        header,
        const Color(0xFFC9BDAD),
        const Color(0xFFFFFBF3),
        const Color(0xFFEDE1D9),
        const Color(0xFFBEB2A5),
      ],
      HostMilesRankTheme.bronze => [
        const Color(0xFF874522),
        header,
        const Color(0xFF783919),
        const Color(0xFFB96E43),
        const Color(0xFF9B4E25),
        const Color(0xFF723518),
      ],
      HostMilesRankTheme.silver => [
        const Color(0xFFE3E6EA),
        const Color(0xFFB9BDC5),
        const Color(0xFFA0A5AE),
        const Color(0xFFE4E7ED),
        const Color(0xFFBFC4CC),
        header,
      ],
      HostMilesRankTheme.gold => [
        const Color(0xFF805309),
        header,
        const Color(0xFF754B09),
        const Color(0xFFB17E26),
        const Color(0xFF986812),
        const Color(0xFF684206),
      ],
      HostMilesRankTheme.master => [
        const Color(0xFF1E0533),
        header,
        const Color(0xFF240A40),
        const Color(0xFF582580),
        const Color(0xFF381158),
        const Color(0xFF160626),
      ],
      HostMilesRankTheme.unknown => List.filled(6, header),
    };
    return LinearGradient(
      begin: const Alignment(-1, -.45),
      end: const Alignment(1, .45),
      colors: tones,
      stops: const [0, .23, .48, .68, .79, 1],
    );
  }

  Color get leadingEdge => this == HostMilesRankTheme.regular
      ? const Color(0xB39E8D79)
      : AppColorTokens.brandWhite.withValues(alpha: .65);

  Color get glint => switch (this) {
    HostMilesRankTheme.regular => const Color(0xFFFFF3DB),
    HostMilesRankTheme.bronze => const Color(0xFFFFCEAA),
    HostMilesRankTheme.gold => const Color(0xFFFFE3A0),
    HostMilesRankTheme.master => const Color(0xFFB69BFF),
    _ => AppColorTokens.brandWhite,
  };
}
