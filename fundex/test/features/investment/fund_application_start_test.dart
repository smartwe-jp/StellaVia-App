import 'dart:async';

import 'package:company_api_runtime/company_api_runtime.dart'
    show LegacyEnvelopeRejection;
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/investment/presentation/support/fund_application_rejection.dart';
import 'package:fundex/features/investment/presentation/providers/fund_application_start_provider.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';
import 'package:fundex/features/investment/domain/repositories/fund_project_repository.dart';
import 'package:fundex/features/member_profile/domain/repositories/verification_entry_repository.dart';

class _Projects extends Fake implements FundProjectRepository {
  int projects = 0, details = 0;
  int status = 1, available = 2;
  String detailId = '42';

  @override
  Future<FundProject> fetchFundProjectDetail({required String id}) async {
    projects++;
    return FundProject(id: id, projectName: 'A', projectStatus: status);
  }

  @override
  Future<FundProjectApplyDetail> fetchFundProjectApplyDetail({
    required String projectId,
  }) async {
    details++;
    return FundProjectApplyDetail(
      projectId: detailId,
      projectName: 'A',
      availableApplyTotal: available,
    );
  }
}

class _Verification extends Fake implements VerificationEntryRepository {
  int checks = 0;
  VerificationEntry member = const VerificationEntry(
    VerificationEntryKind.personal,
    personalStatus: 4,
  );

  @override
  Future<VerificationEntry> load({bool afterSubmission = false}) async {
    checks++;
    return member;
  }
}

void main() {
  late _Projects projects;
  late _Verification verification;
  setUp(() {
    projects = _Projects();
    verification = _Verification();
  });
  Future<FundApplicationStart> load({bool signedIn = true}) =>
      loadFundApplicationStart(
        projectId: '42',
        signedIn: signedIn,
        projects: projects,
        verification: verification,
      );

  test('one fresh lookup per resource per application', () async {
    for (var i = 1; i <= 2; i++) {
      final result = await load();
      expect(result.status, FundApplicationStatus.ready);
      expect(result.project.id, '42');
      expect(result.detail!.availableApplyTotal, 2);
      expect(
        [projects.projects, projects.details, verification.checks],
        [i, i, i],
      );
    }
  });

  test('guests and unopened projects skip private requests', () async {
    expect((await load(signedIn: false)).status, FundApplicationStatus.login);
    projects.status = 0;
    final result = await load();
    expect(result.status, FundApplicationStatus.unavailable);
    expect(result.project.projectStatus, 0);
    expect(
      [projects.projects, projects.details, verification.checks],
      [2, 0, 0],
    );
  });

  test('sold-out and mismatched projects cannot enter the form', () async {
    projects.available = 0;
    expect((await load()).status, FundApplicationStatus.soldOut);
    projects.available = 1;
    projects.detailId = 'other';
    await expectLater(load(), throwsFormatException);
  });

  test(
    'corporate status and personal eligibility are evaluated on each tap',
    () async {
      for (final member in [
        const VerificationEntry(
          VerificationEntryKind.personal,
          personalStatus: 1,
        ),
        const VerificationEntry(
          VerificationEntryKind.corporate,
          status: 'DRAFT',
          personalStatus: 4,
        ),
      ]) {
        verification.member = member;
        expect(
          (await load()).status,
          member.kind == VerificationEntryKind.corporate
              ? FundApplicationStatus.corporateVerification
              : FundApplicationStatus.verify,
        );
      }
      for (final member in [
        const VerificationEntry(
          VerificationEntryKind.personal,
          personalStatus: 5,
        ),
        const VerificationEntry(
          VerificationEntryKind.corporate,
          status: 'CONFIRMED',
        ),
      ]) {
        verification.member = member;
        expect((await load()).status, FundApplicationStatus.ready);
      }
    },
  );

  test('closed funds skip eligibility and application limits', () async {
    projects.status = 3;
    expect((await load()).status, FundApplicationStatus.unavailable);
    expect([projects.details, verification.checks], [0, 0]);
  });

  test('preserves a business rejection from either parallel lookup', () async {
    for (final first in [true, false]) {
      final rejected = Future<int>.error(
        LegacyEnvelopeRejection('入力した情報を検査して下さい'),
      );
      final ok = Future<int>.value(1);
      final combined = first ? (rejected, ok).wait : (ok, rejected).wait;
      await expectLater(
        combined,
        throwsA(
          predicate<Object>(
            (e) => fundApplicationServerRejection(e) == '入力した情報を検査して下さい',
          ),
        ),
      );
    }
  });

  test(
    'timeouts, malformed responses and technical failures remain retryable',
    () async {
      for (final error in [
        TimeoutException('offline'),
        const FormatException('Invalid fund project'),
        StateError('Failed to load fund project detail.'),
        LegacyEnvelopeRejection('Internal Server Error'),
      ]) {
        expect(fundApplicationServerRejection(error), isNull);
        await expectLater(
          (Future<int>.value(1), Future<int>.error(error)).wait,
          throwsA(
            predicate<Object>((e) => fundApplicationServerRejection(e) == null),
          ),
        );
      }
    },
  );
}
