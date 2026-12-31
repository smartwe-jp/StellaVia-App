import 'dart:async';

import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../member_profile/domain/entities/investor_intent.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../../../member_profile/presentation/providers/verification_entry_provider.dart';
import '../../../member_profile/presentation/pages/corporate_verification_modal.dart';
import '../../../member_profile/presentation/support/member_profile_entry_navigation.dart';
import '../../../member_profile/presentation/support/personal_review_status.dart';
import '../../../member_profile/presentation/widgets/missing_investor_intent_sheet.dart';
import '../support/home_member_profile_reminder_support.dart';
import 'home_registration_card.dart';

final homeVerificationReminderProvider =
    FutureProvider.autoDispose<VerificationEntry>((ref) {
      ref.watch(authSessionProvider);
      return ref.watch(verificationEntryRepositoryProvider).load();
    });

class HomeVerificationReminder extends ConsumerStatefulWidget {
  const HomeVerificationReminder({super.key, this.compact = false});
  final bool compact;
  @override
  ConsumerState<HomeVerificationReminder> createState() =>
      _HomeVerificationReminderState();
}

class _HomeVerificationReminderState
    extends ConsumerState<HomeVerificationReminder> {
  bool _opening = false;
  Future<VerificationEntry?> refreshEntry() async {
    try {
      return await ref.refresh(homeVerificationReminderProvider.future);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.uiErrorRequestFailed)),
        );
      }
      return null;
    }
  }

  Future<void> _refreshOnReturn(Future<void> route) async {
    await route;
    if (mounted) ref.invalidate(homeVerificationReminderProvider);
  }

  Future<void> _openReview() =>
      _refreshOnReturn(openPersonalReviewStatus(context, ref));

  Future<void> open() async {
    if (_opening) return;
    _opening = true;
    try {
      var entry = await refreshEntry();
      if (!mounted || entry == null) return;
      InvestorIntent? selectedType;
      if (entry.kind == VerificationEntryKind.choice) {
        final choice = await showMissingInvestorIntentSheet(context);
        if (!mounted || choice == null) return;
        final latest = await refreshEntry();
        if (!mounted || latest == null) return;
        if (latest.kind == VerificationEntryKind.choice &&
            latest.accountKey != entry.accountKey) {
          return;
        }
        entry = latest;
        selectedType = choice;
      }
      final Future<void> route;
      if (entry.kind == VerificationEntryKind.corporate ||
          personalReviewStatus(entry) != null) {
        ref.invalidate(verificationEntryProvider);
        route = context.push<void>(
          '/member-profile/edit',
          extra: shouldPresentMemberProfileEntry(entry),
        );
      } else if (entry.kind == VerificationEntryKind.choice &&
          selectedType == InvestorIntent.corporate) {
        route = openCorporateVerification(context, entry);
      } else {
        route = context.push<void>('/member-profile/onboarding?start=first');
      }
      unawaited(_refreshOnReturn(route));
    } finally {
      // go('/home') can remove a pushed page without completing its Future.
      // Guard only the entry checks and the first navigation frame.
      await WidgetsBinding.instance.endOfFrame;
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final entry = ref.watch(homeVerificationReminderProvider).valueOrNull;
    if (entry == null) return const SizedBox.shrink();
    if (widget.compact) {
      final card = homeMemberCard(entry);
      if (card == null || card == HomeMemberCard.summary) {
        return const SizedBox.shrink();
      }
      return HomeRegistrationCard(
        entry: entry,
        reviewing: card == HomeMemberCard.review,
        onTap: personalReviewStatus(entry) == PersonalReviewStatus.pending
            ? _openReview
            : open,
      );
    }
    if (!shouldShowHomeMemberProfileReminder(entry)) {
      return const SizedBox.shrink();
    }
    final l = context.l10n;
    final rejected =
        personalReviewStatus(entry) == PersonalReviewStatus.rejected;
    final title = rejected
        ? l.personalAuditRetryTitle.replaceAll('\n', ' ')
        : l.homeReminderProfileTitle;
    final message = rejected
        ? l.personalAuditRetryAction
        : l.homeReminderProfileBody;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: FundReminderCard(
        data: FundReminderData(
          leading: const Icon(Icons.badge_outlined),
          title: title,
          message: message,
          onTap: open,
        ),
      ),
    );
  }
}
