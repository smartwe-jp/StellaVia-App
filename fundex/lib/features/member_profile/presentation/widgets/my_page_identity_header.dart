import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'my_page_asset_summary.dart' show MyPageHeaderAction;
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../home/presentation/support/home_member_profile_reminder_support.dart';
import '../../../home/presentation/widgets/home_verification_reminder.dart';
import '../providers/member_profile_providers.dart';
import '../support/my_page_identity_display.dart';
import '../../domain/repositories/verification_entry_repository.dart';
import '../support/corporate_progress.dart';

class MyPageIdentityHeader extends ConsumerWidget {
  const MyPageIdentityHeader({
    super.key,
    required this.onNotifications,
    required this.onSettings,
    required this.unread,
  });
  final VoidCallback onNotifications;
  final VoidCallback onSettings;
  final int unread;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(memberBasicProfileProvider);
    final entry = ref.watch(homeVerificationReminderProvider).valueOrNull;
    final l = context.l10n, colors = context.appColors;
    (String, AppBadgeTone)? badge;
    if (entry != null) {
      if (entry.kind == VerificationEntryKind.corporate) {
        badge = (
          corporateStatusSummary(l, entry, overview: true).$1,
          switch (entry.status) {
            'CONFIRMED' => AppBadgeTone.success,
            'REJECTED' || 'EXPIRED' => AppBadgeTone.danger,
            _ => AppBadgeTone.warning,
          },
        );
      } else {
        var email = profile?.email ?? '';
        if (entry.personalStatus == 0 && email.trim().isEmpty) {
          email =
              ref.watch(memberProfileDetailsProvider).valueOrNull?.email ?? '';
        }
        badge = myPageVerificationBadge(l, entry.personalStatus, email);
      }
    }
    final (badgeBackground, badgeInk) = switch (badge?.$2) {
      AppBadgeTone.success => (colors.primarySubtle, colors.primary),
      AppBadgeTone.danger => (colors.dangerSubtle, colors.danger),
      _ => (colors.warningSubtle, colors.warningForeground),
    };
    final locale = Localizations.localeOf(context);
    final name = profile == null ? '—' : myPageDisplayName(locale, profile);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 56,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l.mainTabProfile,
                    style: context.appTextTheme.pageTitle.copyWith(
                      fontSize: 20,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onNotifications,
                  tooltip: l.notificationsTitle,
                  icon: Badge(
                    isLabelVisible: unread > 0,
                    label: Text(unread > 99 ? '99+' : '$unread'),
                    backgroundColor: colors.brandPrimaryBright,
                    child: SvgPicture.asset(
                      'assets/images/home-unverified-bell.svg',
                      width: 20,
                      height: 26,
                    ),
                  ),
                ),
                MyPageHeaderAction(icon: Symbols.settings, onTap: onSettings),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 4),
            child: Wrap(
              spacing: 10,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  locale.languageCode == 'ja'
                      ? name.replaceFirst(RegExp(r'\s*さん$'), ' さま')
                      : name,
                  style: context.appTextTheme.bodyStrong.copyWith(fontSize: 18),
                ),
                if (badge != null)
                  DecoratedBox(
                    decoration: ShapeDecoration(
                      color: badgeBackground,
                      shape: const StadiumBorder(),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 2,
                      ),
                      child: Text(
                        badge.$1,
                        style: context.appTextTheme.caption.copyWith(
                          color: badgeInk,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (entry != null && shouldShowHomeMemberProfileReminder(entry))
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: HomeVerificationReminder(compact: true),
            ),
        ],
      ),
    );
  }
}
