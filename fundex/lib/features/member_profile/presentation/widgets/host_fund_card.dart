import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/host_fund_theme.dart';

class HostFundCard extends StatelessWidget {
  const HostFundCard({
    super.key,
    required this.title,
    required this.cells,
    this.onTap,
    this.footer,
  });
  final String title;
  final VoidCallback? onTap;
  final List<Widget> cells;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final style = HostFundTheme(context);
    return Material(
      color: style.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: style.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Label(context.l10n.hostManageFundName),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  height: 1.3,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: style.panel,
                  border: Border.all(color: style.divider),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, cell) in cells.indexed) ...[
                      if (index > 0)
                        Divider(height: 1, thickness: 1, color: style.divider),
                      cell,
                    ],
                  ],
                ),
              ),
              if (footer != null) ...[const SizedBox(height: 16), footer!],
            ],
          ),
        ),
      ),
    );
  }
}

class FundFieldPair extends StatelessWidget {
  const FundFieldPair(this.first, this.second, {super.key});
  final Widget first, second;
  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: first,
          ),
        ),
        VerticalDivider(
          width: 1,
          thickness: 1,
          color: HostFundTheme(context).divider,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: second,
          ),
        ),
      ],
    ),
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(context).textTheme.labelSmall?.copyWith(
      color: HostFundTheme(context).muted,
      fontSize: 12,
      height: 1.2,
      fontWeight: FontWeight.bold,
    ),
  );
}

class HostFundField extends StatelessWidget {
  const HostFundField(
    this.label,
    this.value, {
    super.key,
    this.unit = '',
    this.numeric = false,
    this.color,
    this.onTap,
  });
  final String label, value, unit;
  final bool numeric;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final number = context.appTextTheme.numericBody.copyWith(
      fontSize: 16,
      height: 1,
      fontWeight: color == null ? FontWeight.w400 : FontWeight.w600,
      color: color ?? context.appColors.textPrimary,
    );
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Label(label),
        const SizedBox(height: 8),
        if (onTap != null)
          HostFundLink(value, onTap!)
        else if (numeric && value != '—')
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: value,
                style: number,
                children: [
                  if (unit.isNotEmpty)
                    TextSpan(
                      text: ' $unit',
                      style: theme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: context.appColors.textPrimary,
                      ),
                    ),
                ],
              ),
            ),
          )
        else
          Text(
            value,
            style: theme.labelMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              height: 1.35,
            ),
          ),
      ],
    );
    return content;
  }
}

class HostFundLink extends StatelessWidget {
  const HostFundLink(this.text, this.onTap, {super.key});
  final String text;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final color = HostFundTheme(context).accent;
    return InkWell(
      onTap: onTap,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 16, color: color),
          ],
        ),
      ),
    );
  }
}

class HostFundYield extends StatelessWidget {
  const HostFundYield(this.value, {super.key});
  final String value;
  @override
  Widget build(BuildContext context) {
    final pct = value.endsWith('%');
    return HostFundField(
      context.l10n.hostManageFundYield,
      pct ? value.substring(0, value.length - 1) : value,
      numeric: pct,
      unit: '%',
    );
  }
}
