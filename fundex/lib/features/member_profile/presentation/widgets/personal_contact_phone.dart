import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../settings/presentation/providers/settings_two_factor_providers.dart';

class PersonalContactPhone extends ConsumerWidget {
  const PersonalContactPhone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final colors = context.appColors;
    final status = ref.watch(settingsRemoteVerificationStatusProvider);
    final verified = status.asData?.value?.isPhoneVerified == true;
    final phone = status.asData?.value?.phone?.trim() ?? '';
    void openVerification() =>
        context.push('/profile/settings/two-factor/phone');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppFieldLabel(label: l.personalMobileLabel),
        const SizedBox(height: 8),
        InputDecorator(
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
          child: Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: verified || status.isLoading ? null : openVerification,
                  child: Text(
                    verified ? phone : l.memberProfilePhoneHint,
                    style: context.appTextTheme.inputText.copyWith(
                      color: verified
                          ? colors.textPrimary
                          : colors.textSecondary,
                    ),
                  ),
                ),
              ),
              if (!verified) ...[
                const SizedBox(width: 6),
                if (status.isLoading)
                  const SizedBox.square(
                    dimension: 18,
                    child: AppLoadingIndicator(),
                  )
                else
                  ContactFieldAction(
                    label: l.personalSmsAction,
                    onPressed: openVerification,
                  ),
              ],
            ],
          ),
        ),
        if (verified) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.primarySubtle,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.check_rounded, color: colors.primary, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.personalSmsVerified,
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(color: colors.primary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class ContactFieldAction extends StatelessWidget {
  const ContactFieldAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  @override
  Widget build(BuildContext context) => AppButton(
    fullWidth: false,
    minHeight: 34,
    label: label,
    isLoading: loading,
    onPressed: onPressed,
    style: FilledButton.styleFrom(
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: Theme.of(context).textTheme.labelMedium,
    ),
  );
}
