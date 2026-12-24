import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/fund_list_filter.dart';

class FundListHeader extends StatelessWidget {
  const FundListHeader({
    super.key,
    required this.filter,
    required this.onChanged,
  });
  final FundListFilter filter;
  final ValueChanged<FundListFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = context.appColors;
    final text = context.appTextTheme;
    Widget option(FundListFilter item) {
      final selected = item == filter;
      return Expanded(
        child: Semantics(
          selected: selected,
          child: OutlinedButton(
            onPressed: () => onChanged(item),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(0, 36),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              shape: const StadiumBorder(),
              side: BorderSide(
                color: selected ? colors.primary : colors.border,
              ),
              foregroundColor: selected
                  ? Theme.of(context).colorScheme.onPrimary
                  : colors.textPrimary,
              backgroundColor: selected ? colors.primary : colors.surface,
              textStyle: text.bodyStrong.copyWith(
                fontSize: 13,
                height: 19 / 13,
              ),
            ),
            child: Text(item.label(l), textAlign: TextAlign.center),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: [
          Semantics(
            header: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                l.fundListHeading,
                style: text.numericTitle.copyWith(
                  fontSize: 32,
                  height: 46 / 32,
                  letterSpacing: 1.2,
                  color: colors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l.homeMemberFundsTitle,
            style: text.sectionTitle.copyWith(fontSize: 16, height: 23 / 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              l.fundListIntro,
              textAlign: TextAlign.center,
              style: text.body.copyWith(
                fontSize: 14,
                height: 23 / 14,
                color: colors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 40),
          for (var row = 0; row < 2; row++) ...[
            if (row > 0) const SizedBox(height: 8),
            IntrinsicHeight(
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final item
                      in FundListFilter.values.skip(row * 3).take(3))
                    option(item),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Uses the grid's actual scroll extent, including any wrapped translations.
class FundListPinnedFilters extends StatelessWidget {
  const FundListPinnedFilters({
    super.key,
    required this.filter,
    required this.onChanged,
  });
  final FundListFilter filter;
  final ValueChanged<FundListFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final surface = context.appColors.surface;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 220);
    final bar = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [surface, surface, surface.withValues(alpha: 0)],
          stops: const [0, .84, 1],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 6, 0, 12),
        child: AppFilterBar<FundListFilter>(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          value: filter,
          onChanged: onChanged,
          items: [
            for (final item in FundListFilter.values)
              AppFilterBarItem(value: item, label: item.label(l)),
          ],
        ),
      ),
    );
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final pinned =
            constraints.scrollOffset > 0 ||
            constraints.remainingPaintExtent ==
                constraints.viewportMainAxisExtent;
        return PinnedHeaderSliver(
          child: IgnorePointer(
            ignoring: !pinned,
            child: ClipRect(
              child: AnimatedSwitcher(
                duration: duration,
                reverseDuration: duration * .75,
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: _transition,
                child: pinned ? bar : const SizedBox(height: 48),
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget _transition(Widget child, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -.25),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}
