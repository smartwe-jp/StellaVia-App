import 'dart:io';
import 'dart:typed_data';

import '../features/member_profile/domain/constants/member_profile_upload_markers.dart';
import '../features/member_profile/domain/entities/member_profile_details.dart';
import '../features/member_profile/domain/entities/member_profile_region.dart';
import '../features/member_profile/domain/repositories/member_profile_repository.dart';

class VerificationRepository implements MemberProfileRepository {
  VerificationRepository(
    this._profile,
    this.storeImage, {
    this.failNextSubmission = false,
    this.onSubmitted,
  });
  final String Function(Uint8List) storeImage;
  MemberProfileDetails? _profile;
  MemberProfileDetails? _draft;
  bool failNextSubmission;
  final void Function()? onSubmitted;

  @override
  Future<MemberProfileDetails?> readLocalProfile() async => _profile;
  @override
  Future<void> saveLocalProfile(MemberProfileDetails profile) async {
    _profile = profile;
  }

  @override
  Future<void> clearLocalProfile() async {
    _profile = null;
  }

  @override
  Future<MemberProfileDetails?> readOnboardingDraft() async => _draft;
  @override
  Future<void> saveOnboardingDraft(MemberProfileDetails profile) async {
    _draft = profile;
  }

  @override
  Future<void> clearOnboardingDraft() async {
    _draft = null;
  }

  @override
  Future<void> syncLocalProfileFromRemote() async {}

  @override
  Future<List<MemberProfileRegion>> fetchRegionsByZip({
    required String zip,
  }) async => zip == '1000005'
      ? const [
          MemberProfileRegion(
            jpName: '東京都',
            parentId: null,
            regionId: 13,
            regionType: 0,
            roomName: '',
          ),
          MemberProfileRegion(
            jpName: '千代田区丸の内',
            parentId: 13,
            regionId: 13101,
            regionType: 1,
            roomName: '',
          ),
        ]
      : const [];

  @override
  Future<String> uploadProfilePhoto({
    required String filePath,
    required bool isSelfie,
  }) async {
    if (isSelfie) return selfieUploadCompletedMarker;
    return storeImage(await File(filePath).readAsBytes());
  }

  @override
  Future<String> uploadAvatar({required String filePath}) =>
      throw UnsupportedError('avatar');

  @override
  Future<void> submitProfile(MemberProfileDetails profile) async {
    if (failNextSubmission) {
      failNextSubmission = false;
      throw StateError('Failed to save member profile.');
    }
    onSubmitted?.call();
  }
}
