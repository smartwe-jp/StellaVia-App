import 'package:core_ui_kit/core_ui_kit.dart';
import '../../../../l10n/app_localizations.dart';

AppStatusBadge contractApplicationBadge(AppLocalizations l, int? status) {
  final (label, tone) = switch (status) {
    2 => (l.myPageApplyStatusAwaitingPayment, AppBadgeTone.warning),
    3 => (l.myPageApplyStatusCompleted, AppBadgeTone.success),
    1 => (l.settingsContractApplicationStatus('s1'), AppBadgeTone.danger),
    _ => (
      l.settingsContractApplicationStatus('s$status'),
      AppBadgeTone.neutral,
    ),
  };
  return AppStatusBadge(label: label, tone: tone);
}
