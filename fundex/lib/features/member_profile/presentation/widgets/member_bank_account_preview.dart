import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../wallet/presentation/providers/wallet_providers.dart';
import '../support/member_bank_account_preview.dart';

class MemberBankAccountPreview extends ConsumerWidget {
  const MemberBankAccountPreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final text = context.appTextTheme;
    return ref
        .watch(walletBankAccountListProvider)
        .when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(child: AppLoadingIndicator()),
          ),
          error: (_, __) => Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l.uiErrorRequestFailed, style: text.bodyMuted),
              TextButton(
                onPressed: () => ref.invalidate(walletBankAccountListProvider),
                child: Text(l.commonRetry),
              ),
            ],
          ),
          data: (accounts) {
            if (accounts.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(l.personalReviewSkipped, style: text.bodyMuted),
              );
            }
            final rows = memberBankAccountPreviews(accounts);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, row) in rows.indexed) ...[
                  if (index > 0)
                    Divider(height: 1, color: context.appColors.borderSoft),
                  for (final (label, value, isBank) in [
                    (l.walletBankNameLabel, row.bank, true),
                    (l.walletBranchNameLabel, row.branch, false),
                    (l.walletAccountNumberLabel, row.number, false),
                    (l.walletAccountHolderLabel, row.holder, false),
                  ])
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(label, style: text.bodyMuted),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  value,
                                  style: isBank ? text.bodyStrong : text.body,
                                ),
                                if (isBank)
                                  _BankRegionLabel(
                                    row.overseas
                                        ? l.walletBankSettingsOverseasChipLabel
                                        : l.walletBankSettingsDomesticChipLabel,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            );
          },
        );
  }
}

class _BankRegionLabel extends StatelessWidget {
  const _BankRegionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: StadiumBorder(side: BorderSide(color: colors.borderSoft)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: UiTokens.spacing8,
          vertical: 2,
        ),
        child: Text(
          label,
          style: context.appTextTheme.chip.copyWith(
            color: colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
