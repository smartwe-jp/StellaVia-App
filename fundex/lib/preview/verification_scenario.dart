import '../features/member_profile/domain/constants/member_profile_upload_markers.dart';
import '../features/member_profile/domain/entities/member_profile_details.dart';
import '../features/member_profile/presentation/support/member_profile_edit_step.dart';

enum VerificationScenario {
  guide('03-01', MemberProfileEditStep.basicInfo),
  basic('03-02', MemberProfileEditStep.basicInfo),
  address('03-03', MemberProfileEditStep.addressInfo),
  suitability('03-04', MemberProfileEditStep.suitability),
  document('03-05', MemberProfileEditStep.ekyc),
  camera('03-06', MemberProfileEditStep.ekyc),
  face('03-07', MemberProfileEditStep.realPersonAuth),
  bank('03-08', MemberProfileEditStep.bankAccount),
  consent('03-09', MemberProfileEditStep.consent),
  received('03-10', MemberProfileEditStep.consent),
  pending('03-11', MemberProfileEditStep.consent),
  rejected('03-12', MemberProfileEditStep.consent),
  approved('03-13', MemberProfileEditStep.consent);

  const VerificationScenario(this.id, this.step);
  final String id;
  final MemberProfileEditStep step;

  static VerificationScenario parse(String value) => values.firstWhere(
    (s) =>
        s.id == value ||
        s.name == value ||
        s.step.routeValue == value && s != guide,
    orElse: () => throw ArgumentError.value(value, 'VERIFY_PAGE'),
  );

  MemberProfileDetails seed() {
    final documents = step.index > MemberProfileEditStep.ekyc.index;
    return MemberProfileDetails(
      familyName: '山田',
      givenName: '太郎',
      familyNameKana: 'ヤマダ',
      givenNameKana: 'タロウ',
      familyNameEn: 'YAMADA',
      givenNameEn: 'TARO',
      birthday: '1990-04-01',
      sex: 1,
      nationality: '日本',
      taxcountry: '日本',
      email: 'preview@example.invalid',
      phone: '09000000000',
      zipCode: '1000005',
      address: '東京都千代田区丸の内1-1-1',
      cityAddress: '千代田区丸の内1-1-1',
      prefectureCode: '13',
      employer: 'Demo',
      industry: 'IT',
      occupationCode: 'employee',
      annualIncomeCode: '5_7m',
      financialAssetsCode: '3_5m',
      investmentExperienceCodes: const ['stocks'],
      investmentPurposeCode: 'growth',
      fundSourceCode: 'ok',
      riskToleranceCode: 'accept_loss',
      ekycDocumentType: 'drivers_license',
      idDocumentPhotoPath: documents ? '${previewImageBase}front' : null,
      idDocumentObliquePhotoPath: documents ? '${previewImageBase}tilt' : null,
      idDocumentBackPhotoPath: documents ? '${previewImageBase}back' : null,
      selfiePhotoPath: step.index > MemberProfileEditStep.realPersonAuth.index
          ? selfieUploadCompletedMarker
          : null,
      faceVerified: step.index > MemberProfileEditStep.realPersonAuth.index,
      bankName: 'テスト銀行',
      branchBankName: '丸の内支店',
      branchBankNumber: '001',
      bankNumber: '1234567',
      bankAccountType: 'ordinary',
      bankAccountOwnerName: 'ヤマダ タロウ',
      lastEditingStep: step.index,
    );
  }
}

// The form validates URL-shaped upload receipts. Only the preview image cache
// resolves these keys, using bundled examples or in-memory camera bytes.
const previewImageBase = 'https://verification.invalid/';
