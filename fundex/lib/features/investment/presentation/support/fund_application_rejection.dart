import 'dart:async';

import 'package:company_api_runtime/company_api_runtime.dart';
import 'package:flutter/widgets.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/support/app_request_error_message_resolver.dart';
import '../providers/fund_application_start_provider.dart';
import 'fund_project_detail_view_data.dart';

String? fundApplicationServerRejection(Object? error) {
  // Verification and application limits run together via (a, b).wait.
  if (error is ParallelWaitError<Object?, (AsyncError?, AsyncError?)>) {
    return fundApplicationServerRejection(error.errors.$1?.error) ??
        fundApplicationServerRejection(error.errors.$2?.error);
  }
  if (error is! LegacyEnvelopeRejection) return null;
  final message = resolveAppRequestErrorMessage(error, '');
  return message.isEmpty ? null : message;
}

String fundApplicationRejectionMessage(
  BuildContext context,
  FundApplicationStart start,
) {
  final l10n = context.l10n;
  return switch (start.status) {
    FundApplicationStatus.unavailable =>
      start.project.projectStatus == 0
          ? fundDetailWaitNotice(context, start.project)
          : l10n.fundDetailUnavailableAction,
    FundApplicationStatus.soldOut => l10n.fundApplySoldOut,
    FundApplicationStatus.verify => l10n.fundApplyVerificationRequiredMessage,
    FundApplicationStatus.corporateVerification =>
      l10n.corporateInvestmentVerificationRequired,
    FundApplicationStatus.login || FundApplicationStatus.ready =>
      throw StateError('Expected a rejected fund application'),
  };
}
