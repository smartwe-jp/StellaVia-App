import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:fundex/app/localization/app_localizations_ext.dart';

import '../../domain/entities/fund_project.dart';
import '../support/fund_project_yield_display.dart';

class FundApplicationProgress extends StatelessWidget {
  const FundApplicationProgress({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n, colors = context.appColors;
    final labels = [
      l.fundApplyDocs,
      l.fundApplyUnits,
      l.fundApplyReview,
      l.fundApplyDone,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Column(
        children: [
          AppStepProgressBar(
            stepCount: labels.length,
            currentStep: index,
            padding: EdgeInsets.zero,
            spacing: 6,
            completedColor: colors.primary,
            currentColor: colors.primary,
            pendingColor: colors.border,
          ),
          const SizedBox(height: 6),
          Row(
            spacing: 6,
            children: [
              for (final (i, label) in labels.indexed)
                Expanded(
                  child: Text(
                    label,
                    style: context.appTextTheme.caption.copyWith(
                      fontSize: 11,
                      color: i <= index ? colors.primary : colors.textSecondary,
                      fontWeight: i == index
                          ? FontWeight.bold
                          : FontWeight.normal,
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

class FundApplicationLayout extends StatelessWidget {
  const FundApplicationLayout({
    super.key,
    required this.children,
    required this.action,
    required this.onPressed,
    this.busy = false,
    this.secondary,
    this.onSecondary,
  });
  final List<Widget> children;
  final String action;
  final VoidCallback? onPressed, onSecondary;
  final bool busy;
  final String? secondary;
  @override
  Widget build(BuildContext context) {
    final shape = FilledButton.styleFrom(shape: const StadiumBorder());
    return SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              primary: false,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: children,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppButton(
                  label: action,
                  onPressed: onPressed,
                  isLoading: busy,
                  minHeight: 54,
                  style: shape,
                ),
                if (secondary != null) ...[
                  const SizedBox(height: 14),
                  AppButton(
                    label: secondary!,
                    onPressed: onSecondary,
                    minHeight: 54,
                    variant: AppButtonVariant.secondary,
                    style: OutlinedButton.styleFrom(
                      shape: const StadiumBorder(),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ApplicationHeading extends StatelessWidget {
  const ApplicationHeading(this.tag, this.title, {super.key});
  final String tag, title;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        tag,
        style: context.appTextTheme.numericBody.copyWith(
          color: context.appColors.primary,
          fontSize: 12,
          letterSpacing: .6,
        ),
      ),
      const SizedBox(height: 14),
      Text(
        title,
        style: context.appTextTheme.pageTitle.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 14),
    ],
  );
}

class ApplicationProject extends StatelessWidget {
  const ApplicationProject(this.project, {super.key});
  final FundProject project;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final placeholder = ColoredBox(
      color: context.appColors.primarySubtle,
      child: Icon(Icons.apartment_outlined, color: context.appColors.primary),
    );
    final photo = project.photos.firstOrNull;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox.square(
              dimension: 56,
              child: photo == null
                  ? placeholder
                  : AppRemoteImage(
                      imageUrl: photo,
                      placeholder: placeholder,
                      errorWidget: placeholder,
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.projectName.trim().isEmpty
                      ? l.fundDetailUnknownValue
                      : project.projectName,
                  style: context.appTextTheme.bodyStrong,
                ),
                const SizedBox(height: 3),
                Text(
                  '${l.fundDetailEstimatedYieldAnnualLabel} ${resolveFundProjectYieldDisplay(project)}  |  ${l.fundListPeriodLabel} ${resolvePeriodValue(project)}',
                  style: context.appTextTheme.caption.copyWith(
                    color: context.appColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ApplicationPanel extends StatelessWidget {
  const ApplicationPanel({
    super.key,
    required this.child,
    this.muted = false,
    this.padding = 16,
  });
  final Widget child;
  final bool muted;
  final double padding;
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(
      color: muted ? context.appColors.background : context.appColors.surface,
      borderRadius: BorderRadius.circular(muted ? 14 : 10),
      border: muted ? null : Border.all(color: context.appColors.borderSoft),
    ),
    child: child,
  );
}

class ApplicationValue extends StatelessWidget {
  const ApplicationValue(
    this.label,
    this.value, {
    super.key,
    this.highlight = false,
  });
  final String label, value;
  final bool highlight;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Flexible(
        child: Text(
          label,
          style: context.appTextTheme.bodyMuted.copyWith(fontSize: 13),
        ),
      ),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: context.appTextTheme.bodyStrong.copyWith(
            fontSize: highlight ? 16 : 14,
            color: highlight
                ? context.appColors.primary
                : context.appColors.textPrimary,
          ),
        ),
      ),
    ],
  );
}
