import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../app/localization/app_localizations_ext.dart';

class HostFundContent<T> extends StatelessWidget {
  const HostFundContent({
    super.key,
    required this.state,
    required this.retry,
    required this.builder,
  });
  final AsyncValue<T> state;
  final VoidCallback retry;
  final Widget Function(T) builder;
  @override
  Widget build(BuildContext context) => state.when(
    skipLoadingOnReload: false,
    data: builder,
    loading: () => const Center(child: CircularProgressIndicator.adaptive()),
    error: (_, __) => AppCard(
      child: Column(
        children: [
          Text(context.l10n.myPageChartLoadFailed),
          TextButton(onPressed: retry, child: Text(context.l10n.commonRetry)),
        ],
      ),
    ),
  );
}

class HostFundEmpty extends StatelessWidget {
  const HostFundEmpty(this.message, {super.key, this.pending = false});
  final String message;
  final bool pending;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 360),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 48),
      child: Column(
        children: [
          SvgPicture.asset(
            'assets/images/mypage-menu-funds.svg',
            width: 48,
            height: 48,
            colorFilter: ColorFilter.mode(
              context.appColors.brandPrimaryBright,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 20,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            pending ? l.hostManageFundPendingHint : l.hostManageFundEmptyHint,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(fontSize: 13, height: 1.6),
          ),
          const SizedBox(height: 24),
          AppButton(
            label: l.hostManageGoFundList,
            fullWidth: false,
            minHeight: 48,
            onPressed: () => context.go('/funds'),
            style: FilledButton.styleFrom(
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
