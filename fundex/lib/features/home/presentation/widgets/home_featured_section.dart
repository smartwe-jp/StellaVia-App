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
    this.memberFunds = false,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onActionTap;
  final List<Widget> cards;
  final Widget? status;
  final bool memberFunds;

  @override
  Widget build(BuildContext context) {
    final inset = EdgeInsets.symmetric(
      horizontal: memberFunds ? 20 : UiTokens.spacing16,
    );
    final cardPadding = memberFunds
        ? inset.copyWith(top: 4, bottom: 10)
        : inset;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: inset,
          child: memberFunds
              ? AppSectionHeader(
                  title: title,
                  titleTextStyle: context.appTextTheme.sectionTitle.copyWith(
                    fontSize: 16,
                    height: 1.5,
                  ),
                  actionLabel: actionLabel,
                  actionTextStyle: context.appTextTheme.bodyStrong.copyWith(
                    fontSize: 12,
                    color: AppColorTokens.brandViolet,
                  ),
                  onActionTap: onActionTap,
                )
              : HomeFeaturedSectionHeader(
                  title: title,
                  actionLabel: actionLabel,
                  onActionTap: onActionTap,
                ),
        ),
        if (!memberFunds) const SizedBox(height: 8),
        if (status != null) Padding(padding: inset, child: status!),
        if (cards.length == 1)
          Padding(padding: cardPadding, child: cards.single)
        else if (cards.isNotEmpty)
          LayoutBuilder(
            builder: (context, constraints) {
              final width = math.min(
                memberFunds ? 300.0 : 320.0,
                math.max(0.0, constraints.maxWidth - inset.horizontal),
              );
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: cardPadding,
                clipBehavior: memberFunds ? Clip.none : Clip.hardEdge,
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
