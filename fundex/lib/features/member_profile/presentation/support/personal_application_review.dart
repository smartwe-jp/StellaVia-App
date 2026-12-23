import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/member_profile_details.dart';
import 'member_profile_edit_step.dart';
import 'member_profile_option_item.dart';

typedef ReviewSection = ({
  String title,
  MemberProfileEditStep step,
  List<(String, String)> rows,
});

List<ReviewSection> personalApplicationReview(
  AppLocalizations l,
  MemberProfileDetails data, {
  required String? verifiedPhone,
  required List<MemberProfileOptionItem> occupations,
  required List<MemberProfileOptionItem> experiences,
  required List<MemberProfileOptionItem> risks,
  required List<MemberProfileOptionItem> documents,
  required List<MemberProfileOptionItem> accounts,
}) {
  String label(List<MemberProfileOptionItem> items, String value) =>
      items.where((e) => e.value == value).firstOrNull?.label ?? value;
  final phone = verifiedPhone?.trim() ?? '';
  final photos = [
    if (data.idDocumentPhotoPath?.isNotEmpty == true) l.documentCameraFront,
    if (data.idDocumentObliquePhotoPath?.isNotEmpty == true)
      l.documentCameraTilt,
    if (data.ekycDocumentType != 'my_number' &&
        data.idDocumentBackPhotoPath?.isNotEmpty == true)
      l.documentCameraBack,
    if (data.faceVerified) l.documentCameraFace,
  ];
  final bank = [
    data.bankName,
    data.branchBankName,
    data.branchBankNumber,
    label(accounts, data.bankAccountType),
    data.bankNumber,
    data.bankAccountOwnerName,
  ];
  return [
    (
      title: l.personalStageBasic,
      step: MemberProfileEditStep.basicInfo,
      rows: [
        (l.personalReviewName, data.nameKanji),
        (l.memberProfileBirthdayLabel, data.birthday ?? ''),
        (
          l.profilePhoneLabel,
          phone.isNotEmpty
              ? '$phone（${l.memberProfileOverviewStatusVerified}）'
              : data.phone,
        ),
        (l.profileAddressLabel, data.address),
      ],
    ),
    (
      title: l.personalStageSuitability,
      step: MemberProfileEditStep.suitability,
      rows: [
        (
          l.memberProfileOccupationLabel,
          label(occupations, data.occupationCode),
        ),
        (
          l.personalReviewExperience,
          data.investmentExperienceCodes
              .map((code) => label(experiences, code))
              .join(' · '),
        ),
        (
          l.memberProfileRiskToleranceLabel,
          label(risks, data.riskToleranceCode),
        ),
      ],
    ),
    (
      title: l.personalStageIdentity,
      step: MemberProfileEditStep.ekyc,
      rows: [
        (l.personalReviewDocument, label(documents, data.ekycDocumentType)),
        (l.personalReviewPhotos, photos.join(' · ')),
      ],
    ),
    (
      title: l.personalStageBank,
      step: MemberProfileEditStep.bankAccount,
      rows: [
        (
          l.personalReviewAccount,
          data.skipBankAccount
              ? l.personalReviewSkipped
              : bank.where((value) => value.isNotEmpty).join(' '),
        ),
      ],
    ),
  ];
}
