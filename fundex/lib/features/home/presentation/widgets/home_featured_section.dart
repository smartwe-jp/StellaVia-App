import 'dart:math' as math;

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../support/home_text_styles.dart';

class HomeFeaturedSection extends StatelessWidget {
  const HomeFeaturedSection({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onActionTap,
    required this.cards,
    this.status,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;
  final List<Widget> cards;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    const inset = EdgeInsets.symmetric(horizontal: UiTokens.spacing16);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: inset,
          child: HomeFeaturedSectionHeader(
            title: title,
            actionLabel: actionLabel,
            onActionTap: onActionTap,
          ),
        ),
        const SizedBox(height: 8),
        if (status != null) Padding(padding: inset, child: status!),
        if (cards.length == 1)
          Padding(padding: inset, child: cards.single)
        else if (cards.isNotEmpty)
          LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(
                320.0,
                math.max(0.0, constraints.maxWidth - inset.horizontal),
              );
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: inset,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12,
                    children: [
                      for (final card in cards)
                        SizedBox(width: width, child: card),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class HomeFeaturedSectionHeader extends StatelessWidget {
  const HomeFeaturedSectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onActionTap,
  });
  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;
  @override
  Widget build(BuildContext context) => AppSectionHeader(
    title: title,
    titleTextStyle: context.appTextTheme.sectionTitle.copyWith(
      fontWeight: FontWeight.w800,
    ),
    actionLabel: actionLabel,
    actionTextStyle: HomeTextStyles.sectionAction(context),
    onActionTap: onActionTap,
  );
}
