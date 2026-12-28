import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/domain/constants/member_profile_upload_markers.dart';
import 'package:fundex/features/member_profile/presentation/support/member_profile_edit_step.dart';
import 'package:fundex/preview/verification_repository.dart';
import 'package:fundex/preview/verification_scenario.dart';

void main() {
  test(
    'each launch option selects the intended step and ready prerequisites',
    () {
      const steps = {
        '03-01': MemberProfileEditStep.basicInfo,
        '03-02': MemberProfileEditStep.basicInfo,
        '03-03': MemberProfileEditStep.addressInfo,
        '03-04': MemberProfileEditStep.suitability,
        '03-05': MemberProfileEditStep.ekyc,
        '03-06': MemberProfileEditStep.ekyc,
        '03-07': MemberProfileEditStep.realPersonAuth,
        '03-08': MemberProfileEditStep.bankAccount,
        '03-09': MemberProfileEditStep.consent,
        '03-10': MemberProfileEditStep.consent,
        '03-11': MemberProfileEditStep.consent,
        '03-12': MemberProfileEditStep.consent,
        '03-13': MemberProfileEditStep.consent,
      };
      expect(VerificationScenario.values.map((s) => s.id), steps.keys);
      expect(VerificationScenario.parse('face'), VerificationScenario.face);
      for (final entry in steps.entries) {
        final page = VerificationScenario.parse(entry.key);
        final profile = page.seed();
        expect(page.step, entry.value);
        expect(
          profile.completedFlowStepCount,
          greaterThanOrEqualTo(
            entry.value.index > MemberProfileEditStep.realPersonAuth.index
                ? entry.value.index - 1
                : entry.value.index,
          ),
        );
        expect(profile.isComplete, isFalse);
        if (page.step.index > MemberProfileEditStep.ekyc.index) {
          expect(
            isUploadedSelfie(profile.selfiePhotoPath),
            page.step.index > MemberProfileEditStep.realPersonAuth.index,
          );
          expect(profile.idDocumentPhotoPath, startsWith(previewImageBase));
        }
      }
      expect(
        VerificationScenario.parse('basic-info'),
        VerificationScenario.basic,
      );
      expect(() => VerificationScenario.parse('bad'), throwsArgumentError);
    },
  );

  test(
    'draft and submission state stay in one run, failed submission can retry',
    () async {
      final profile = VerificationScenario.consent.seed();
      var submitted = 0;
      final first = VerificationRepository(
        profile,
        (_) => fail('unexpected photo'),
        failNextSubmission: true,
        onSubmitted: () => submitted++,
      );
      await first.saveOnboardingDraft(profile);
      expect(await first.readOnboardingDraft(), profile);
      await expectLater(first.submitProfile(profile), throwsStateError);
      expect(submitted, 0);
      await first.submitProfile(profile);
      expect(submitted, 1);
      final next = VerificationRepository(
        VerificationScenario.document.seed(),
        (_) => fail('unexpected photo'),
      );
      expect(await next.readOnboardingDraft(), isNull);
      expect((await next.readLocalProfile())!.idDocumentPhotoPath, isNull);
      expect(await next.fetchRegionsByZip(zip: '1000005'), hasLength(2));
      expect(await next.fetchRegionsByZip(zip: '0000000'), isEmpty);
    },
  );

  test(
    'camera bytes are copied before cleanup and selfie uses only a receipt',
    () async {
      final dir = await Directory.systemTemp.createTemp(
        'verification-preview-',
      );
      addTearDown(() => dir.delete(recursive: true));
      final file = await File('${dir.path}/sample').writeAsBytes([1, 2, 3]);
      final photos = <List<int>>[];
      final repo = VerificationRepository(VerificationScenario.camera.seed(), (
        bytes,
      ) {
        photos.add(bytes);
        return '${previewImageBase}1';
      });
      expect(
        await repo.uploadProfilePhoto(filePath: file.path, isSelfie: false),
        startsWith(previewImageBase),
      );
      expect(
        await repo.uploadProfilePhoto(filePath: file.path, isSelfie: true),
        selfieUploadCompletedMarker,
      );
      await file.delete();
      expect(photos, [
        [1, 2, 3],
      ]);
    },
  );
}
