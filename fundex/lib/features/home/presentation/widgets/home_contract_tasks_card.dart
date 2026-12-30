import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../providers/home_contract_tasks_provider.dart';

class HomeContractTasksCard extends ConsumerStatefulWidget {
  const HomeContractTasksCard({super.key});

  @override
  ConsumerState<HomeContractTasksCard> createState() =>
      _HomeContractTasksCardState();
}

class _HomeContractTasksCardState extends ConsumerState<HomeContractTasksCard> {
  bool _opening = false;

  Future<void> _open([HomeContractTask? selected]) async {
    if (_opening) return;
    _opening = true;
    final owner = ref.read(homeContractTasksProvider.notifier);
    try {
      final choice =
          selected ??
          await AppBottomSheet.showAdaptive<HomeContractTask>(
            context: context,
            useRootNavigator: true,
            builder: (_) => _TaskSheet(owner: owner),
          );
      if (!mounted ||
          choice == null ||
          ref.read(homeContractTasksProvider.notifier) != owner) {
        return;
      }
      final task = ref
          .read(homeContractTasksProvider)
          .where((t) => t.key == choice.key)
          .firstOrNull;
      if (task == null) return;
      await context.push(task.detailLocation);
      if (mounted && ref.read(homeContractTasksProvider.notifier) == owner) {
        await owner.refresh();
      }
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(homeContractTasksProvider);
    if (tasks.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: AppCard(
        borderColor: context.appColors.primary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Heading(count: tasks.length),
            const SizedBox(height: 6),
            for (final task in tasks.take(2)) ...[
              if (task != tasks.first) const Divider(height: 1),
              _TaskRow(task: task, onTap: () => _open(task)),
            ],
            const SizedBox(height: 6),
            AppButton(
              style: FilledButton.styleFrom(shape: const StadiumBorder()),
              onPressed: () => _open(tasks.length == 1 ? tasks.first : null),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(switch (tasks) {
                      [final task] when task.sale => l.secondaryListingDetail,
                      [_] => l.secondaryMarketApplicationDetail,
                      _ => l.homeTasksViewAll,
                    }, textAlign: TextAlign.center),
                  ),
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.count});
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final text = context.appTextTheme;
    return Row(
      children: [
        Icon(Icons.fact_check_outlined, color: colors.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(context.l10n.homeTasksTitle, style: text.cardTitle),
        ),
        const SizedBox(width: 8),
        DecoratedBox(
          decoration: ShapeDecoration(
            color: colors.primary,
            shape: const StadiumBorder(),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            child: Text(
              context.l10n.homeTasksCount(count),
              style: text.chip.copyWith(color: colors.onDark),
            ),
          ),
        ),
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task, required this.onTap});
  final HomeContractTask task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = context.appTextTheme;
    final (label, tone) = switch (task.source) {
      HomeTaskSource.sale => (l.tradeSubSell, AppBadgeTone.subtle),
      HomeTaskSource.fund => (l.homeTasksDepositPending, AppBadgeTone.warning),
      HomeTaskSource.purchase when task.deposit => (
        l.homeTasksDepositConfirming,
        AppBadgeTone.warning,
      ),
      HomeTaskSource.purchase => (l.tradeSubBuy, AppBadgeTone.success),
    };
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            AppStatusBadge(label: label, tone: tone),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.name.isNotEmpty
                        ? task.name
                        : task.deposit
                        ? l.secondaryMarketApplicationDetail
                        : l.secondaryMarketContract,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyStrong,
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      task.deposit
                          ? '${l.hostManageFundDepositDue}  ${task.deadline ?? l.myPageApplyStatusPendingConfirmation}'
                          : l.homeTasksSignature,
                      maxLines: 1,
                      style: text.caption,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: context.appColors.primary),
          ],
        ),
      ),
    );
  }
}

class _TaskSheet extends ConsumerWidget {
  const _TaskSheet({required this.owner});
  final HomeContractTasks owner;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(homeContractTasksProvider);
    if (tasks.isEmpty ||
        ref.watch(homeContractTasksProvider.notifier) != owner) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && ModalRoute.of(context)?.isCurrent == true) {
          Navigator.pop(context);
        }
      });
      return const SizedBox.shrink();
    }
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Heading(count: tasks.length),
          const SizedBox(height: 12),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: tasks.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) => _TaskRow(
                task: tasks[index],
                onTap: () => Navigator.pop(context, tasks[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
