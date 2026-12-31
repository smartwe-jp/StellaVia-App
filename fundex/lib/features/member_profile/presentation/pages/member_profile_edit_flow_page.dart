import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/config/environment_provider.dart';
import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/support/app_permission_dialogs.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/domain/entities/auth_user.dart' as app_auth;
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../settings/presentation/providers/settings_content_providers.dart';
import '../../../settings/presentation/providers/settings_two_factor_providers.dart';
import '../../domain/entities/member_profile_details.dart';
import '../../domain/constants/member_profile_upload_markers.dart';
import 'edit_flow_steps/member_profile_real_person_auth_step_page.dart';
import 'personal_document_camera_page.dart';
import 'personal_application_received_page.dart';
import '../support/personal_application_review.dart';
import '../widgets/personal_review_cards.dart';
import '../../domain/entities/member_profile_region.dart';
import '../pages/edit_flow_steps/member_profile_address_info_step_page.dart';
import '../pages/edit_flow_steps/member_profile_bank_account_step_page.dart';
import '../pages/edit_flow_steps/member_profile_basic_info_step_page.dart';
import '../pages/edit_flow_steps/member_profile_consent_step_page.dart';
import '../pages/edit_flow_steps/member_profile_ekyc_step_page.dart';
import '../pages/edit_flow_steps/member_profile_suitability_step_page.dart';
import '../providers/member_profile_providers.dart';
import '../support/member_profile_postal_address.dart';
import '../widgets/personal_verification_guide.dart';
import '../widgets/postal_lookup_dialog.dart';
import '../support/member_profile_bank_account_owner_matcher.dart';
import '../support/member_profile_edit_step.dart';
import '../support/member_profile_edit_step_presenter.dart';
import '../support/member_profile_option_item.dart';
import '../support/profile_document_image_picker.dart';
import '../support/document_capture_plan.dart';

enum _MemberProfileEditFlowMode { flow, section }

class MemberProfileEditFlowPage extends ConsumerStatefulWidget {
  const MemberProfileEditFlowPage({
    super.key,
    this.initialStep,
    this.showIntro = true,
    this.startWithCamera = false,
  }) : _mode = _MemberProfileEditFlowMode.flow;

  const MemberProfileEditFlowPage.section({
    super.key,
    required this.initialStep,
  }) : showIntro = false,
       startWithCamera = false,
       _mode = _MemberProfileEditFlowMode.section;

  final _MemberProfileEditFlowMode _mode;
  final MemberProfileEditStep? initialStep;
  final bool showIntro;
  final bool startWithCamera;

  bool get isSingleSectionMode => _mode == _MemberProfileEditFlowMode.section;

  @override
  ConsumerState<MemberProfileEditFlowPage> createState() =>
      _MemberProfileEditFlowPageState();
}

class _MemberProfileEditFlowPageState
    extends ConsumerState<MemberProfileEditFlowPage> {
  late final TextEditingController _familyNameController;
  late final TextEditingController _givenNameController;
  late final TextEditingController _familyNameKanaController;
  late final TextEditingController _givenNameKanaController;
  late final TextEditingController _familyNameRomanController;
  late final TextEditingController _givenNameRomanController;
  late final TextEditingController _birthdayController;
  final _nationalityController = TextEditingController();
  bool _skipBankAccount = false;
  bool _facePassed = false;
  late final TextEditingController _taxCountryController;
  late final TextEditingController _postalCodeController;
  late final TextEditingController _prefectureController;
  late final TextEditingController _cityAddressController;
  late final TextEditingController _bankNameController;
  late final TextEditingController _branchNameController;
  late final TextEditingController _branchNumberController;
  late final TextEditingController _accountNumberController;
  final _domesticHolder = TextEditingController();
  final _overseasHolder = TextEditingController();
  String? _prefilledHolder;

  TextEditingController get _accountHolderController =>
      _bankRegionType == _bankRegionOverseas
      ? _overseasHolder
      : _domesticHolder;

  late final TextEditingController _accountHolderAddressController;
  late final TextEditingController _accountHolderNationalityController;
  late final TextEditingController _swiftCodeController;
  late final TextEditingController _bankCountryController;
  late final TextEditingController _branchAddressController;

  MemberProfileEditStep _currentStep = MemberProfileEditStep.basicInfo;
  DateTime? _birthday;
  int? _sex;
  String? _industry;
  final _employerController = TextEditingController();
  String? _occupation;
  String? _annualIncome;
  String? _financialAssets;
  String? _investmentPurpose;
  String? _fundSource = 'ok';
  String? _riskTolerance;
  String? _documentType = 'drivers_license';
  String? _accountType = 'ordinary';
  String? _bankRegionType = _bankRegionDomestic;
  String _phoneIntlCode = '81';
  String _phone = '';
  String _email = '';
  String? _documentPhotoPath;
  String? _documentObliquePhotoPath;
  String? _documentBackPhotoPath;
  String? _selfiePhotoPath;
  DateTime? _completedAt;
  final Set<String> _selectedExperiences = <String>{};
  bool _electronicConsent = false;
  bool _antiSocialConsent = false;
  bool _privacyConsent = false;
  bool _isLoading = true;
  bool _showGuide = false;
  bool _applicationReceived = false;
  bool _isSubmitting = false;
  bool _isUploadingPhoto = false;
  bool _isAddressSearching = false;
  final _postalFocus = FocusNode();
  final _buildingController = TextEditingController();

  bool get _selfieUploaded =>
      isUploadedSelfie(_selfiePhotoPath) ||
      (_selfiePhotoPath == testSelfieUploadFallbackMarker &&
          ref.read(appEnvironmentProvider).allowsTestSelfieUploadFailure);

  bool get _isSingleSectionMode => widget.isSingleSectionMode;

  @override
  void initState() {
    super.initState();
    if (_isSingleSectionMode) {
      _currentStep = widget.initialStep ?? MemberProfileEditStep.basicInfo;
    }
    _familyNameController = TextEditingController();
    _givenNameController = TextEditingController();
    _familyNameKanaController = TextEditingController();
    _givenNameKanaController = TextEditingController();
    _familyNameRomanController = TextEditingController();
    _givenNameRomanController = TextEditingController();
    _birthdayController = TextEditingController();
    _taxCountryController = TextEditingController();
    _postalCodeController = TextEditingController();
    _prefectureController = TextEditingController();
    _cityAddressController = TextEditingController();
    _bankNameController = TextEditingController();
    _branchNameController = TextEditingController();
    _branchNumberController = TextEditingController();
    _accountNumberController = TextEditingController();
    _accountHolderAddressController = TextEditingController();
    _accountHolderNationalityController = TextEditingController();
    _swiftCodeController = TextEditingController();
    _bankCountryController = TextEditingController();
    _branchAddressController = TextEditingController();
    _registerTextFieldListeners();
    _loadInitialData();
  }

  @override
  void dispose() {
    _unregisterTextFieldListeners();
    _familyNameController.dispose();
    _givenNameController.dispose();
    _familyNameKanaController.dispose();
    _givenNameKanaController.dispose();
    _familyNameRomanController.dispose();
    _givenNameRomanController.dispose();
    _birthdayController.dispose();
    _nationalityController.dispose();
    _taxCountryController.dispose();
    _postalFocus.dispose();
    _buildingController.dispose();
    _postalCodeController.dispose();
    _prefectureController.dispose();
    _employerController.dispose();
    _cityAddressController.dispose();
    _bankNameController.dispose();
    _branchNameController.dispose();
    _branchNumberController.dispose();
    _accountNumberController.dispose();
    _domesticHolder.dispose();
    _overseasHolder.dispose();
    _accountHolderAddressController.dispose();
    _accountHolderNationalityController.dispose();
    _swiftCodeController.dispose();
    _bankCountryController.dispose();
    _branchAddressController.dispose();
    super.dispose();
  }

  void _registerTextFieldListeners() {
    for (final TextEditingController controller in _trackedTextControllers) {
      controller.addListener(_onTrackedFieldChanged);
    }
  }

  void _unregisterTextFieldListeners() {
    for (final TextEditingController controller in _trackedTextControllers) {
      controller.removeListener(_onTrackedFieldChanged);
    }
  }

  List<TextEditingController> get _trackedTextControllers =>
      <TextEditingController>[
        _familyNameController,
        _givenNameController,
        _familyNameKanaController,
        _givenNameKanaController,
        _familyNameRomanController,
        _givenNameRomanController,
        _birthdayController,
        _nationalityController,
        _taxCountryController,
        _postalCodeController,
        _prefectureController,
        _employerController,
        _cityAddressController,
        _buildingController,
        _bankNameController,
        _branchNameController,
        _branchNumberController,
        _accountNumberController,
        _domesticHolder,
        _overseasHolder,
        _accountHolderAddressController,
        _accountHolderNationalityController,
        _swiftCodeController,
        _bankCountryController,
        _branchAddressController,
      ];

  void _onTrackedFieldChanged() {
    if (!mounted || _isLoading) {
      return;
    }
    setState(() {});
  }

  void _applyUserChange(VoidCallback change) {
    if (!mounted) {
      return;
    }
    setState(change);
  }

  Future<bool> _shouldImportOnboardingDraft(
    MemberProfileDetails? onboardingDraft,
  ) async {
    if (_isSingleSectionMode || onboardingDraft == null || !mounted) {
      return false;
    }
    if (!onboardingDraft.hasAnyInput) {
      return false;
    }
    final l10n = context.l10n;
    final shouldImport = await AppDialogs.showAdaptiveAlert<bool>(
      context: context,
      title: l10n.memberProfileDraftImportTitle,
      message: l10n.memberProfileDraftImportMessage,
      actions: <AppDialogAction<bool>>[
        AppDialogAction<bool>(
          label: l10n.memberProfileDraftImportSkipAction,
          value: false,
        ),
        AppDialogAction<bool>(
          label: l10n.memberProfileDraftImportAction,
          value: true,
          isDefaultAction: true,
        ),
      ],
    );
    return shouldImport ?? false;
  }

  Future<void> _loadInitialData() async {
    try {
      if (_isSingleSectionMode) {
        await ref.read(syncMemberProfileFromRemoteUseCaseProvider).call();
        ref.invalidate(currentAuthUserProvider);
      }
      final MemberProfileDetails? officialProfile = await ref
          .read(loadMemberProfileDetailsUseCaseProvider)
          .call();
      final MemberProfileDetails? onboardingDraft = _isSingleSectionMode
          ? null
          : await ref
                .read(memberProfileRepositoryProvider)
                .readOnboardingDraft();
      final app_auth.AuthUser? authUser = await ref
          .read(currentAuthUserProvider.future)
          .catchError((Object _) => null);
      final bool shouldImportDraft = await _shouldImportOnboardingDraft(
        onboardingDraft,
      );
      final MemberProfileDetails? savedProfile = shouldImportDraft
          ? onboardingDraft
          : officialProfile;
      if (!mounted) return;
      _facePassed = savedProfile?.faceVerified ?? false;
      final (String savedPrefectureFromAddress, String savedCityFromAddress) =
          _splitAddressFields(savedProfile?.address ?? '');
      final (String authPrefectureFromAddress, String authCityFromAddress) =
          _splitAddressFields(authUser?.address ?? '');

      final (String legacyFamilyName, String legacyGivenName) =
          _splitJapaneseName(savedProfile?.nameKanji ?? '');
      final (String legacyFamilyNameKana, String legacyGivenNameKana) =
          _splitJapaneseName(savedProfile?.katakana ?? '');
      final (String authFamilyNameKana, String authGivenNameKana) =
          _splitJapaneseName(authUser?.katakana ?? '');
      final Map<String, dynamic>? authBank = authUser?.bank;

      if (!mounted) {
        return;
      }
      final l10n = context.l10n;

      setState(() {
        _familyNameController.text = _firstNonEmpty(<String>[
          savedProfile?.familyName ?? '',
          legacyFamilyName,
          authUser?.lastName ?? '',
        ]);
        _givenNameController.text = _firstNonEmpty(<String>[
          savedProfile?.givenName ?? '',
          legacyGivenName,
          authUser?.firstName ?? '',
        ]);
        _familyNameKanaController.text = _firstNonEmpty(<String>[
          savedProfile?.familyNameKana ?? '',
          legacyFamilyNameKana,
          authFamilyNameKana,
        ]);
        _givenNameKanaController.text = _firstNonEmpty(<String>[
          savedProfile?.givenNameKana ?? '',
          legacyGivenNameKana,
          authGivenNameKana,
        ]);
        _familyNameRomanController.text = _firstNonEmpty(<String>[
          savedProfile?.familyNameEn ?? '',
          authUser?.lastNameEn ?? '',
        ]);
        _givenNameRomanController.text = _firstNonEmpty(<String>[
          savedProfile?.givenNameEn ?? '',
          authUser?.firstNameEn ?? '',
        ]);
        _phone = savedProfile?.phone.trim().isNotEmpty == true
            ? savedProfile!.phone.trim()
            : (authUser?.phone?.trim().isNotEmpty == true
                  ? authUser!.phone!.trim()
                  : (authUser?.mobile?.trim() ?? ''));
        _postalCodeController.text = _firstNonEmpty(<String>[
          savedProfile?.zipCode ?? '',
          authUser?.zipCode ?? '',
        ]);
        _cityAddressController.text = _firstNonEmpty(<String>[
          savedCityFromAddress,
          authCityFromAddress,
          savedProfile?.cityAddress ?? '',
          savedProfile?.address ?? '',
          authUser?.address ?? '',
        ]);
        if (shouldImportDraft &&
            onboardingDraft != null &&
            !onboardingDraft.address.endsWith(onboardingDraft.cityAddress)) {
          final lines = splitPersonalAddressDraft(onboardingDraft.cityAddress);
          if (lines != null) {
            _cityAddressController.text = lines.street;
            _buildingController.text = lines.building;
          }
        }
        _birthday = _tryParseBirthday(
          savedProfile?.birthday ?? authUser?.birthday,
        );
        _birthdayController.text = _birthday == null
            ? ''
            : _formatDate(_birthday!);
        _sex = _normalizeSex(savedProfile?.sex ?? authUser?.sex);
        _skipBankAccount = savedProfile?.skipBankAccount == true;
        _nationalityController.text = _firstNonEmpty([
          savedProfile?.nationality ?? '',
          authUser?.nationality ?? '',
          '日本',
        ]);
        _taxCountryController.text = _firstNonEmpty(<String>[
          savedProfile?.taxcountry ?? '',
          authUser?.taxcountry ?? '',
          '日本',
        ]);
        _prefectureController.text = _firstNonEmpty(<String>[
          savedPrefectureFromAddress,
          authPrefectureFromAddress,
          _prefectureInputValue(l10n, savedProfile?.prefectureCode ?? ''),
        ]);
        _employerController.text = savedProfile?.employer ?? '';
        _industry = memberIndustryCodes.contains(savedProfile?.industry)
            ? savedProfile!.industry
            : null;
        _occupation = _emptyToNull(savedProfile?.occupationCode);
        _annualIncome = _emptyToNull(savedProfile?.annualIncomeCode);
        _financialAssets = _emptyToNull(savedProfile?.financialAssetsCode);
        _investmentPurpose = _emptyToNull(savedProfile?.investmentPurposeCode);
        _fundSource = _emptyToNull(savedProfile?.fundSourceCode) ?? 'ok';
        _riskTolerance = _emptyToNull(savedProfile?.riskToleranceCode);
        _documentType =
            _emptyToNull(savedProfile?.ekycDocumentType) ?? 'drivers_license';
        _bankRegionType =
            _normalizeBankRegionType(
              _emptyToNull(savedProfile?.bankRegionType),
            ) ??
            _bankRegionTypeFromBank(authBank);
        _accountType =
            _normalizeAccountType(
              _emptyToNull(savedProfile?.bankAccountType) ??
                  _emptyToNull(_readBankString(authBank, 'bankAccountType')),
            ) ??
            'ordinary';
        _phoneIntlCode = _firstNonEmpty(<String>[
          savedProfile?.phoneIntlCode ?? '',
          authUser?.intlTelCode ?? '',
          '81',
        ]);
        _email = _firstNonEmpty(<String>[
          savedProfile?.email ?? '',
          authUser?.email ?? '',
        ]);
        _documentPhotoPath = _emptyToNull(savedProfile?.idDocumentPhotoPath);
        _documentObliquePhotoPath = _emptyToNull(
          savedProfile?.idDocumentObliquePhotoPath,
        );
        _documentBackPhotoPath = _emptyToNull(
          savedProfile?.idDocumentBackPhotoPath,
        );
        if (!_documentTypeRequiresBack(_documentType)) {
          _documentBackPhotoPath = null;
        }
        _selfiePhotoPath = _emptyToNull(savedProfile?.selfiePhotoPath);
        _bankNameController.text = _firstNonEmpty(<String>[
          savedProfile?.bankName ?? '',
          _readBankString(authBank, 'bankName'),
        ]);
        _branchNameController.text = _firstNonEmpty(<String>[
          savedProfile?.branchBankName ?? '',
          _readBankString(authBank, 'branchBankName'),
        ]);
        _branchNumberController.text = _firstNonEmpty(<String>[
          savedProfile?.branchBankNumber ?? '',
          _readBankString(authBank, 'branchBankNumber'),
        ]);
        _accountNumberController.text = _firstNonEmpty(<String>[
          savedProfile?.bankNumber ?? '',
          _readBankString(authBank, 'bankNumber'),
        ]);
        _accountHolderController.text = _firstNonEmpty(<String>[
          savedProfile?.bankAccountOwnerName ?? '',
          _readBankString(authBank, 'bankAccountOwnerName'),
        ]);
        _accountHolderAddressController.text = _firstNonEmpty(<String>[
          savedProfile?.bankAccountOwnerAddress ?? '',
          _readBankString(authBank, 'bankAccountOwnerAddress'),
        ]);
        _accountHolderNationalityController.text = _firstNonEmpty(<String>[
          savedProfile?.bankAccountOwnerNationality ?? '',
          _readBankString(authBank, 'bankAccountOwnerNationality'),
        ]);
        _swiftCodeController.text = _firstNonEmpty(<String>[
          savedProfile?.bankAccountSwiftCode ?? '',
          _readBankString(authBank, 'bankAccountSwiftCode'),
        ]);
        _bankCountryController.text = _firstNonEmpty(<String>[
          savedProfile?.bankCountry ?? '',
          _readBankString(authBank, 'bankCountry'),
          if (_bankRegionType != _bankRegionOverseas) '日本',
        ]);
        _branchAddressController.text = _firstNonEmpty(<String>[
          savedProfile?.branchBankAddress ?? '',
          _readBankString(authBank, 'branchBankAddress'),
        ]);
        _selectedExperiences
          ..clear()
          ..addAll(savedProfile?.investmentExperienceCodes ?? const <String>[]);
        _electronicConsent = savedProfile?.electronicDeliveryConsent ?? false;
        _antiSocialConsent = savedProfile?.antiSocialForcesConsent ?? false;
        _privacyConsent = savedProfile?.privacyPolicyConsent ?? false;
        _completedAt = savedProfile?.completedAt;
        final savedStep = savedProfile?.lastEditingStep ?? 0;
        final resolvedStep =
            MemberProfileEditStep.values[savedStep.clamp(
              0,
              MemberProfileEditStep.values.length - 1,
            )];
        _currentStep =
            widget.initialStep ??
            (_isSingleSectionMode
                ? MemberProfileEditStep.basicInfo
                : resolvedStep.resumeStep);
        if (!_isSingleSectionMode &&
            _currentStep.index > MemberProfileEditStep.ekyc.index &&
            !_isEkycStepReady) {
          _currentStep = MemberProfileEditStep.ekyc;
        }
        if (!_isSingleSectionMode &&
            _currentStep == MemberProfileEditStep.consent &&
            !_skipBankAccount &&
            !_isBankAccountStepReady) {
          _currentStep = MemberProfileEditStep.bankAccount;
        }
        _prefillBankHolder();
        _showGuide =
            widget.showIntro &&
            !_isSingleSectionMode &&
            _currentStep.isFirst &&
            !shouldImportDraft;
        _isLoading = false;
      });
      if (widget.startWithCamera &&
          _currentStep == MemberProfileEditStep.ekyc) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
          _openDocumentCamera();
        });
      }
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _pickBirthday() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _birthday ?? DateTime(now.year - 30, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked == null) {
      return;
    }
    setState(() {
      _birthday = picked;
      _birthdayController.text = _formatDate(picked);
    });
  }

  Future<void> _openDocumentCamera() async {
    if (_isUploadingPhoto ||
        _isSubmitting ||
        !_isFilled(_documentType) ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final option = _documentTypeOptions(
      context,
    ).where((item) => item.value == _documentType).firstOrNull;
    if (option == null) return;
    final completed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PersonalDocumentCameraPage(
          documentName: option.label,
          sides: documentSides(_documentType),
          photos: {
            if (_isRemoteImageUrl(_documentPhotoPath))
              DocumentSide.front: _documentPhotoPath!,
            if (_isRemoteImageUrl(_documentObliquePhotoPath))
              DocumentSide.oblique: _documentObliquePhotoPath!,
            if (_isRemoteImageUrl(_documentBackPhotoPath))
              DocumentSide.back: _documentBackPhotoPath!,
          },
          nextLabel: _isSingleSectionMode
              ? _primaryActionLabel
              : context.l10n.commonNext,
          onPick: (side, source, path) => _pickAndSaveImage(
            side: side,
            initialSource: source,
            capturePath: path,
          ),
        ),
      ),
    );
    if (!mounted || completed != true || !_isEkycStepReady) return;
    if (_isSingleSectionMode) {
      await _saveCurrentSection();
    } else {
      await _goNextStep();
    }
  }

  Future<String?> _pickAndSaveImage({
    DocumentSide? side,
    ProfileDocumentImageSource? initialSource,
    String? capturePath,
  }) async {
    if (_isUploadingPhoto || _isSubmitting) return null;
    final ProfileDocumentImageSource? source =
        initialSource ??
        await showModalBottomSheet<ProfileDocumentImageSource>(
          context: context,
          builder: (BuildContext sheetContext) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  ListTile(
                    leading: const Icon(Icons.camera_alt_outlined),
                    title: Text(context.l10n.profileDocumentTakePhoto),
                    onTap: () {
                      Navigator.of(
                        sheetContext,
                      ).pop(ProfileDocumentImageSource.camera);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.photo_library_outlined),
                    title: Text(context.l10n.profileDocumentPickFromGallery),
                    onTap: () {
                      Navigator.of(
                        sheetContext,
                      ).pop(ProfileDocumentImageSource.gallery);
                    },
                  ),
                ],
              ),
            );
          },
        );
    if (!mounted || source == null) {
      return null;
    }
    setState(() {
      _isUploadingPhoto = true;
    });
    String? temporaryCapture;
    try {
      final result = await ref
          .read(profileDocumentImagePickerProvider)
          .pick(
            source,
            // A confirmed camera file already has its lens selected. Pass it
            // through the shared compression and temporary-file cleanup path.
            frontCamera: side == null && capturePath == null,
            documentCamera: capturePath == null
                ? null
                : () async => (path: capturePath, useSystemCamera: false),
          );
      if (result.temporaryCapture) temporaryCapture = result.path;
      if (!mounted) {
        return null;
      }
      final String? path = await _resolvePickedImagePath(result, source);
      if (!mounted || path == null || path.trim().isEmpty) {
        return null;
      }
      final isSelfie = side == null;
      final uploadedUrl = await ref
          .read(uploadMemberProfilePhotoUseCaseProvider)
          .call(
            filePath: path.trim(),
            isSelfie: isSelfie,
            allowTestSelfieUploadFailure:
                isSelfie &&
                ref.read(appEnvironmentProvider).allowsTestSelfieUploadFailure,
          );
      if (!mounted) {
        return null;
      }
      if (!isSelfie && !_isRemoteImageUrl(uploadedUrl)) {
        throw StateError('Failed to upload profile photo.');
      }
      setState(() {
        if (isSelfie) {
          _selfiePhotoPath = uploadedUrl.trim();
          _facePassed = false;
        } else if (side == DocumentSide.front) {
          _documentPhotoPath = uploadedUrl.trim();
        } else if (side == DocumentSide.oblique) {
          _documentObliquePhotoPath = uploadedUrl.trim();
        } else if (side == DocumentSide.back) {
          _documentBackPhotoPath = uploadedUrl.trim();
        }
      });
      await _persistOnboardingDraft();
      if (!mounted) {
        return null;
      }
      if (isSelfie) {
        AppNotice.show(
          context,
          message: uploadedUrl == testSelfieUploadFallbackMarker
              ? context.l10n.memberProfileSelfieUploadBypassedNotice
              : context.l10n.memberProfilePhotoUploadSuccess,
        );
      }
      return uploadedUrl.trim();
    } catch (error) {
      if (!mounted) {
        return null;
      }
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(
          error,
          context.l10n.uiErrorRequestFailed,
        ),
      );
      return null;
    } finally {
      if (temporaryCapture != null) {
        await discardDocumentCapture(temporaryCapture);
      }
      if (mounted) {
        setState(() {
          _isUploadingPhoto = false;
        });
      }
    }
  }

  Future<String?> _resolvePickedImagePath(
    ProfileDocumentImagePickResult result,
    ProfileDocumentImageSource source,
  ) async {
    switch (result.status) {
      case ProfileDocumentImagePickStatus.success:
        return result.path!.trim();
      case ProfileDocumentImagePickStatus.canceled:
        return null;
      case ProfileDocumentImagePickStatus.permissionDenied:
        AppNotice.show(
          context,
          message: source == ProfileDocumentImageSource.camera
              ? context.l10n.profileDocumentCameraPermissionRequired
              : context.l10n.profileDocumentPhotoLibraryPermissionRequired,
        );
        return null;
      case ProfileDocumentImagePickStatus.permissionSettingsRequired:
        await showAppPermissionSettingsDialog(
          context,
          permission: source == ProfileDocumentImageSource.camera
              ? AppPermissionKind.camera
              : AppPermissionKind.photos,
        );
        return null;
      case ProfileDocumentImagePickStatus.sizeLimitExceeded:
        AppNotice.show(context, message: context.l10n.profileImageSizeTooLarge);
        return null;
      case ProfileDocumentImagePickStatus.failed:
        AppNotice.show(
          context,
          message: context.l10n.profileDocumentPickFailed,
        );
        return null;
    }
  }

  Future<void> _searchAddressByPostalCode() async {
    if (_isAddressSearching || _isSubmitting || _isUploadingPhoto) {
      return;
    }

    final l10n = context.l10n;
    final zip = _normalizePostalCode(_postalCodeController.text);
    if (zip.length != 7) {
      AppNotice.show(context, message: l10n.memberProfileAddressSearchZipError);
      return;
    }

    setState(() {
      _isAddressSearching = true;
    });

    final prefecture = _prefectureController.text;
    final city = _cityAddressController.text;
    bool stillCurrent() =>
        _currentStep == MemberProfileEditStep.addressInfo &&
        ModalRoute.of(context)?.isCurrent == true &&
        _normalizePostalCode(_postalCodeController.text) == zip &&
        _prefectureController.text == prefecture &&
        _cityAddressController.text == city;
    try {
      final List<MemberProfileRegion> rows = await ref
          .read(fetchMemberProfileRegionsByZipUseCaseProvider)
          .call(zip: zip);
      if (!mounted || !stillCurrent()) return;
      final parts = resolveMemberProfilePostalAddress(rows);
      if (parts.prefecture.isEmpty && parts.cityAddress.isEmpty) {
        setState(() => _isAddressSearching = false);
        final reenter = await showPostalLookupEmptyDialog(context);
        if (mounted && reenter == true && stillCurrent()) {
          _postalFocus.requestFocus();
        }
        return;
      }
      setState(() {
        if (parts.prefecture.isNotEmpty) {
          _prefectureController.text = parts.prefecture;
        }
        if (parts.cityAddress.isNotEmpty) {
          _cityAddressController.text = parts.cityAddress;
        }
      });
    } catch (error) {
      if (!mounted || !stillCurrent()) return;
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(error, l10n.uiErrorRequestFailed),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAddressSearching = false;
        });
      }
    }
  }

  Future<void> _goNextStep() async {
    if (_isSubmitting || _isUploadingPhoto) {
      return;
    }
    if (!_canProceedFromCurrentStep) {
      return;
    }
    if (!mounted) {
      return;
    }
    if (!_validateBankAccountOwnerNameIfNeeded()) {
      return;
    }

    if (_currentStep == MemberProfileEditStep.bankAccount) {
      _skipBankAccount = false;
    }
    await _advanceToNextStep();
  }

  Future<void> _retakeSelfie() async {
    if (_isSubmitting || _isUploadingPhoto) return;
    setState(() {
      _selfiePhotoPath = null;
      _facePassed = false;
    });
    await _persistOnboardingDraft();
  }

  Future<String?> _uploadSelfieAndVerify({
    ProfileDocumentImageSource? initialSource,
    String? capturePath,
  }) async {
    final receipt = await _pickAndSaveImage(
      initialSource: initialSource,
      capturePath: capturePath,
    );
    // A test-only upload bypass still requires a manual start.
    if (mounted &&
        !_isSingleSectionMode &&
        _currentStep == MemberProfileEditStep.realPersonAuth &&
        ModalRoute.of(context)?.isCurrent == true &&
        isUploadedSelfie(receipt)) {
      await _verifyFaceAndContinue();
    }
    return receipt;
  }

  Future<void> _verifyFaceAndContinue() async {
    if (_isSubmitting || _isUploadingPhoto || !_selfieUploaded) return;
    setState(() => _isSubmitting = true);
    try {
      if (!_facePassed) {
        final verified = await context.push<bool>(
          '/auth/real-person',
          extra: _isSingleSectionMode
              ? null
              : MemberProfileEditStep.realPersonAuth,
        );
        if (!mounted || verified != true) return;
        _facePassed = true;
      }
      if (_isSingleSectionMode) {
        context.pop();
      } else {
        await _advanceToNextStep();
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _goPreviousStep() async {
    if (_isSubmitting || _isUploadingPhoto) {
      return;
    }
    await _persistOnboardingDraft();
    if (!mounted) {
      return;
    }
    final MemberProfileEditStep? previous = _currentStep.previous;
    if (previous == null) {
      context.pop();
      return;
    }
    setState(() {
      _enterStep(previous);
    });
    await _persistOnboardingDraft();
  }

  Future<void> _completeFlow() async {
    if (_isSubmitting || _isUploadingPhoto) {
      return;
    }
    if (!_isFilled(_nationalityController.text) ||
        !_isFilled(_taxCountryController.text)) {
      setState(() => _currentStep = MemberProfileEditStep.basicInfo);
      return;
    }
    if (!_isEkycStepReady) {
      setState(() => _currentStep = MemberProfileEditStep.ekyc);
      return;
    }
    if (!memberIndustryCodes.contains(_industry) || !_isFilled(_occupation)) {
      setState(() => _currentStep = MemberProfileEditStep.suitability);
      await _persistOnboardingDraft();
      return;
    }
    final l10n = context.l10n;
    setState(() {
      _isSubmitting = true;
    });

    try {
      final profileToSubmit = _buildDraft(
        completedAtOverride: null,
        editingStep: _currentStep.index,
      );
      await ref.read(submitMemberProfileUseCaseProvider).call(profileToSubmit);
      _completedAt = DateTime.now().toUtc();
      await _persistOfficialProfile(markCompleted: true);
      await _refreshVerificationStateAfterProfileSubmit();
      await ref.read(memberProfileRepositoryProvider).clearOnboardingDraft();
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(error, l10n.uiErrorRequestFailed),
      );
      return;
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }

    if (!mounted) {
      return;
    }
    setState(() => _applicationReceived = true);
  }

  Future<void> _saveCurrentSection() async {
    if (_isSubmitting || _isUploadingPhoto) {
      return;
    }
    if (!_canProceedFromCurrentStep) {
      return;
    }
    if (!mounted) {
      return;
    }
    if (!_validateBankAccountOwnerNameIfNeeded()) {
      return;
    }

    final l10n = context.l10n;
    setState(() {
      _isSubmitting = true;
    });

    try {
      final draft = _buildDraft(
        completedAtOverride: _completedAt,
        editingStep: _currentStep.index,
      );
      final shouldSubmitRemotely =
          _isSingleSectionMode ||
          _completedAt != null ||
          draft.isEditFlowComplete;
      final shouldMarkCompleted =
          draft.isEditFlowComplete && _completedAt == null;
      if (shouldSubmitRemotely) {
        await ref.read(submitMemberProfileUseCaseProvider).call(draft);
        await ref.read(syncMemberProfileFromRemoteUseCaseProvider).call();
        await _refreshVerificationStateAfterProfileSubmit();
        _invalidateOfficialProfileProviders();
      } else {
        await _persistOfficialProfile(markCompleted: shouldMarkCompleted);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(error, l10n.uiErrorRequestFailed),
      );
      return;
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }

    if (!mounted) {
      return;
    }
    AppNotice.show(context, message: l10n.profileSavedSnackbar);
    context.pop();
  }

  bool get _showAgeWarning {
    final DateTime? birthday = _birthday;
    if (birthday == null) {
      return false;
    }
    final DateTime now = DateTime.now();
    int age = now.year - birthday.year;
    if (DateTime(now.year, birthday.month, birthday.day).isAfter(now)) {
      age -= 1;
    }
    return age < 18;
  }

  bool get _canProceedFromCurrentStep {
    switch (_currentStep) {
      case MemberProfileEditStep.basicInfo:
        return _isBasicInfoStepReady;
      case MemberProfileEditStep.addressInfo:
        return _isAddressInfoStepReady;
      case MemberProfileEditStep.suitability:
        return _isSuitabilityStepReady;
      case MemberProfileEditStep.ekyc:
        return _isEkycStepReady;
      case MemberProfileEditStep.realPersonAuth:
        return _facePassed && _selfieUploaded;
      case MemberProfileEditStep.bankAccount:
        return _isBankAccountStepReady;
      case MemberProfileEditStep.consent:
        return _isConsentStepReady;
    }
  }

  void _enterStep(MemberProfileEditStep step) {
    _currentStep = step;
    _prefillBankHolder();
  }

  void _prefillBankHolder() {
    if (_currentStep != MemberProfileEditStep.bankAccount ||
        _bankRegionType != _bankRegionDomestic) {
      return;
    }
    final holder = _domesticHolder.text;
    if (holder.trim().isNotEmpty && holder != _prefilledHolder) {
      return;
    }
    final kana = _joinNonEmpty([
      _familyNameKanaController.text,
      _givenNameKanaController.text,
    ]);
    if (holder != kana) {
      _domesticHolder.text = kana;
      _prefilledHolder = kana;
    }
  }

  bool _validateBankAccountOwnerNameIfNeeded() {
    if (_currentStep != MemberProfileEditStep.bankAccount) {
      return true;
    }
    final profileDraft = _buildDraft(
      completedAtOverride: _completedAt,
      editingStep: _currentStep.index,
    );
    final isMatched = isBankAccountOwnerNameMatchedToVerifiedName(
      accountHolderName: _accountHolderController.text,
      profile: profileDraft,
      authUser: null,
    );
    if (isMatched) {
      return true;
    }
    AppNotice.show(
      context,
      message: context.l10n.walletBankSettingsAccountHolderMismatchError,
    );
    return false;
  }

  bool get _isBasicInfoStepReady =>
      _isFilled(_familyNameController.text) &&
      _isFilled(_givenNameController.text) &&
      _sex != null &&
      _isFilled(_nationalityController.text) &&
      _isFilled(_taxCountryController.text) &&
      _isFilled(_birthdayController.text);

  bool get _isAddressInfoStepReady =>
      _isFilled(_postalCodeController.text) &&
      _isFilled(_prefectureController.text) &&
      _isFilled(_cityAddressController.text);

  bool get _isSuitabilityStepReady =>
      memberIndustryCodes.contains(_industry) &&
      _isFilled(_occupation) &&
      _isFilled(_annualIncome) &&
      _isFilled(_financialAssets) &&
      _selectedExperiences.isNotEmpty &&
      _isFilled(_investmentPurpose) &&
      _isFilled(_fundSource) &&
      _isFilled(_riskTolerance);

  bool get _isEkycStepReady =>
      _isFilled(_documentType) &&
      _isRemoteImageUrl(_documentPhotoPath) &&
      _isRemoteImageUrl(_documentObliquePhotoPath) &&
      (!_documentTypeRequiresBack(_documentType) ||
          _isRemoteImageUrl(_documentBackPhotoPath));

  bool get _isBankAccountStepReady =>
      _isFilled(_bankNameController.text) &&
      _isFilled(_branchNameController.text) &&
      _isFilled(_branchNumberController.text) &&
      _isFilled(_accountNumberController.text) &&
      _isFilled(_accountHolderController.text) &&
      (_bankRegionType == _bankRegionOverseas
          ? _isFilled(_accountHolderAddressController.text) &&
                _isFilled(_accountHolderNationalityController.text) &&
                _isFilled(_swiftCodeController.text) &&
                _isFilled(_bankCountryController.text) &&
                _isFilled(_branchAddressController.text)
          : _isFilled(_accountType));

  bool get _isConsentStepReady =>
      _electronicConsent && _antiSocialConsent && _privacyConsent;

  Future<void> _advanceToNextStep() async {
    final l10n = context.l10n;
    setState(() {
      _isSubmitting = true;
    });

    try {
      final MemberProfileEditStep? next = _currentStep.next;
      if (next == null) {
        return;
      }
      setState(() {
        _enterStep(next);
      });
      await _persistOnboardingDraft();
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(error, l10n.uiErrorRequestFailed),
      );
      return;
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _invalidateOfficialProfileProviders() {
    ref.invalidate(currentAuthUserProvider);
    ref.invalidate(memberProfileDetailsProvider);
    ref.invalidate(isMemberProfileCompletedProvider);
  }

  Future<void> _refreshVerificationStateAfterProfileSubmit() async {
    await ref.read(syncMemberProfileFromRemoteUseCaseProvider).call();

    ref.invalidate(currentAuthUserProvider);
    ref.invalidate(settingsRemoteVerificationStatusProvider);
    ref.invalidate(settingsEmailVerifiedProvider);
    ref.invalidate(settingsVerifiedEmailProvider);
    ref.invalidate(settingsEmailVerificationUpdatedAtProvider);
    ref.invalidate(settingsPhoneVerifiedProvider);
    ref.invalidate(settingsVerifiedPhoneNumberProvider);
    ref.invalidate(settingsPhoneVerificationUpdatedAtProvider);

    try {
      await ref.refresh(currentAuthUserProvider.future).catchError((Object _) {
        return null;
      });
      await ref
          .refresh(settingsRemoteVerificationStatusProvider.future)
          .catchError((Object _) {
            return null;
          });
    } catch (_) {
      // Best effort refresh only.
    }
  }

  Future<void> _persistOfficialProfile({bool markCompleted = false}) async {
    final MemberProfileDetails profile = _buildDraft(
      completedAtOverride: markCompleted
          ? DateTime.now().toUtc()
          : _completedAt,
      editingStep: _currentStep.index,
    );
    await ref.read(saveMemberProfileDetailsUseCaseProvider).call(profile);
    _invalidateOfficialProfileProviders();
    _completedAt = profile.completedAt;
  }

  Future<void> _persistOnboardingDraft({
    bool markCompleted = false,
    bool requireSave = false,
  }) async {
    if (_isSingleSectionMode) {
      return;
    }
    final MemberProfileDetails profile = _buildDraft(
      completedAtOverride: markCompleted
          ? DateTime.now().toUtc()
          : _completedAt,
      editingStep: _currentStep.index,
    );
    try {
      await ref
          .read(memberProfileRepositoryProvider)
          .saveOnboardingDraft(
            _buildingController.text.trim().isEmpty
                ? profile
                : profile.copyWith(
                    cityAddress: personalAddressDraft(
                      _cityAddressController.text,
                      _buildingController.text,
                    ),
                  ),
          );
    } catch (_) {
      if (requireSave) rethrow;
    }
    _completedAt = profile.completedAt;
  }

  Future<void> _confirmExit() async {
    final l = context.l10n;
    final exit = await AppDialogs.showAdaptiveAlert<bool>(
      context: context,
      title: l.corpExitTitle,
      message: l.corpDraftExitSave,
      actions: [
        AppDialogAction(
          label: l.corpExitStay,
          value: false,
          isDefaultAction: true,
        ),
        AppDialogAction(label: l.commonClose, value: true),
      ],
    );
    if (mounted && exit == true) {
      await _saveOnboardingDraftTemporarily(exitAfterSave: true);
    }
  }

  Future<void> _saveOnboardingDraftTemporarily({
    bool exitAfterSave = false,
  }) async {
    if (_isSingleSectionMode ||
        _isLoading ||
        _isSubmitting ||
        _isUploadingPhoto) {
      return;
    }
    final l10n = context.l10n;
    setState(() {
      _isSubmitting = true;
    });
    try {
      await _persistOnboardingDraft(requireSave: true);
      if (!mounted) return;
      if (exitAfterSave) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/home');
        }
        return;
      }
      AppNotice.show(
        context,
        message: context.l10n.memberProfileAutoSavedToast,
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      AppNotice.show(
        context,
        message: _resolveSubmitErrorMessage(error, l10n.uiErrorRequestFailed),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  MemberProfileDetails _buildDraft({
    DateTime? completedAtOverride,
    required int editingStep,
  }) {
    final String familyName = _familyNameController.text.trim();
    final String givenName = _givenNameController.text.trim();
    final String familyNameKana = _familyNameKanaController.text.trim();
    final String givenNameKana = _givenNameKanaController.text.trim();
    final String normalizedNameKanji = _joinNonEmpty(<String?>[
      familyName,
      givenName,
    ]);
    final String normalizedKatakana = _joinNonEmpty(<String?>[
      familyNameKana,
      givenNameKana,
    ]);
    final String cityAddress = _joinNonEmpty([
      _cityAddressController.text,
      _buildingController.text,
    ]);
    final String prefecture = _prefectureController.text.trim();
    final String composedAddress = _composeAddress(
      prefecture: prefecture,
      cityAddress: cityAddress,
    );
    return MemberProfileDetails(
      familyName: familyName,
      givenName: givenName,
      familyNameKana: familyNameKana,
      givenNameKana: givenNameKana,
      familyNameEn: _familyNameRomanController.text.trim(),
      givenNameEn: _givenNameRomanController.text.trim(),
      nameKanji: normalizedNameKanji,
      katakana: normalizedKatakana,
      address: composedAddress,
      birthday: _emptyToNull(_birthdayController.text),
      sex: _sex,
      nationality: _nationalityController.text.trim(),
      faceVerified: _facePassed,
      skipBankAccount:
          _skipBankAccount &&
          !(_isSingleSectionMode &&
              _currentStep == MemberProfileEditStep.bankAccount),
      taxcountry: _taxCountryController.text.trim(),
      zipCode: _postalCodeController.text.trim(),
      prefectureCode: prefecture,
      cityAddress: cityAddress,
      phoneIntlCode: _phoneIntlCode,
      phone: _phone,
      email: _email,
      employer: _employerController.text.trim(),
      industry: _industry ?? '',
      occupationCode: _occupation ?? '',
      annualIncomeCode: _annualIncome ?? '',
      financialAssetsCode: _financialAssets ?? '',
      investmentExperienceCodes: _selectedExperiences.toList()..sort(),
      investmentPurposeCode: _investmentPurpose ?? '',
      fundSourceCode: _fundSource ?? '',
      riskToleranceCode: _riskTolerance ?? '',
      ekycDocumentType: _documentType ?? '',
      idDocumentPhotoPath: _emptyToNull(_documentPhotoPath),
      idDocumentObliquePhotoPath: _emptyToNull(_documentObliquePhotoPath),
      idDocumentBackPhotoPath: _documentTypeRequiresBack(_documentType)
          ? _emptyToNull(_documentBackPhotoPath)
          : null,
      selfiePhotoPath: _emptyToNull(_selfiePhotoPath),
      bankName: _bankNameController.text.trim(),
      branchBankName: _branchNameController.text.trim(),
      branchBankNumber: _branchNumberController.text.trim(),
      bankNumber: _accountNumberController.text.trim(),
      bankAccountType: _bankRegionType == _bankRegionOverseas
          ? ''
          : (_accountType ?? ''),
      bankAccountOwnerName: _accountHolderController.text.trim(),
      bankRegionType: _bankRegionType ?? _bankRegionDomestic,
      bankAccountOwnerAddress: _accountHolderAddressController.text.trim(),
      bankAccountOwnerNationality: _accountHolderNationalityController.text
          .trim(),
      bankAccountSwiftCode: _swiftCodeController.text.trim(),
      bankCountry: _bankCountryController.text.trim(),
      branchBankAddress: _branchAddressController.text.trim(),
      electronicDeliveryConsent: _electronicConsent,
      antiSocialForcesConsent: _antiSocialConsent,
      privacyPolicyConsent: _privacyConsent,
      lastEditingStep: editingStep,
      completedAt: completedAtOverride,
      lastUpdatedAt: DateTime.now().toUtc(),
    );
  }

  bool get _showFundSourceWarning {
    return _fundSource == 'warn' || _fundSource == 'ng';
  }

  String get _stepTitle =>
      memberProfileEditStepTitle(context.l10n, _currentStep, plain: true);

  String get _stepDescription =>
      memberProfileEditStepDescription(context.l10n, _currentStep);

  String get _primaryActionLabel => context.l10n.profileSaveButton;

  String get _fundSourceWarningBody {
    final l10n = context.l10n;
    return _fundSource == 'ng'
        ? l10n.memberProfileFundSourceWarningHighRisk
        : l10n.memberProfileFundSourceWarningStandard;
  }

  List<DropdownMenuItem<int>> _sexItems(BuildContext context) {
    final l10n = context.l10n;
    return <DropdownMenuItem<int>>[
      DropdownMenuItem<int>(value: 1, child: Text(l10n.memberProfileSexMale)),
      DropdownMenuItem<int>(value: 0, child: Text(l10n.memberProfileSexFemale)),
      DropdownMenuItem<int>(value: 2, child: Text(l10n.memberProfileSexOther)),
    ];
  }

  List<MemberProfileOptionItem> _experienceOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: 'stocks',
        label: l10n.memberProfileExperienceStocks,
      ),
      MemberProfileOptionItem(
        value: 'mutual_funds',
        label: l10n.memberProfileExperienceMutualFunds,
      ),
      MemberProfileOptionItem(
        value: 'real_estate',
        label: l10n.memberProfileExperienceRealEstate,
      ),
      MemberProfileOptionItem(
        value: 'real_estate_crowdfunding',
        label: l10n.memberProfileExperienceRealEstateCrowdfunding,
      ),
      MemberProfileOptionItem(
        value: 'bonds',
        label: l10n.memberProfileExperienceBonds,
      ),
      MemberProfileOptionItem(
        value: 'fx_crypto',
        label: l10n.memberProfileExperienceFxCrypto,
      ),
      MemberProfileOptionItem(
        value: 'none',
        label: l10n.memberProfileExperienceNone,
      ),
    ];
  }

  List<DropdownMenuItem<String>> _simpleItems(
    List<MemberProfileOptionItem> items,
  ) {
    return items
        .map(
          (MemberProfileOptionItem item) => DropdownMenuItem<String>(
            value: item.value,
            child: Text(item.label),
          ),
        )
        .toList(growable: false);
  }

  List<MemberProfileOptionItem> _occupationOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: 'employee',
        label: l10n.occupationEmployee,
      ),
      MemberProfileOptionItem(
        value: 'self_employed',
        label: l10n.occupationSelfEmployed,
      ),
      MemberProfileOptionItem(
        value: 'public_servant',
        label: l10n.occupationPublicServant,
      ),
      MemberProfileOptionItem(
        value: 'homemaker',
        label: l10n.occupationHomemaker,
      ),
      MemberProfileOptionItem(value: 'student', label: l10n.occupationStudent),
      MemberProfileOptionItem(
        value: 'pensioner',
        label: l10n.occupationPensioner,
      ),
      MemberProfileOptionItem(value: 'other', label: l10n.commonOther),
    ];
  }

  List<MemberProfileOptionItem> _annualIncomeOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(value: 'lt_3m', label: l10n.incomeUnder3m),
      MemberProfileOptionItem(value: '3_5m', label: l10n.income3to5m),
      MemberProfileOptionItem(value: '5_7m', label: l10n.income5to7m),
      MemberProfileOptionItem(value: '7_10m', label: l10n.income7to10m),
      MemberProfileOptionItem(value: 'gt_10m', label: l10n.incomeOver10m),
    ];
  }

  List<MemberProfileOptionItem> _financialAssetOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(value: 'lt_1m', label: l10n.assetsUnder1m),
      MemberProfileOptionItem(value: '1_3m', label: l10n.assets1to3m),
      MemberProfileOptionItem(value: '3_5m', label: l10n.assets3to5m),
      MemberProfileOptionItem(value: '5_10m', label: l10n.assets5to10m),
      MemberProfileOptionItem(value: '10_30m', label: l10n.assets10to30m),
      MemberProfileOptionItem(value: 'gt_30m', label: l10n.assetsOver30m),
    ];
  }

  List<MemberProfileOptionItem> _purposeOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(value: 'growth', label: l10n.purposeAssetGrowth),
      MemberProfileOptionItem(
        value: 'income',
        label: l10n.purposeDividendIncome,
      ),
      MemberProfileOptionItem(value: 'idle_cash', label: l10n.purposeIdleFunds),
      MemberProfileOptionItem(
        value: 'diversification',
        label: l10n.purposeDiversification,
      ),
    ];
  }

  List<MemberProfileOptionItem> _fundSourceOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(value: 'ok', label: l10n.fundSourceSurplus),
      MemberProfileOptionItem(value: 'warn', label: l10n.fundSourceLivingFunds),
      MemberProfileOptionItem(value: 'ng', label: l10n.fundSourceBorrowed),
    ];
  }

  List<MemberProfileOptionItem> _riskToleranceOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: 'accept_loss',
        label: l10n.riskToleranceAcceptLoss,
      ),
      MemberProfileOptionItem(
        value: 'low_risk',
        label: l10n.riskToleranceLowRisk,
      ),
      MemberProfileOptionItem(
        value: 'high_risk',
        label: l10n.riskToleranceHighRisk,
      ),
    ];
  }

  List<MemberProfileOptionItem> _documentTypeOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: 'drivers_license',
        label: l10n.documentTypeDriversLicense,
      ),
      MemberProfileOptionItem(
        value: 'my_number',
        label: l10n.documentTypeMyNumber,
      ),
      MemberProfileOptionItem(
        value: 'residence_card',
        label: l10n.documentTypeResidenceCard,
      ),
      MemberProfileOptionItem(
        value: 'passport',
        label: l10n.documentTypePassport,
      ),
      MemberProfileOptionItem(value: 'other', label: l10n.documentTypeOther),
    ];
  }

  bool _documentTypeRequiresBack(String? documentType) {
    return documentSides(documentType).contains(DocumentSide.back);
  }

  List<MemberProfileOptionItem> _accountTypeOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: 'ordinary',
        label: l10n.accountTypeOrdinary,
      ),
      MemberProfileOptionItem(
        value: 'checking',
        label: l10n.accountTypeChecking,
      ),
    ];
  }

  List<MemberProfileOptionItem> _bankRegionOptions(BuildContext context) {
    final l10n = context.l10n;
    return <MemberProfileOptionItem>[
      MemberProfileOptionItem(
        value: _bankRegionDomestic,
        label: l10n.walletBankSettingsAddDomesticOption,
      ),
      MemberProfileOptionItem(
        value: _bankRegionOverseas,
        label: l10n.walletBankSettingsAddOverseasOption,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    if (_applicationReceived) return const PersonalApplicationReceivedPage();
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.appColors;
    return PopScope<void>(
      canPop: _isSingleSectionMode || _currentStep.isFirst,
      onPopInvokedWithResult: (bool didPop, void _) {
        if (!didPop &&
            !_isSingleSectionMode &&
            !_currentStep.isFirst &&
            !_isSubmitting &&
            !_isUploadingPhoto) {
          _goPreviousStep();
        }
      },
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppNavigationBar(
          title: _showGuide
              ? l10n.personalGuideNav
              : _isSingleSectionMode
              ? l10n.menuItemEditProfile
              : _currentStep == MemberProfileEditStep.consent
              ? l10n.personalReviewTitle
              : l10n.memberProfileFlowTitle,
          backgroundColor: colors.surface,
          foregroundColor: colors.textPrimary,
          trailing: _isSingleSectionMode
              ? null
              : IconButton(
                  tooltip: l10n.commonClose,
                  icon: const Icon(Icons.close),
                  onPressed: _isLoading || _isSubmitting || _isUploadingPhoto
                      ? null
                      : _showGuide
                      ? () => context.pop()
                      : _confirmExit,
                ),
          leading: SizedBox.square(
            dimension: 32,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: (_isSubmitting || _isUploadingPhoto)
                    ? null
                    : _isSingleSectionMode || _showGuide
                    ? () => context.pop()
                    : _goPreviousStep,
                child: Icon(
                  Icons.arrow_back_rounded,
                  size: 20,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
        body: _showGuide
            ? PersonalVerificationGuide(
                onNext: () => setState(() => _showGuide = false),
              )
            : Column(
                children: <Widget>[
                  Expanded(
                    child: _isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : AnimatedSwitcher(
                            duration: const Duration(milliseconds: 220),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            layoutBuilder:
                                (
                                  Widget? currentChild,
                                  List<Widget> previousChildren,
                                ) => Stack(
                                  alignment: Alignment.topCenter,
                                  children: <Widget>[
                                    ...previousChildren,
                                    if (currentChild != null) currentChild,
                                  ],
                                ),
                            child: KeyedSubtree(
                              key: ValueKey<MemberProfileEditStep>(
                                _currentStep,
                              ),
                              child: _buildStep(context),
                            ),
                          ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildStep(BuildContext context) {
    final l10n = context.l10n;
    final String? secondaryButtonLabel = _isSingleSectionMode
        ? null
        : l10n.memberProfileTemporarySaveAction;
    final VoidCallback? onSecondaryPressed = _isSingleSectionMode
        ? null
        : _saveOnboardingDraftTemporarily;

    switch (_currentStep) {
      case MemberProfileEditStep.basicInfo:
        final bool isActionEnabled = _canProceedFromCurrentStep;
        return MemberProfileBasicInfoStepPage(
          familyNameController: _familyNameController,
          givenNameController: _givenNameController,
          familyNameKanaController: _familyNameKanaController,
          givenNameKanaController: _givenNameKanaController,
          familyNameRomanController: _familyNameRomanController,
          givenNameRomanController: _givenNameRomanController,
          birthdayController: _birthdayController,
          sexValue: _sex,
          sexItems: _sexItems(context),
          nationalityController: _nationalityController,
          taxCountryController: _taxCountryController,
          showAgeWarning: _showAgeWarning,
          primaryButtonEnabled: isActionEnabled,
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          descriptionOverride: _isSingleSectionMode ? _stepDescription : null,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _isSingleSectionMode
              ? _primaryActionLabel
              : null,
          onBirthdayTap: _pickBirthday,
          onSexChanged: (int? value) {
            _applyUserChange(() {
              _sex = _normalizeSex(value);
            });
          },
          onNext: _isSingleSectionMode ? _saveCurrentSection : _goNextStep,
          onSkip: _isSingleSectionMode
              ? null
              : isActionEnabled
              ? _goNextStep
              : null,
        );
      case MemberProfileEditStep.addressInfo:
        final bool isActionEnabled = _canProceedFromCurrentStep;
        return MemberProfileAddressInfoStepPage(
          postalCodeController: _postalCodeController,
          prefectureController: _prefectureController,
          cityAddressController: _cityAddressController,
          buildingController: _buildingController,
          primaryButtonEnabled: isActionEnabled,
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          descriptionOverride: _isSingleSectionMode ? _stepDescription : null,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _isSingleSectionMode
              ? _primaryActionLabel
              : null,
          isAddressSearching: _isAddressSearching,
          postalFocus: _postalFocus,
          onAddressSearch: _searchAddressByPostalCode,
          onNext: _isSingleSectionMode ? _saveCurrentSection : _goNextStep,
          onSkip: _isSingleSectionMode
              ? null
              : isActionEnabled
              ? _goNextStep
              : null,
        );
      case MemberProfileEditStep.suitability:
        return MemberProfileSuitabilityStepPage(
          employerController: _employerController,
          industry: _industry,
          onIndustryChanged: (value) =>
              _applyUserChange(() => _industry = value),
          occupation: _occupation,
          annualIncome: _annualIncome,
          financialAssets: _financialAssets,
          investmentPurpose: _investmentPurpose,
          fundSource: _fundSource,
          riskTolerance: _riskTolerance,
          occupationItems: _simpleItems(_occupationOptions(context)),
          annualIncomeItems: _simpleItems(_annualIncomeOptions(context)),
          financialAssetItems: _simpleItems(_financialAssetOptions(context)),
          investmentPurposeItems: _simpleItems(_purposeOptions(context)),
          fundSourceItems: _simpleItems(_fundSourceOptions(context)),
          riskToleranceItems: _simpleItems(_riskToleranceOptions(context)),
          investmentExperienceOptions: _experienceOptions(context),
          selectedExperiences: _selectedExperiences,
          showFundSourceWarning: _showFundSourceWarning,
          fundSourceWarningBody: _fundSourceWarningBody,
          primaryButtonEnabled: _canProceedFromCurrentStep,
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          descriptionOverride: _isSingleSectionMode ? _stepDescription : null,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _isSingleSectionMode
              ? _primaryActionLabel
              : null,
          onOccupationChanged: (String? value) {
            _applyUserChange(() {
              _occupation = value;
            });
          },
          onAnnualIncomeChanged: (String? value) {
            _applyUserChange(() {
              _annualIncome = value;
            });
          },
          onFinancialAssetsChanged: (String? value) {
            _applyUserChange(() {
              _financialAssets = value;
            });
          },
          onInvestmentPurposeChanged: (String? value) {
            _applyUserChange(() {
              _investmentPurpose = value;
            });
          },
          onFundSourceChanged: (String? value) {
            _applyUserChange(() {
              _fundSource = value;
            });
          },
          onRiskToleranceChanged: (String? value) {
            _applyUserChange(() {
              _riskTolerance = value;
            });
          },
          onToggleExperience: (String value) {
            _applyUserChange(() {
              if (_selectedExperiences.contains(value)) {
                _selectedExperiences.remove(value);
              } else {
                _selectedExperiences.add(value);
              }
            });
          },
          onNext: _isSingleSectionMode ? _saveCurrentSection : _goNextStep,
        );
      case MemberProfileEditStep.ekyc:
        final busy = _isSubmitting || _isUploadingPhoto;
        return MemberProfileEkycStepPage(
          documentType: _documentType,
          documentTypeItems: _simpleItems(_documentTypeOptions(context)),
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          onDocumentTypeChanged: busy
              ? null
              : (value) {
                  if (value == null || value == _documentType) return;
                  _applyUserChange(() {
                    _documentType = value;
                    _documentPhotoPath = null;
                    _documentObliquePhotoPath = null;
                    _documentBackPhotoPath = null;
                  });
                },
          onStart: busy || !_isFilled(_documentType)
              ? null
              : _openDocumentCamera,
        );
      case MemberProfileEditStep.realPersonAuth:
        final busy = _isSubmitting || _isUploadingPhoto;
        return MemberProfileRealPersonAuthStepPage(
          showProgress: !_isSingleSectionMode,
          verified: _facePassed,
          onRetake: _retakeSelfie,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _facePassed
              ? l10n.commonNext
              : l10n.personalFaceStart,
          isProcessing: busy,
          selfieUploaded: _selfieUploaded,
          selfiePreviewUrl: _isRemoteImageUrl(_selfiePhotoPath)
              ? _selfiePhotoPath
              : null,
          previewActionLabel: l10n.memberProfilePhotoPreviewAction,
          primaryButtonEnabled: _selfieUploaded && !busy,
          onUploadSelfie: busy ? null : () => _uploadSelfieAndVerify(),
          onGallery: () => _uploadSelfieAndVerify(
            initialSource: ProfileDocumentImageSource.gallery,
          ),
          onCapture: (path) => _uploadSelfieAndVerify(
            initialSource: ProfileDocumentImageSource.camera,
            capturePath: path,
          ),
          onStartVerification: _verifyFaceAndContinue,
        );
      case MemberProfileEditStep.consent:
        final localeTag = Localizations.localeOf(context).toLanguageTag();
        final operatingCompanyContent = ref
            .watch(settingsOperatingCompanyContentProvider(localeTag))
            .asData
            ?.value;
        return MemberProfileConsentStepPage(
          review: _isSingleSectionMode
              ? null
              : PersonalReviewCards(
                  sections: personalApplicationReview(
                    l10n,
                    _buildDraft(editingStep: _currentStep.index),
                    verifiedPhone: ref
                        .watch(settingsRemoteVerificationStatusProvider)
                        .asData
                        ?.value
                        ?.phone,
                    occupations: _occupationOptions(context),
                    experiences: _experienceOptions(context),
                    risks: _riskToleranceOptions(context),
                    documents: _documentTypeOptions(context),
                    accounts: _accountTypeOptions(context),
                  ),
                  onEdit: _isSubmitting
                      ? null
                      : (step) {
                          setState(() => _enterStep(step));
                          _persistOnboardingDraft();
                        },
                ),
          electronicConsent: _electronicConsent,
          antiSocialConsent: _antiSocialConsent,
          privacyConsent: _privacyConsent,
          electronicDeliveryUrl:
              operatingCompanyContent?.electronicInformationUrl,
          antiSocialRuleUrl: operatingCompanyContent?.antiSocialRuleUrl,
          personalInformationUrl:
              operatingCompanyContent?.personalInformationUrl,
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          descriptionOverride: _isSingleSectionMode ? _stepDescription : null,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _isSingleSectionMode
              ? _primaryActionLabel
              : null,
          onElectronicConsentChanged: (bool value) {
            _applyUserChange(() {
              _electronicConsent = value;
            });
          },
          onAntiSocialConsentChanged: (bool value) {
            _applyUserChange(() {
              _antiSocialConsent = value;
            });
          },
          onPrivacyConsentChanged: (bool value) {
            _applyUserChange(() {
              _privacyConsent = value;
            });
          },
          onComplete: _isSubmitting
              ? null
              : _isSingleSectionMode
              ? _saveCurrentSection
              : _completeFlow,
        );
      case MemberProfileEditStep.bankAccount:
        final bankRegionItems = _simpleItems(_bankRegionOptions(context));
        final bankRegionValues = bankRegionItems
            .map((DropdownMenuItem<String> item) => item.value)
            .whereType<String>()
            .toSet();
        final safeBankRegionType = bankRegionValues.contains(_bankRegionType)
            ? _bankRegionType
            : _bankRegionDomestic;
        final accountTypeItems = _simpleItems(_accountTypeOptions(context));
        final accountTypeValues = accountTypeItems
            .map((DropdownMenuItem<String> item) => item.value)
            .whereType<String>()
            .toSet();
        final safeAccountType = accountTypeValues.contains(_accountType)
            ? _accountType
            : null;
        return MemberProfileBankAccountStepPage(
          bankRegionLabel: l10n.memberProfileBankRegionLabel,
          bankRegionType: safeBankRegionType,
          bankRegionItems: bankRegionItems,
          bankNameController: _bankNameController,
          branchNameController: _branchNameController,
          branchNumberController: _branchNumberController,
          accountType: safeAccountType,
          accountTypeItems: accountTypeItems,
          accountNumberController: _accountNumberController,
          accountHolderController: _accountHolderController,
          accountHolderAddressController: _accountHolderAddressController,
          accountHolderNationalityController:
              _accountHolderNationalityController,
          swiftCodeController: _swiftCodeController,
          bankCountryController: _bankCountryController,
          branchAddressController: _branchAddressController,
          primaryButtonEnabled: _canProceedFromCurrentStep,
          titleOverride: _isSingleSectionMode ? _stepTitle : null,
          descriptionOverride: _isSingleSectionMode ? _stepDescription : null,
          secondaryButtonLabelOverride: secondaryButtonLabel,
          onSecondaryPressed: onSecondaryPressed,
          primaryButtonLabelOverride: _isSingleSectionMode
              ? _primaryActionLabel
              : null,
          onBankRegionChanged: (String? value) {
            _applyUserChange(() {
              final region =
                  _normalizeBankRegionType(value) ?? _bankRegionDomestic;
              if (region != _bankRegionType) {
                _bankNameController.clear();
                _branchNameController.clear();
                _branchNumberController.clear();
              }
              _bankRegionType = region;
              if (_bankRegionType != _bankRegionOverseas) {
                _bankCountryController.text = '日本';
                _prefillBankHolder();
              }
            });
          },
          onAccountTypeChanged: (String? value) {
            _applyUserChange(() {
              _accountType = _normalizeAccountType(value);
            });
          },
          onNext: _isSingleSectionMode ? _saveCurrentSection : _goNextStep,
        );
    }
  }
}

String _resolveSubmitErrorMessage(Object error, String fallbackMessage) {
  const internalFallbackMessages = <String>{
    'Please upload an ID document photo.',
    'Failed to upload profile photo.',
    'Failed to save member profile.',
  };
  if (error is StateError) {
    final dynamic raw = error.message;
    final String text = raw?.toString().trim() ?? '';
    if (text.isNotEmpty && !internalFallbackMessages.contains(text)) {
      return text;
    }
  }
  return fallbackMessage;
}

bool _isFilled(String? value) => (value?.trim().isNotEmpty ?? false);

bool _isRemoteImageUrl(String? value) {
  final normalized = value?.trim() ?? '';
  if (normalized.isEmpty) {
    return false;
  }
  return normalized.startsWith('http://') || normalized.startsWith('https://');
}

int? _normalizeSex(int? value) {
  return value == 0 || value == 1 || value == 2 ? value : null;
}

String _joinNonEmpty(List<String?> values) {
  return values
      .map((String? value) => value?.trim() ?? '')
      .where((String value) => value.isNotEmpty)
      .join(' ');
}

String _firstNonEmpty(List<String> values) {
  for (final String value in values) {
    if (value.trim().isNotEmpty) {
      return value.trim();
    }
  }
  return '';
}

String? _emptyToNull(String? value) {
  final String normalized = value?.trim() ?? '';
  return normalized.isEmpty ? null : normalized;
}

DateTime? _tryParseBirthday(String? raw) {
  final String value = raw?.trim() ?? '';
  if (value.isEmpty) {
    return null;
  }
  return DateTime.tryParse(value);
}

String _formatDate(DateTime value) {
  final String month = value.month.toString().padLeft(2, '0');
  final String day = value.day.toString().padLeft(2, '0');
  return '${value.year}-$month-$day';
}

String? _resolvePrefecture(String address) {
  final normalized = address.trim();
  if (normalized.isEmpty) {
    return null;
  }
  final match = RegExp(r'^(東京都|北海道|(?:京都|大阪)府|.+?県)').firstMatch(normalized);
  return match?.group(0);
}

String _prefectureInputValue(AppLocalizations l10n, String raw) {
  return switch (raw.trim()) {
    'tokyo' => l10n.prefectureTokyo,
    'osaka' => l10n.prefectureOsaka,
    'kanagawa' => l10n.prefectureKanagawa,
    'aichi' => l10n.prefectureAichi,
    'fukuoka' => l10n.prefectureFukuoka,
    _ => raw.trim(),
  };
}

(String, String) _splitAddressFields(String rawAddress) {
  final normalized = rawAddress.trim();
  if (normalized.isEmpty) {
    return ('', '');
  }

  final parts = normalized
      .split(RegExp(r'\s+'))
      .where((String part) => part.trim().isNotEmpty)
      .toList(growable: false);
  if (parts.length >= 2) {
    return (parts.first.trim(), parts.skip(1).join(' ').trim());
  }

  final prefecture = _resolvePrefecture(normalized)?.trim() ?? '';
  if (prefecture.isEmpty) {
    return ('', normalized);
  }

  final cityAddress = normalized.substring(prefecture.length).trim();
  return (prefecture, cityAddress);
}

String _readBankString(Map<String, dynamic>? bank, String key) {
  if (bank == null) {
    return '';
  }
  final Object? value = bank[key];
  if (value == null) {
    return '';
  }
  final String text = value.toString().trim();
  return text;
}

const String _bankRegionDomestic = 'domestic';
const String _bankRegionOverseas = 'overseas';

String _bankRegionTypeFromBank(Map<String, dynamic>? bank) {
  final int? bankType = _readBankInt(bank, 'bankType');
  if (bankType == null) {
    return _bankRegionDomestic;
  }
  return bankType == 0 ? _bankRegionDomestic : _bankRegionOverseas;
}

int? _readBankInt(Map<String, dynamic>? bank, String key) {
  if (bank == null) {
    return null;
  }
  final Object? value = bank[key];
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value == null) {
    return null;
  }
  return int.tryParse(value.toString());
}

String? _normalizeBankRegionType(String? raw) {
  final String normalized = raw?.trim().toLowerCase() ?? '';
  if (normalized.isEmpty) {
    return null;
  }
  if (normalized == '0' || normalized == _bankRegionDomestic) {
    return _bankRegionDomestic;
  }
  if (normalized == '1' || normalized == _bankRegionOverseas) {
    return _bankRegionOverseas;
  }
  return null;
}

String? _normalizeAccountType(String? raw) {
  final String normalized = raw?.trim().toLowerCase() ?? '';
  if (normalized.isEmpty) {
    return null;
  }
  switch (normalized) {
    case '1':
    case 'ordinary':
    case '普通':
    case '普通預金':
      return 'ordinary';
    case '2':
    case 'checking':
    case 'current':
    case '当座':
    case '当座預金':
      return 'checking';
    default:
      return normalized;
  }
}

(String, String) _splitJapaneseName(String fullName) {
  final List<String> parts = fullName
      .split(RegExp(r'\s+'))
      .where((String part) => part.trim().isNotEmpty)
      .toList(growable: false);
  if (parts.isEmpty) {
    return ('', '');
  }
  if (parts.length == 1) {
    return (parts.first, '');
  }
  return (parts.first, parts.skip(1).join(' '));
}

String _composeAddress({
  required String prefecture,
  required String cityAddress,
}) {
  return _joinNonEmpty(<String?>[prefecture, cityAddress]);
}

String _normalizePostalCode(String value) {
  return value.replaceAll(RegExp(r'[^0-9]'), '');
}
