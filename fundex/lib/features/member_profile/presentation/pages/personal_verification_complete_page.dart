import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../widgets/personal_registration_reward.dart';

class PersonalVerificationCompletePage extends StatelessWidget {
  const PersonalVerificationCompletePage({
    super.key,
    required this.miles,
    required this.onFunds,
    this.loading = false,
    this.onDetails,
    this.campaign,
  });
  final num? miles;
  final bool loading;
  final VoidCallback onFunds;
  final VoidCallback? onDetails;
  final String? campaign;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final text = Theme.of(context).textTheme;
    const white = AppColorTokens.brandWhite;
    final plain = TextButton.styleFrom(foregroundColor: white);
    void home() => context.go('/home');
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColorTokens.brandNavy,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                sliver: SliverFillRemaining(
                  hasScrollBody: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: onDetails == null
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.spaceBetween,
                        children: [
                          if (onDetails != null)
                            Flexible(
                              child: TextButton(
                                style: plain,
                                onPressed: onDetails,
                                child: Text(l.memberProfileOverviewTitle),
                              ),
                            ),
                          IconButton(
                            color: white,
                            tooltip: l.commonClose,
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              if (context.canPop()) {
                                context.pop();
                              } else {
                                home();
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Center(
                        child: CircleAvatar(
                          radius: 36,
                          backgroundColor: AppColorTokens.brandViolet,
                          child: Icon(
                            Icons.check_rounded,
                            color: white,
                            size: 38,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l.personalApprovedTitle,
                        textAlign: TextAlign.center,
                        style: text.headlineSmall?.copyWith(
                          color: white,
                          fontWeight: FontWeight.bold,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l.personalApprovedBody,
                        textAlign: TextAlign.center,
                        style: text.bodyMedium?.copyWith(
                          color: white.withValues(alpha: .83),
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (loading)
                        const Center(
                          child: CircularProgressIndicator(color: white),
                        )
                      else if (miles != null)
                        PersonalRegistrationReward(miles: miles!),
                      if (campaign != null) ...[
                        const SizedBox(height: 16),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: white.withValues(alpha: .08),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Text(
                              campaign!,
                              style: text.bodySmall?.copyWith(
                                height: 1.6,
                                color: white,
                              ),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      const Spacer(),
                      AppButton(
                        label: l.personalApprovedFunds,
                        minHeight: 54,
                        onPressed: onFunds,
                        style: FilledButton.styleFrom(
                          shape: const StadiumBorder(),
                          backgroundColor: white,
                          foregroundColor: AppColorTokens.brandPurple,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextButton(
                        style: plain,
                        onPressed: home,
                        child: Text(l.personalReceivedHome),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
