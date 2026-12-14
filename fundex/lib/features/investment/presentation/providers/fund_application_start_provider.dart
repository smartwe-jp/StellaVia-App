import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../member_profile/domain/repositories/verification_entry_repository.dart';
import '../../../member_profile/presentation/providers/verification_entry_provider.dart';
import '../../domain/entities/fund_project.dart';
import '../../domain/repositories/fund_project_repository.dart';
import '../support/investment_verification_guard.dart';
import 'fund_project_providers.dart';

enum FundApplicationStatus {
  unavailable,
  login,
  verify,
  corporateVerification,
  soldOut,
  ready,
}

typedef FundApplicationStart = ({
  FundApplicationStatus status,
  FundProject project,
  FundProjectApplyDetail? detail,
});

// Only a mounted application page owns these checks. A new visit or a
// session change must not reuse an earlier member's eligibility.
final fundApplicationStartProvider = FutureProvider.autoDispose
    .family<FundApplicationStart, String>((ref, projectId) {
      return loadFundApplicationStart(
        projectId: projectId,
        signedIn: ref.watch(isAuthenticatedProvider).requireValue,
        projects: ref.watch(fundProjectRepositoryProvider),
        verification: ref.watch(verificationEntryRepositoryProvider),
      );
    });

Future<FundApplicationStart> loadFundApplicationStart({
  required String projectId,
  required bool signedIn,
  required FundProjectRepository projects,
  required VerificationEntryRepository verification,
}) async {
  final project = await projects.fetchFundProjectDetail(id: projectId);
  if (project.id != projectId || project.projectStatus == null) {
    throw const FormatException('Invalid fund project');
  }
  FundApplicationStart blocked(FundApplicationStatus status) =>
      (status: status, project: project, detail: null);
  if (project.projectStatus != 1) {
    return blocked(FundApplicationStatus.unavailable);
  }
  if (!signedIn) return blocked(FundApplicationStatus.login);
  final (member, detail) = await (
    verification.load(),
    projects.fetchFundProjectApplyDetail(projectId: projectId),
  ).wait;
  if (!canProceedWithInvestment(member, InvestmentAction.fundApplication)) {
    return blocked(
      member.kind == VerificationEntryKind.corporate
          ? FundApplicationStatus.corporateVerification
          : FundApplicationStatus.verify,
    );
  }
  if ((detail.projectId.isNotEmpty && detail.projectId != projectId) ||
      detail.availableApplyTotal == null) {
    throw const FormatException('Invalid fund application limits');
  }
  if (detail.availableApplyTotal! <= 0) {
    return blocked(FundApplicationStatus.soldOut);
  }
  return (
    status: FundApplicationStatus.ready,
    project: project,
    detail: detail,
  );
}
