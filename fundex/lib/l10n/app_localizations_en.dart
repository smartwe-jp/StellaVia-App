// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginSubtitle =>
      'Access your member portfolio and hotel booking privileges.';

  @override
  String get loginAccountLabel => 'Phone number or email';

  @override
  String get loginModeTitle => 'Choose login method';

  @override
  String get loginCodeLabel => 'Verification code';

  @override
  String get loginSendCode => 'Send code';

  @override
  String get loginEmailInstructions =>
      'Enter your registered email address and tap “Send verification code” to receive a 4-digit code.';

  @override
  String get loginEmailExample => 'stellavia@example.com';

  @override
  String get loginRequestCode => 'Send verification code';

  @override
  String loginCodeInstructions(String email) {
    return 'Enter the 4-digit code we sent to $email.';
  }

  @override
  String get loginCodeMissing => 'Didn’t receive a code?';

  @override
  String get loginResend => 'Resend';

  @override
  String loginResendCountdown(int seconds) {
    return 'Resend (${seconds}s)';
  }

  @override
  String get loginSendCodeSuccess => 'Verification code sent.';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginBrowseAsGuest => 'Browse without signing in (Guest mode)';

  @override
  String get loginCreateAccount => 'Create account';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonBack => 'Back';

  @override
  String get pushDialogDefaultBlockTitle => 'This app is unavailable';

  @override
  String get pushDialogDefaultBlockBody =>
      'Please use the specified app instead.';

  @override
  String get pushDialogDefaultUpdateTitle => 'A new version is available';

  @override
  String get pushDialogDefaultUpdateBody =>
      'Please update to the latest version.';

  @override
  String get pushDialogDefaultCampaignTitle => 'Campaign Notice';

  @override
  String get pushDialogOpenStore => 'Open Store';

  @override
  String get pushDialogUpdateNow => 'Update';

  @override
  String get pushDialogUpdateLater => 'Later';

  @override
  String get pushDialogClose => 'OK';

  @override
  String get pushDialogOpenFailed => 'Unable to open the link.';

  @override
  String get discussionAvatarPageTitle => 'Avatar';

  @override
  String get discussionAvatarPreviewHint =>
      'Choose a default avatar or upload an image from your photo library.';

  @override
  String get discussionAvatarDefaultSectionTitle => 'Default avatars';

  @override
  String get discussionAvatarSaveAction => 'Save avatar';

  @override
  String get discussionAvatarSaveSuccess => 'Avatar updated.';

  @override
  String get discussionAvatarPickFailed =>
      'Failed to choose an image. Please try again.';

  @override
  String get profileImageSizeTooLarge =>
      'The image is too large. Please choose an image under 10MB.';

  @override
  String get discussionAvatarPhotoLibraryPermissionRequired =>
      'Allow photo library access to select an avatar image.';

  @override
  String get discussionAvatarCropTitle => 'Adjust avatar';

  @override
  String get discussionAvatarCropHint =>
      'Drag the image and pinch to zoom so the avatar fits inside the circle.';

  @override
  String get discussionAvatarCropApplyAction => 'Use this image';

  @override
  String get commonOpenSettings => 'Open Settings';

  @override
  String get pdfViewerPageTitle => 'PDF';

  @override
  String get pdfViewerOpenExternalTooltip => 'Open externally';

  @override
  String get pdfViewerOpenExternalLabel => 'Open externally';

  @override
  String get pdfViewerShareTooltip => 'Share';

  @override
  String get pdfViewerShareLabel => 'Share';

  @override
  String get fundDetailShareTooltip => 'Share fund';

  @override
  String get fundDetailShareFailedNotice => 'Unable to share fund.';

  @override
  String get pdfViewerLoadingLabel => 'Loading PDF...';

  @override
  String get pdfViewerLoadFailedLabel => 'Failed to load PDF.';

  @override
  String get pdfViewerInvalidUrlNotice => 'Invalid PDF URL.';

  @override
  String get pdfViewerOpenExternalFailedNotice => 'Unable to open PDF.';

  @override
  String get pdfViewerShareFailedNotice => 'Unable to share PDF.';

  @override
  String get imageViewerLoadingLabel => 'Loading image...';

  @override
  String get imageViewerLoadFailedLabel => 'Failed to load image.';

  @override
  String get imageViewerRetryLabel => 'Retry';

  @override
  String get imageViewerInvalidSourceNotice => 'Invalid image source.';

  @override
  String get webViewerLoadingLabel => 'Loading page...';

  @override
  String get webViewerLoadFailedLabel => 'Failed to load page.';

  @override
  String get webViewerInvalidUrlNotice => 'Invalid page URL.';

  @override
  String get imageViewerCloseTooltip => 'Close';

  @override
  String get favoriteAddedToast => 'Added to favorites';

  @override
  String get favoriteRemovedToast => 'Removed from favorites';

  @override
  String get networkOfflineBannerTitle => 'You\'re offline';

  @override
  String get networkOfflineBannerMessage =>
      'We\'ll refresh the latest data automatically when the connection returns.';

  @override
  String get networkAccessDeniedBannerTitle => 'Unable to access the network';

  @override
  String get networkAccessDeniedBannerMessage =>
      'Check your connection, or allow StellaVia network access in iPhone Settings.';

  @override
  String get loginForgotPassword => 'Forgot password';

  @override
  String get loginFootnote =>
      'Designed for global members with Japan-ready UX and privacy standards.';

  @override
  String get loginErrorSendCodeFailed =>
      'Unable to send code. Please try again later.';

  @override
  String get loginErrorInvalidCode =>
      'Sign in failed. Please verify your code.';

  @override
  String get loginEmailAccountInvalid =>
      'Please enter a valid email address for email sign in.';

  @override
  String get loginMobileAccountInvalid =>
      'Please enter a valid phone number for phone sign in.';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle =>
      'Set up secure access for investment, stays, and member privileges.';

  @override
  String get signupIntroStepOne => 'Become a Host from ¥10,000 per unit';

  @override
  String get signupIntroStepTwo => 'Investment returns and Host Miles';

  @override
  String get signupIntroStepThree => 'Book hotels with Host Miles';

  @override
  String get signupBeforeStart => 'BEFORE YOU START';

  @override
  String get signupPrepare => 'What you’ll need to register';

  @override
  String get signupPersonalSummary => 'You can verify your identity online.';

  @override
  String get signupPersonalBank => 'A bank account in your name';

  @override
  String get signupPersonalId =>
      'An identity document such as a driver’s license or My Number Card';

  @override
  String get signupPersonalPhone =>
      'A smartphone with a camera. No IC chip scan is needed.';

  @override
  String get signupCorporateSummary =>
      'After you submit the company details and documents, verification continues by mail.';

  @override
  String get signupCorporateInfo =>
      'Enter the company details and purpose of the transaction.';

  @override
  String get signupCorporateCertificate =>
      'Upload the certificate of registered matters.';

  @override
  String get signupCorporateId =>
      'Submit identification for the representative or the person handling transactions.';

  @override
  String get signupCorporateMail =>
      'Mail the required documents to us for review.';

  @override
  String get signupPrivacy =>
      'I agree to the handling of my personal information';

  @override
  String get signupStartEmail => 'Register with email';

  @override
  String get corpGuideTitle => 'How company verification works';

  @override
  String get corpGuideIntro =>
      'After you submit your company details and documents, we verify them by post. This may take several days.';

  @override
  String get corpGuideDetails => 'Enter company details';

  @override
  String get corpGuideUpload => 'Upload the required documents';

  @override
  String get corpGuideMail => 'Complete verification by post';

  @override
  String get corpGuideDone => 'Complete full registration';

  @override
  String get corpGuideStart => 'Start company verification';

  @override
  String get registerQuickTitle => 'Create your account';

  @override
  String get registerQuickSubtitle =>
      'Register with just your email and password. You can complete required details later.';

  @override
  String get registerModeTitle => 'Registration method';

  @override
  String get authModeEmail => 'Email';

  @override
  String get authModeMobile => 'Phone';

  @override
  String get splashCompanyName => 'STELLA ASSET CO., LTD.';

  @override
  String get splashBrandName => 'StellaVia';

  @override
  String get splashBrandSlogan => 'Investments become the road to tomorrow.';

  @override
  String get splashTagline => 'Real estate crowdfunding';

  @override
  String get authEntryHeadline =>
      'One sign-in for investment and hotel member services';

  @override
  String get authEntryDescription =>
      'Sign in with phone or email to manage investments, bookings, and member privileges.';

  @override
  String get authEntryPhoneLogin => 'Sign in with phone';

  @override
  String get authEntryEmailLogin => 'Sign in with email';

  @override
  String get authEntryNonMemberRegisterNow => 'Not a member? Register now';

  @override
  String get authBeforeMemberDirectLogin => 'Already a member? Sign in';

  @override
  String get authBeforeNonMemberRegister => 'Not a member? Register';

  @override
  String get authRegisterEntryHeadline => 'Choose registration method';

  @override
  String get authRegisterEntryDescription =>
      'Create your account with phone or email and manage all member services in one place.';

  @override
  String get authEntryPhoneRegister => 'Register with phone';

  @override
  String get authEntryEmailRegister => 'Register with email';

  @override
  String get authBackToLoginEntry => 'Back to sign-in options';

  @override
  String get authBackToRegisterEntry => 'Back to registration options';

  @override
  String get authIntlCodeLabel => 'Phone region code';

  @override
  String get authIntlCodePickerTitle => 'Select phone region code';

  @override
  String get authMethodFormSubtitle =>
      'Complete secure verification with a one-time code.';

  @override
  String get profileOnboardingTitle => 'Complete profile details';

  @override
  String get profileEditTitle => 'Edit profile details';

  @override
  String get profileOnboardingCardTitle =>
      'Profile confirmation before trading & booking';

  @override
  String get profileOnboardingCardSubtitle =>
      'To meet transaction and booking verification requirements, please complete your profile details. You can skip for now and return later.';

  @override
  String get profileEditCardTitle => 'Profile details';

  @override
  String get profileEditCardSubtitle =>
      'Your previous local input is retained and can be updated anytime.';

  @override
  String get profileLastSavedHint =>
      'Previously saved local details have been loaded.';

  @override
  String get profileSkipButton => 'Skip for now';

  @override
  String get profileStepName => 'Name';

  @override
  String get profileStepNameSubtitle =>
      'Enter family name first, then given name (JP-style order).';

  @override
  String get profileStepContact => 'Contact details';

  @override
  String get profileStepContactSubtitle =>
      'Enter address, phone, and email (auto-filled when available).';

  @override
  String get profileStepDocument => 'ID document photo';

  @override
  String get profileStepDocumentSubtitle =>
      'Upload an ID photo for future trading and booking verification.';

  @override
  String get profileFamilyNameLabel => 'Family name';

  @override
  String get profileFamilyNameHint => 'Enter family name';

  @override
  String get profileGivenNameLabel => 'Given name';

  @override
  String get profileGivenNameHint => 'Enter given name';

  @override
  String get profileAddressLabel => 'Address';

  @override
  String get profileAddressHint =>
      'Enter full address (prefecture/city/street/building)';

  @override
  String get profilePhoneLabel => 'Phone';

  @override
  String get profilePhoneHint => 'Enter phone number';

  @override
  String get profileEmailLabel => 'Email';

  @override
  String get profileEmailHint => 'Enter email address';

  @override
  String get profileDocumentPhotoLabel => 'ID document photo';

  @override
  String get profileDocumentAddPhoto => 'Upload document photo';

  @override
  String get profileDocumentChangePhoto => 'Change document photo';

  @override
  String get profileDocumentRemovePhoto => 'Remove document photo';

  @override
  String get profileDocumentTakePhoto => 'Take photo';

  @override
  String get profileDocumentPickFromGallery => 'Choose from gallery';

  @override
  String get profileDocumentHint =>
      'Please upload a clear, unobstructed document photo for later manual review.';

  @override
  String get profileDocumentAttachedBadge => 'Attached';

  @override
  String get profilePrevStep => 'Back';

  @override
  String get profileNextStep => 'Next';

  @override
  String get profileSaveButton => 'Save details';

  @override
  String get profileSavedTitle => 'Profile details saved';

  @override
  String get profileSavedAndContinueLoginMessage =>
      'Your details have been saved locally. You can continue to sign in.';

  @override
  String get profileSavedSnackbar => 'Profile details saved locally.';

  @override
  String get memberProfileAutoSavedToast => 'Saved.';

  @override
  String get memberProfileTemporarySaveAction => 'Save draft';

  @override
  String get memberProfilePhotoPreviewAction => 'Preview';

  @override
  String get memberProfileDraftImportTitle => 'Saved profile draft found';

  @override
  String get memberProfileDraftImportMessage =>
      'Do you want to import the saved draft from your last session?';

  @override
  String get memberProfileDraftImportAction => 'Import';

  @override
  String get memberProfileDraftImportSkipAction => 'Not now';

  @override
  String get profileIntakeValidationTitle => 'Incomplete profile details';

  @override
  String get profileFamilyNameRequired => 'Please enter your family name.';

  @override
  String get profileGivenNameRequired => 'Please enter your given name.';

  @override
  String get profileAddressRequired => 'Please enter your address.';

  @override
  String get profilePhoneRequired => 'Please enter a valid phone number.';

  @override
  String get profileEmailRequired => 'Please enter a valid email address.';

  @override
  String get profileDocumentPhotoRequired =>
      'Please upload an ID document photo.';

  @override
  String get profileDocumentPickFailed =>
      'Failed to select document photo. Please try again.';

  @override
  String get profileDocumentCameraPermissionRequired =>
      'Allow camera access to take a document photo.';

  @override
  String get profileDocumentPhotoLibraryPermissionRequired =>
      'Allow photo library access to select a document photo.';

  @override
  String get profileIncompleteBannerTitle => 'Profile details incomplete';

  @override
  String get profileIncompleteBannerSubtitle =>
      'Trading and booking require a complete profile.';

  @override
  String get profileIncompleteBannerBody =>
      'Please complete name, address, phone, email, and ID document photo before trading or booking.';

  @override
  String get profileGuardTitle => 'Profile details required';

  @override
  String get profileGuardMessage =>
      'Please complete your profile details before trading or booking.';

  @override
  String profileGuardMessageWithAction(Object actionLabel) {
    return 'Please complete your profile details before \"$actionLabel\".';
  }

  @override
  String get profileGuardCancel => 'Cancel';

  @override
  String get profileGuardGoFill => 'Complete now';

  @override
  String profileGuardPassMessage(Object actionLabel) {
    return 'Profile validation passed. You can continue with $actionLabel.';
  }

  @override
  String get profileStatusCardTitle => 'Profile detail status';

  @override
  String get profileStatusCompleted =>
      'Completed. Trading and booking are available.';

  @override
  String get profileStatusIncomplete =>
      'Incomplete. Please complete your details before trading or booking.';

  @override
  String get profileStatusLoadFailed =>
      'Unable to load profile status. Please try again.';

  @override
  String get profileEditEntryButton => 'Fill / Edit details';

  @override
  String get profileProtectedBookingAction => 'Booking';

  @override
  String get profileProtectedTradeAction => 'Trading';

  @override
  String get authMobileLoginTitle => 'Phone sign in';

  @override
  String get authEmailLoginTitle => 'Email sign in';

  @override
  String get authMobileRegisterTitle => 'Phone registration';

  @override
  String get authEmailRegisterTitle => 'Email registration';

  @override
  String get registerAccountLabel => 'Phone number or email';

  @override
  String get registerEmailAccountLabel => 'Email address';

  @override
  String get registerMobileAccountLabel => 'Phone number';

  @override
  String get registerCodeLabel => 'Verification code';

  @override
  String get registerSendCode => 'Send code';

  @override
  String get registerSendCodeSuccess => 'Registration code sent.';

  @override
  String get registerContactLabel => 'Contact info';

  @override
  String get registerContactHelperEmail =>
      'For email registration, enter your mobile number.';

  @override
  String get registerContactHelperMobile =>
      'Optional: enter your email for account linking.';

  @override
  String get registerPasswordLabel => 'Password';

  @override
  String get registerConfirmPasswordLabel => 'Confirm password';

  @override
  String get registerInviteCodeLabel => 'Invite code (optional)';

  @override
  String get registerInviteCodeTitle => 'Invite code';

  @override
  String get registerInviteCodeHolderOnly => '(if you have one)';

  @override
  String get registerInviteCodeHint => 'Ex: STLV-ABCD1234';

  @override
  String get registerInviteCodeHelper =>
      'Enter the invite code you received from your referrer.';

  @override
  String get registerOptionalBadge => 'Optional';

  @override
  String get registerAcceptPolicy => 'I agree to the Terms of Service';

  @override
  String get registerElectronicDeliveryDocumentTitle =>
      'Consent to Electronic Delivery of Documents';

  @override
  String get registerAntiSocialDocumentTitle =>
      'Statement and Pledge Regarding Non-Affiliation with Anti-Social Forces';

  @override
  String get registerPersonalInformationDocumentTitle =>
      'Confirmation Regarding the Handling of Personal Information';

  @override
  String get registerPolicyButton => 'View';

  @override
  String get registerPolicyTitle => 'Terms and Privacy';

  @override
  String get registerPolicyDescription =>
      'This screen demonstrates reusable policy presentation in a shared bottom sheet. Connect your legal policy content service here.';

  @override
  String get registerSubmit => 'Register';

  @override
  String get registerBackToLogin => 'Already have an account? Sign in';

  @override
  String get registerPasswordMismatchTitle => 'Passwords do not match';

  @override
  String get registerPasswordMismatchMessage =>
      'Please make sure both passwords are identical.';

  @override
  String get registerUiReadyTitle => 'Registration UI ready';

  @override
  String get registerUiReadyMessage =>
      'UI is complete and ready for API integration.';

  @override
  String get registerEmailMobileRequired =>
      'Mobile number is required for email registration.';

  @override
  String get registerEmailAccountInvalid =>
      'Please enter a valid email address for email registration.';

  @override
  String get registerMobileAccountInvalid =>
      'Please enter a valid phone number for phone registration.';

  @override
  String get registerSubmitFailed => 'Registration failed. Please try again.';

  @override
  String get registerSuccessTitle => 'Registration successful';

  @override
  String get registerSuccessMessage =>
      'Your account is created. Please sign in.';

  @override
  String get forgotPasswordTitle => 'Reset password';

  @override
  String get forgotPasswordSubtitle =>
      'Restore account access with secure verification.';

  @override
  String get forgotPasswordAccountLabel => 'Phone number or email';

  @override
  String get forgotPasswordCodeLabel => 'Verification code';

  @override
  String get forgotPasswordSendCode => 'Send code';

  @override
  String get forgotPasswordSendCodeSuccess => 'Verification code sent.';

  @override
  String get forgotPasswordNewPasswordLabel => 'New password';

  @override
  String get forgotPasswordConfirmPasswordLabel => 'Confirm new password';

  @override
  String get forgotPasswordSubmit => 'Update password';

  @override
  String get forgotPasswordMismatchTitle => 'Passwords do not match';

  @override
  String get forgotPasswordMismatchMessage =>
      'Please verify your new password and confirmation.';

  @override
  String get forgotPasswordUiReadyTitle => 'Reset UI ready';

  @override
  String get forgotPasswordUiReadyMessage =>
      'UI is complete and ready for API integration.';

  @override
  String get forgotPasswordRecoverFailed =>
      'Unable to recover access. Please verify your code.';

  @override
  String get commonOk => 'OK';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonPleaseWait => 'Please wait';

  @override
  String get commonBackToLogin => 'Back to sign in';

  @override
  String get homeTitle => 'Home';

  @override
  String get mainTabHome => 'Home';

  @override
  String get mainTabAssets => 'My Assets';

  @override
  String get mainTabHotel => 'Hotels';

  @override
  String get mainTabDiscussion => 'Board';

  @override
  String get mainTabInvestment => 'Funds';

  @override
  String get mainTabProfile => 'Account';

  @override
  String get mainTabKizunark => 'KIZUNARK';

  @override
  String get mainTabSettings => 'Settings';

  @override
  String get homeHeroTitle => 'Investment Overview';

  @override
  String get homeHeroSubtitle =>
      'Quick view of portfolio, floating P/L, and available cash.';

  @override
  String get homeHeroAssetsLabel => 'Total assets';

  @override
  String get homeHeroPnlLabel => 'Floating P/L';

  @override
  String get homeHeroCashLabel => 'Available cash';

  @override
  String homeWelcomeUser(Object name) {
    return 'Welcome back, $name';
  }

  @override
  String get homeHeroTotalAssetsAmountLabel => 'Total assets';

  @override
  String get homeHeroMonthlyDelta => '+¥127,500 (vs last month +3.4%)';

  @override
  String get homeHeroActiveInvestmentLabel => 'Active investments';

  @override
  String get homeHeroTotalDividendsLabel => 'Total dividends';

  @override
  String get homeTopBannerTitle =>
      'Build future assets\nwith trusted real estate.';

  @override
  String get homeTopBannerBody =>
      'Invest smartly in carefully selected real estate in Japan from JPY 10,000.';

  @override
  String get homeTopBannerRegisterAction => 'Free Sign Up';

  @override
  String get homeGuestBrowsingTitle => 'Browsing without signing in';

  @override
  String get homeGuestBrowsingBody => 'An account is required to invest.';

  @override
  String get homeGuestRegisterBonusTitle => 'Free sign-up for new members';

  @override
  String get homeGuestRegisterBonusBar => 'Get ¥3,000 in investment credit.';

  @override
  String get homeLotteryEntryTitle => 'Daily prize draw';

  @override
  String get homeLotteryEntryBody =>
      'Spin to win a complimentary stay voucher.';

  @override
  String get homeLotteryEntryAction => 'Spin now';

  @override
  String get benefitLotteryDialogTitle => 'Spin the wheel';

  @override
  String get benefitLotteryCenterLabel => 'SPIN';

  @override
  String benefitLotteryMockPrizeTitle(Object grade) {
    return 'Prize $grade';
  }

  @override
  String get benefitLotteryNoWinTitle => 'No prize';

  @override
  String get benefitLotteryDisclaimer =>
      'Each prize is a complimentary one-night stay voucher. Amounts are estimates and cannot be redeemed for cash or applied toward a price difference.';

  @override
  String get benefitLotterySpinAction => 'Spin the wheel';

  @override
  String get benefitLotteryRequestingAction => 'Preparing draw…';

  @override
  String get benefitLotterySpinningAction => 'Drawing…';

  @override
  String get benefitLotteryDetailsAction => 'Details';

  @override
  String get benefitLotteryDrawFailed =>
      'The draw could not be completed. Please try again.';

  @override
  String get benefitLotteryWinCongratulations => 'Congratulations!';

  @override
  String benefitLotteryWinPrizeMessage(Object grade) {
    return 'You won the Prize $grade stay voucher';
  }

  @override
  String benefitLotteryWinExpiration(Object date) {
    return 'Valid until $date';
  }

  @override
  String get benefitLotteryWinDateLabel => 'Winning date';

  @override
  String get benefitLotteryWinFundLabel => 'Eligible fund';

  @override
  String get benefitLotteryWinCouponCodeLabel => 'Coupon code';

  @override
  String get benefitLotteryWinConfirmAction => 'Confirm';

  @override
  String get benefitLotteryWinHistoryNote =>
      'You can view your winning history and voucher from the Hotel coupons list at any time.';

  @override
  String get benefitLotteryWinMockFundName => 'Fund No. 12 Nagano Hakuba';

  @override
  String get benefitLotteryStatusTitle => 'Benefit Status';

  @override
  String get benefitLotteryStatusHeroEyebrow => 'OWNER\'S BENEFIT';

  @override
  String get benefitLotteryStatusHeroTitle => 'Owner Benefit';

  @override
  String get benefitLotteryStatusHeroCaption =>
      'As often as you like, whenever you like';

  @override
  String get benefitLotteryStatusFindFundsAction => 'View open funds →';

  @override
  String get benefitLotteryStatusEvaluationTitle => 'About overall evaluation';

  @override
  String get benefitLotteryStatusPrizeListTitle => 'Prize list';

  @override
  String get benefitLotteryStatusPrizeExampleTitle => 'Prize examples';

  @override
  String get benefitLotteryStatusPrizeSubtitle =>
      'One-night complimentary stay';

  @override
  String get benefitLotteryStatusPrizeLockedSubtitle =>
      'One-night complimentary stay ・ usable at eligible facilities';

  @override
  String benefitLotteryStatusPrizeName(Object grade) {
    return 'Prize $grade stay voucher';
  }

  @override
  String benefitLotteryStatusApproxAmount(Object amount) {
    return '$amount approx.';
  }

  @override
  String get benefitLotteryStatusHistoryTitle => 'Winning history';

  @override
  String get benefitLotteryStatusRulesTitle => 'Usage rules';

  @override
  String get homeAttractionSectionTitle => 'Why StellaVia';

  @override
  String get homeAttractionAreaTitle => 'Focused on hotels, inns,';

  @override
  String get homeAttractionAreaBody => ' and resorts.';

  @override
  String get homeAttractionStructureTitle => 'Stay at the property';

  @override
  String get homeAttractionStructureBody => ' you invested in.';

  @override
  String get homeAttractionFundsTitle => 'Protect your assets with';

  @override
  String get homeAttractionFundsBody => ' a two-layer shield.';

  @override
  String get homeAttractionAreaDetailBody =>
      'An investment designed to turn travel demand directly into returns.';

  @override
  String get homeAttractionStructureDetailBody =>
      'The travel experience itself can become part of the return.';

  @override
  String get homeAttractionShieldDetailBody =>
      'A structure where the company takes risk first.';

  @override
  String get homeAttractionShieldFirstLabel => 'Shield 1';

  @override
  String get homeAttractionShieldFirstBody =>
      'Subordinated investment by Stella Asset Co., Ltd.';

  @override
  String get homeAttractionShieldSecondLabel => 'Shield 2';

  @override
  String get homeAttractionShieldSecondBody =>
      'Investment by the operating company (TJ BROTHERS GROUP)';

  @override
  String get homeAttractionShieldFootnote =>
      'The amount of subordinated investment varies for each project (starting from 10%). Please see the project overview for details.';

  @override
  String get homeInvestmentFlowTitle => 'How to Invest';

  @override
  String get homeInvestmentFlowStep1Title => 'Sign Up';

  @override
  String get homeInvestmentFlowStep1Body =>
      'Register instantly with your email';

  @override
  String get homeInvestmentFlowStep2Title => 'Verify Identity';

  @override
  String get homeInvestmentFlowStep2Body =>
      'Complete secure identity verification';

  @override
  String get homeInvestmentFlowStep3Title => 'Start Investing';

  @override
  String get homeInvestmentFlowStep3Body =>
      'Invest in curated fund opportunities';

  @override
  String get homeCampaignRegistrationBonus => '+ 3,000 miles for registering';

  @override
  String get homeCampaignTitle => 'Campaign';

  @override
  String get homeFundCampaign => 'Fund campaign';

  @override
  String get homeFirstInvestment => 'On your first fund investment';

  @override
  String get homeCampaignMaximum => 'Up to';

  @override
  String homeAccountName(String name) {
    return '$name';
  }

  @override
  String homeRegistrationStep(int step) {
    return 'STEP $step / 4';
  }

  @override
  String get homeRegistrationTitle =>
      'Complete registration to start investing';

  @override
  String get homeRegistrationHint =>
      'Allow about 5 minutes and have your ID ready.';

  @override
  String get homeReviewTitle => 'Registration under review';

  @override
  String get homeReviewHint =>
      'We’ll send the result by push notification and email.';

  @override
  String get homeTasksTitle => 'Action required';

  @override
  String homeTasksCount(int count) {
    return '$count';
  }

  @override
  String get homeTasksDepositPending => 'Payment due';

  @override
  String get homeTasksDepositConfirming => 'Confirming';

  @override
  String get homeTasksSignature => 'Sign the electronic contract';

  @override
  String get homeTasksViewAll => 'View all tasks';

  @override
  String get homeTasksViewContract => 'Review contract';

  @override
  String get homeSummaryLabel => 'SUMMARY';

  @override
  String get homeSummaryRate => 'Host Miles earning rate';

  @override
  String get homeSummaryMiles => 'Host Miles balance';

  @override
  String get homeReminderProfileTitle => 'Complete your verification';

  @override
  String get homeReminderProfileBody =>
      'Check your registration details and continue verification.';

  @override
  String get homeReminderProfileBadge => 'Action needed';

  @override
  String get homeReminderVerifyAction => 'Verify';

  @override
  String get homeReminderEmailVerificationTitle => 'Email verification';

  @override
  String get homeReminderEmailVerificationBody =>
      'This account has no email address yet. Please enter and verify your email address.';

  @override
  String get homeReminderPhoneVerificationTitle => 'Phone verification';

  @override
  String get homeReminderPhoneVerificationBody =>
      'Phone verification is not complete for this account. Please verify your phone number.';

  @override
  String get homeReminderRealPersonVerificationTitle => 'Identity verification';

  @override
  String get homeReminderRealPersonVerificationBody =>
      'Real-person verification is not complete for this account. Please complete identity verification.';

  @override
  String get memberProfileEditRequiresFaceVerificationTitle =>
      'Face verification required';

  @override
  String get memberProfileEditRequiresFaceVerificationMessage =>
      'Complete face verification before editing submitted identity information.';

  @override
  String get walletWithdrawRequiresFaceVerificationTitle =>
      'Face verification required';

  @override
  String get walletWithdrawRequiresFaceVerificationMessage =>
      'Complete face verification before continuing with the withdrawal.';

  @override
  String get homeReminderCoolingOffTitle => 'Cooling-off period in progress';

  @override
  String get homeReminderCoolingOffBody =>
      '\"Shinsaibashi Commercial Building\" Contract document issued 3/2 → Cancellation deadline 3/10 (8 days)';

  @override
  String get homeReminderCoolingOffBadge => '5 days left';

  @override
  String get homeReminderCoolingOffAction => 'Cancel contract';

  @override
  String get homeMemberFundsTitle => 'Host Funds';

  @override
  String get homeFundSubscriptionRate => 'Subscription rate';

  @override
  String get homeFeaturedFundsTitle => 'Latest Funds';

  @override
  String get homeFeaturedHotelsTitle => 'Hotels bookable with miles';

  @override
  String homeFeaturedFundRemainingDays(Object days) {
    return '$days days left';
  }

  @override
  String get homeFeaturedFundApplyAction => 'Apply to this fund';

  @override
  String get homeFeaturedFundViewDetailAction => 'View details';

  @override
  String get homeFeaturedFundsViewAll => 'View All';

  @override
  String get homeFeaturedHotelsSearch => 'Find hotels';

  @override
  String get homeViewAllAction => 'View All';

  @override
  String get homeOfficialSiteAction => 'StellaVia Office Site';

  @override
  String get homeOfficialSiteOpenFailed => 'Unable to open the official site.';

  @override
  String get homeEstimatedYieldLabel => 'Est. yield';

  @override
  String get homeFreeMarketTitle => 'Flea Market';

  @override
  String get homeFreeMarketStatusListed => 'Listed';

  @override
  String get homeFreeMarketSoldUnitsLabel => 'Matched Units';

  @override
  String get homeFreeMarketUnitPriceLabel => 'Unit Price';

  @override
  String get homeFreeMarketEmptyState =>
      'There are no public flea market listings right now.';

  @override
  String get homeTagOpen => 'Open';

  @override
  String get homeTagLottery => 'Lottery';

  @override
  String get homeTagUpcoming => 'Upcoming';

  @override
  String get homeActiveFundsTitle => 'Active Funds';

  @override
  String get homeInvestedAmountLabel => 'Investment amount';

  @override
  String get homeNextDividendLabel => 'Next Distribution';

  @override
  String get homeShowMoreAction => 'Show more';

  @override
  String get homeShowLessAction => 'Show less';

  @override
  String get homeMockFeaturedFundA =>
      'Akasaka Premium Residence, Minato, Tokyo';

  @override
  String get homeMockFeaturedFundB =>
      'Shinsaibashi Commercial Building, Chuo, Osaka';

  @override
  String get homeMockFeaturedFundC =>
      'Machiya Renovation Hotel, Higashiyama, Kyoto';

  @override
  String get homeMockFeaturedMetaA => '12 months ・ ¥200M';

  @override
  String get homeMockFeaturedMetaB => '18 months ・ ¥150M';

  @override
  String get homeMockFeaturedMetaC => '24 months ・ ¥300M';

  @override
  String get homeMockActiveFundA => 'Shibuya Office Building #12';

  @override
  String get homeMockActiveFundB => 'Nagoya Logistics Facility #09';

  @override
  String get homeMockActiveFundC => 'Fukuoka Residence Fund #07';

  @override
  String get homeMockActiveFundD => 'Sapporo Mixed-Use Fund #03';

  @override
  String get fundListHeading => 'HOTEL FUNDS';

  @override
  String get fundListIntro =>
      'Browse open, active and past funds. Filter by status and select a fund to see its details.';

  @override
  String get fundListRiskNotice =>
      'Estimated yields do not guarantee future returns. You may lose some or all of your principal.';

  @override
  String get fundListTitle => 'Fund List';

  @override
  String get fundListFilterAll => 'All';

  @override
  String get fundListFilterOperating => 'Operating';

  @override
  String get fundListFilterOperatingEnded => 'Operation Ended';

  @override
  String get fundListFilterOpen => 'Open';

  @override
  String get fundListFilterUpcoming => 'Upcoming';

  @override
  String get fundListFilterFavorites => 'Favorites';

  @override
  String get fundListFilterClosed => 'Closed';

  @override
  String get fundListFilterCompleted => 'Completed';

  @override
  String get fundListFilterFailed => 'Failed';

  @override
  String get fundListYieldLabel => 'Yield';

  @override
  String get fundListPeriodLabel => 'Period';

  @override
  String fundListMinimumInvestmentValue(Object amount) {
    return 'From JPY $amount';
  }

  @override
  String get fundListMethodLabel => 'Method';

  @override
  String get fundListMethodLottery => 'Lottery';

  @override
  String get fundListGainTypeIncomeGain => 'Income Gain';

  @override
  String get fundListGainTypeCapitalGain => 'Capital Gain';

  @override
  String get fundListGainTypeMixed => 'Mixed (Income + Capital)';

  @override
  String get fundListMethodUnknown => 'Unknown';

  @override
  String fundListAppliedAmount(Object amount, Object progress) {
    return 'Applied $amount ($progress)';
  }

  @override
  String homeFundOfferingStart(String start) {
    return 'Offering opens $start';
  }

  @override
  String fundListOpenStartAt(Object start) {
    return 'Subscription starts $start';
  }

  @override
  String get fundListViewDetail => 'Details→';

  @override
  String get fundListLoadError => 'Failed to load funds. Please try again.';

  @override
  String get fundListRetry => 'Retry';

  @override
  String get fundListEmpty => 'No funds found for this filter.';

  @override
  String get fundListStatusOperating => 'Operating';

  @override
  String get fundListStatusOperatingEnded => 'Operation Ended';

  @override
  String get fundListStatusOpen => 'Open';

  @override
  String get fundListStatusUpcoming => 'Upcoming';

  @override
  String get fundListStatusClosed => 'Closed';

  @override
  String get fundListStatusCompleted => 'Completed';

  @override
  String get fundListStatusFailed => 'Failed';

  @override
  String get fundListStatusUnknown => 'Unknown';

  @override
  String fundListVolume(Object number) {
    return 'Vol. $number';
  }

  @override
  String get hotelBrandMark => 'STELLAVIA STAY';

  @override
  String get hotelHeroTitle => 'Turn investment into more tangible value.';

  @override
  String get hotelHeroSubtitle => 'Book stays operated by TJ BROTHERS.';

  @override
  String get hotelTabHeadline => 'Kyoto Machiya & Selected Stays';

  @override
  String get hotelTabSubtitle =>
      'From urban assets to bookable, real stay experiences.';

  @override
  String get hotelDestinationLabel => 'Destination';

  @override
  String get hotelDefaultDestination => 'All areas';

  @override
  String get hotelAreaOsaka => 'Osaka';

  @override
  String get hotelAreaKyoto => 'Kyoto';

  @override
  String get hotelAreaHakuba => 'Hakuba';

  @override
  String get hotelPropertyTypeLabel => 'Stay type';

  @override
  String get hotelCheckInDateLabel => 'Stay dates';

  @override
  String get hotelGuestFieldLabel => 'Guests';

  @override
  String get hotelSearchKeywordHint => 'Hotel name, area, or station';

  @override
  String get hotelSearchAction => 'Check availability';

  @override
  String hotelSearchNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String hotelSearchSummaryLine(
    Object destination,
    Object dateRange,
    Object nights,
  ) {
    return '$destination, $dateRange, $nights';
  }

  @override
  String get hotelSearchConditionsTitle => 'Search conditions';

  @override
  String get hotelSearchConditionsHint => 'Opens from summary';

  @override
  String get hotelQuickActionUserInfo => 'User info';

  @override
  String get hotelQuickActionStayBenefits => 'Stay benefits';

  @override
  String get hotelQuickActionOrders => 'My orders';

  @override
  String get hotelQuickActionCheckIn => 'Check-in';

  @override
  String get hotelQuickActionContacts => 'Guests';

  @override
  String get hotelQuickActionCoupons => 'Coupons';

  @override
  String get hotelQuickActionContact => 'Contact us';

  @override
  String get hotelTodayCheckInTitle => 'Check-in';

  @override
  String get hotelTodayCheckInEmpty =>
      'There are no bookings available for check-in.';

  @override
  String get hotelTodayCheckInAction => 'Check in';

  @override
  String get hotelTodayCheckOutAction => 'Check out';

  @override
  String get hotelTodayCheckInDialogTitle => 'Check-in';

  @override
  String get hotelTodayCheckInDialogMessage =>
      'Have you arrived at the hotel and are you completing check-in?';

  @override
  String get hotelTodayCheckOutDialogTitle => 'Check-out';

  @override
  String get hotelTodayCheckOutDialogMessage => 'Are you checking out now?';

  @override
  String get hotelTodayCheckInSuccess => 'Check-in completed.';

  @override
  String get hotelTodayCheckInFailed => 'Could not complete check-in.';

  @override
  String get hotelTodayCheckOutSuccess => 'Check-out completed.';

  @override
  String get hotelTodayCheckOutFailed => 'Could not complete check-out.';

  @override
  String get hotelTodayCheckInCompleted => 'Checked in';

  @override
  String get hotelTodayCheckInWaiting => 'Waiting for check-in';

  @override
  String get hotelTodayCheckInStaying => 'Staying';

  @override
  String get hotelTodayCheckOutCompleted => 'Checked out';

  @override
  String get hotelTodayCheckInTimeLabel => 'Check-in time:';

  @override
  String get hotelTodayCheckOutTimeLabel => 'Check-out time:';

  @override
  String get hotelTodayCheckInRoomTypeLabel => 'Room type:';

  @override
  String get hotelTodayCheckInRoomNoLabel => 'Room number:';

  @override
  String get hotelTodayCheckInGuestLabel => 'Guest:';

  @override
  String get hotelTodayCheckInGuestCountLabel => 'Guests:';

  @override
  String get hotelTodayCheckInStatusLabel => 'Check-in status:';

  @override
  String get hotelTodayCheckInRoomPasswordLabel => 'Room password:';

  @override
  String get hotelTodayCheckInNoData => 'No data';

  @override
  String get hotelTodayCheckInWifiLabel => 'Wi-Fi:';

  @override
  String get hotelTodayCheckInWifiValue => 'ID: Tanimachikun\nPW: 12345678';

  @override
  String hotelTodayCheckInWifiPassword(Object password) {
    return 'PW: $password';
  }

  @override
  String hotelTodayCheckInRoomNo(Object roomNo) {
    return 'Room $roomNo';
  }

  @override
  String get hotelMemberProfileTitle => 'User info';

  @override
  String get hotelStayBenefitsTitle => 'Stay benefits';

  @override
  String get hotelStayBenefitSingleNightOnly =>
      'Stay benefits support one night only';

  @override
  String get hotelStayBenefitUnavailableForDate =>
      'No stay benefit for the current date';

  @override
  String get hotelMemberProfileNickname => 'Nickname';

  @override
  String get hotelMemberProfileEmail => 'Email address';

  @override
  String get hotelMemberProfilePhone => 'Phone number';

  @override
  String get hotelMemberProfileGender => 'Gender';

  @override
  String get hotelMemberProfileBirthday => 'Birthday';

  @override
  String get hotelMemberProfileMemberLevel => 'Member level';

  @override
  String get hotelMemberProfileAboutLevel => 'About membership';

  @override
  String get hotelMemberProfileEdit => 'Edit';

  @override
  String get hotelMemberProfileUnset => 'Not set';

  @override
  String get hotelMemberProfileGenderMale => 'Male';

  @override
  String get hotelMemberProfileGenderFemale => 'Female';

  @override
  String get hotelMemberProfileSave => 'Save';

  @override
  String get hotelMemberProfilePhoneCountryCode => 'Country code';

  @override
  String get hotelMemberProfilePhoneNumber => 'Phone number';

  @override
  String get hotelMemberProfileSaveSuccess =>
      'User information has been updated.';

  @override
  String get hotelMemberProfileSaveFailed =>
      'Could not update user information. Please try again.';

  @override
  String hotelMemberProfileLevelWithDiscount(Object level, int discount) {
    return '$level · $discount% OFF';
  }

  @override
  String get hotelFilterAllTypes => 'All stays';

  @override
  String get hotelSortRecommended => 'Featured';

  @override
  String get hotelSortPriceLow => 'Price sort';

  @override
  String get hotelSortPriceHigh => 'Price sort';

  @override
  String get hotelSortMiles => 'Miles';

  @override
  String get hotelSortMilesAscending => 'Miles low to high';

  @override
  String get hotelSortMilesDescending => 'Miles high to low';

  @override
  String get hotelSortPriceAscending => 'Price low to high';

  @override
  String get hotelSortPriceDescending => 'Price high to low';

  @override
  String get hotelToolbarSort => 'Sort';

  @override
  String get hotelToolbarFilter => 'Filter';

  @override
  String get hotelToolbarMap => 'Map';

  @override
  String get hotelMapListButton => 'List';

  @override
  String get hotelMapNearbyButton => 'Nearby';

  @override
  String get hotelGuestAdults => 'Adults';

  @override
  String get hotelGuestChildren => 'Children';

  @override
  String get hotelGuestAdultAge => 'Ages 13 and up';

  @override
  String get hotelGuestChildAge => 'Ages 12 and under';

  @override
  String get hotelGuestRooms => 'Rooms';

  @override
  String get hotelNoRoomsCount => 'Search results · 0 available hotels';

  @override
  String get hotelNoRoomsTitle => 'No rooms match your search';

  @override
  String get hotelNoRoomsHint =>
      'Try different dates, guest numbers or room counts.';

  @override
  String get hotelChangeCriteria => 'Change search';

  @override
  String get hotelQuotaTitle => 'Room booking limit exceeded';

  @override
  String get hotelQuotaBody =>
      'Your search exceeds your room limit. Review your active bookings in Host Miles management.';

  @override
  String get hotelQuotaCriteria => 'Your search';

  @override
  String hotelQuotaRequest(String nights, String rooms, int total) {
    return '$nights × $rooms ($total room-nights)';
  }

  @override
  String hotelQuotaMaximum(int count) {
    return 'Up to $count rooms';
  }

  @override
  String get hotelQuotaBooked => 'Already booked';

  @override
  String get hotelQuotaNote =>
      'Rooms become available to book again after checkout. Adjust your dates, nights or room count and search again.';

  @override
  String get hotelQuotaManagement => 'Manage Host Miles';

  @override
  String hotelGuestRoomQuota(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms left to book',
      one: '1 room left to book',
    );
    return '$_temp0';
  }

  @override
  String hotelGuestSummary(int guests, int rooms) {
    return '$guests adults · $rooms rooms';
  }

  @override
  String hotelSummaryAdults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adults',
      one: '1 adult',
    );
    return '$_temp0';
  }

  @override
  String hotelSummaryChildren(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count children',
      one: '1 child',
    );
    return '$_temp0';
  }

  @override
  String hotelSummaryRooms(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms',
      one: '1 room',
    );
    return '$_temp0';
  }

  @override
  String hotelSearchGuestCounts(int adults, int children) {
    return '$adults adults · $children children';
  }

  @override
  String hotelGuestDetailedSummary(int adults, int children, int rooms) {
    return '$adults adults · $children children · $rooms rooms';
  }

  @override
  String get hotelDetailStayDateLabel => 'Check-in · Check-out';

  @override
  String get hotelDetailGuestRoomLabel => 'Guests · Rooms';

  @override
  String get hotelDetailAvailableRooms => 'Available rooms';

  @override
  String hotelDetailRemainingRoomsShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms left',
      one: '1 room left',
    );
    return '$_temp0';
  }

  @override
  String hotelDetailMinimumStay(int count) {
    return 'Minimum stay: $count nights';
  }

  @override
  String hotelDetailRoomCapacity(int count) {
    return 'Sleeps $count';
  }

  @override
  String hotelDetailRoomBaseOccupancy(int count) {
    return 'Base $count guests';
  }

  @override
  String hotelDetailRoomArea(Object size) {
    return '$size㎡';
  }

  @override
  String hotelDetailBedrooms(int count) {
    return '$count bedrooms';
  }

  @override
  String hotelDetailBathrooms(int count) {
    return '$count bathrooms';
  }

  @override
  String hotelDetailBedSummary(Object name, int quantity, Object width) {
    return '$name: $quantity beds $width';
  }

  @override
  String get hotelRoomBedUnitDefault => 'bed(s)';

  @override
  String get hotelRoomBedUnitFuton => 'futon(s)';

  @override
  String hotelRoomBedSummary(Object name, int quantity, Object unit) {
    return '$name: $quantity $unit';
  }

  @override
  String hotelRoomBedSummaryWithWidth(Object summary, Object width) {
    return '$summary ($width)';
  }

  @override
  String hotelRoomBedWidth(Object width) {
    return 'width ${width}cm';
  }

  @override
  String get hotelRoomFacilitiesTitle => 'Room facilities';

  @override
  String get hotelRoomDescriptionTitle => 'Room details';

  @override
  String get hotelRoomFacilityGuestRoom => 'Guest room';

  @override
  String get hotelRoomFacilityBathroomAmenities => 'Bathroom amenities';

  @override
  String get hotelRoomFacilitySupplies => 'Supplies';

  @override
  String get hotelRoomFacilityLending => 'Lending items';

  @override
  String get hotelDetailPayableAmount => 'Amount due';

  @override
  String hotelDetailTaxNote(int nights, int rooms) {
    return '$nights days · $rooms rooms';
  }

  @override
  String get hotelDetailBookNow => 'Book now';

  @override
  String get hotelDetailUseStayBenefitBookNow => 'Book with stay benefit';

  @override
  String get hotelMilesTabLabel => 'Book with miles';

  @override
  String get hotelDetailOrdinaryBookNow => 'Regular booking';

  @override
  String hotelStayBenefitStatusAvailable(Object amount) {
    return 'Stay benefit ticket available · Up to ¥$amount';
  }

  @override
  String get hotelStayBenefitStatusChecking =>
      'Checking stay benefit ticket availability';

  @override
  String get hotelStayBenefitStatusInfoUnavailable =>
      'Could not confirm stay benefit ticket availability';

  @override
  String get hotelStayBenefitStatusDateUnavailable =>
      'Stay benefits are not available for the current date';

  @override
  String get hotelStayBenefitStatusOneNightOnly =>
      'Stay benefit tickets support 1 night only';

  @override
  String get hotelStayBenefitStatusOneRoomOnly =>
      'Stay benefit tickets support 1 room only';

  @override
  String get hotelStayBenefitStatusNoTicket =>
      'No available stay benefit ticket';

  @override
  String hotelStayBenefitStatusAmountInsufficient(Object amount) {
    return 'Stay benefit ticket amount is insufficient for this booking · Up to ¥$amount';
  }

  @override
  String get hotelStayBenefitOrdinaryBookingTitle =>
      'Continue as regular booking';

  @override
  String get hotelStayBenefitOrdinaryBookingMessage =>
      'Stay benefit tickets cannot be used with the current conditions. This booking will continue as a regular booking.';

  @override
  String get hotelStayBenefitOrdinaryBookingConfirm =>
      'Continue regular booking';

  @override
  String get hotelStayBenefitTicketConfirmTitle => 'Stay benefit ticket';

  @override
  String get hotelStayBenefitTicketChecking => 'Checking available tickets';

  @override
  String get hotelStayBenefitTicketNotSelected => 'Not selected';

  @override
  String hotelStayBenefitTicketSelected(Object amount, Object ticketNo) {
    return '¥$amount JPY · $ticketNo';
  }

  @override
  String get hotelStayBenefitNoSuitableTicketTitle =>
      'No suitable stay benefit ticket';

  @override
  String get hotelStayBenefitNoSuitableTicketMessage =>
      'There is no stay benefit ticket with an amount greater than this booking. Continue booking?';

  @override
  String get hotelStayBenefitNoSuitableTicketConfirm => 'Continue booking';

  @override
  String get hotelDetailSelectRoomFirst => 'Select a room first';

  @override
  String get hotelAssignOccupancyFailed =>
      'Could not update the room quantity. Please try again.';

  @override
  String get hotelAssignOccupancyDialogTitle => 'Notice';

  @override
  String get hotelAssignOccupancyDialogConfirm => 'Confirm';

  @override
  String hotelDetailExtraGuestCount(int count) {
    return 'Extra guests: $count';
  }

  @override
  String hotelDetailExtraGuestPrice(Object price) {
    return 'Extra fee: $price';
  }

  @override
  String get hotelDetailBookingComingSoon => 'Booking flow will be added later';

  @override
  String get hotelCurrencyCode => 'JPY';

  @override
  String get hotelBookingConfirmTitle => 'Booking confirmation';

  @override
  String get hotelBookingCheckInDate => 'Check-in date';

  @override
  String get hotelBookingCheckOutDate => 'Check-out date';

  @override
  String get hotelBookingOfficialBooking => 'Aparthotel · Room booking';

  @override
  String get hotelBookingSelectedRooms => 'Selected rooms:';

  @override
  String get hotelBookingEditContent => 'Change booking details';

  @override
  String get hotelBookingCouponOff => 'Coupon available';

  @override
  String get hotelBookingCoupons => 'Coupons';

  @override
  String hotelBookingCouponsAvailable(int count) {
    return '$count available';
  }

  @override
  String get hotelBookingNoCoupons => 'None available';

  @override
  String get hotelCouponsTitle => 'Coupons';

  @override
  String hotelCouponsOrdinarySegment(int count) {
    return 'Coupons $count';
  }

  @override
  String hotelFundBenefitTicketsSegment(int count) {
    return 'Stay benefits $count';
  }

  @override
  String get hotelCouponsEmpty => 'No coupons yet';

  @override
  String get hotelFundBenefitTicketsEmpty => 'No stay benefit tickets yet';

  @override
  String get hotelMemberContactsTitle => 'Frequent guests';

  @override
  String get hotelMemberContactsEmpty => 'No frequent guests yet.';

  @override
  String get hotelMemberContactsDefault => 'Default';

  @override
  String get hotelMemberContactsAddAction => 'Add contact';

  @override
  String get hotelMemberContactsEditTitle => 'Edit contact';

  @override
  String get hotelMemberContactsSaveAction => 'Save';

  @override
  String get hotelMemberContactsRequiredMessage =>
      'Please fill in the required fields.';

  @override
  String get hotelMemberContactsSavedMessage => 'Contact saved.';

  @override
  String get hotelMemberContactsSaveFailedMessage =>
      'Could not save the contact.';

  @override
  String get hotelMemberContactsCountryLoading => 'Loading countries/regions';

  @override
  String get hotelMemberContactsDeleteAction => 'Delete';

  @override
  String get hotelMemberContactsDeleteConfirmTitle => 'Delete contact?';

  @override
  String get hotelMemberContactsDeleteConfirmMessage =>
      'Deleted contacts cannot be restored.';

  @override
  String get hotelMemberContactsDeletedMessage => 'Contact deleted.';

  @override
  String get hotelMemberContactsDeleteFailedMessage =>
      'Could not delete the contact.';

  @override
  String get hotelBookingUseSavedContactAction => 'Saved guests';

  @override
  String get hotelCouponsSelectTitle => 'Select coupon';

  @override
  String get hotelCouponsClearSelection => 'Do not use';

  @override
  String hotelCouponsAvailableSegment(int count) {
    return 'Available $count';
  }

  @override
  String hotelCouponsUnavailableSegment(int count) {
    return 'Unavailable $count';
  }

  @override
  String get hotelCouponTypeDiscount => 'Discount';

  @override
  String get hotelCouponTypeVoucher => 'Voucher';

  @override
  String get hotelCouponTypeSpecial => 'Special';

  @override
  String hotelCouponsQuantity(int count) {
    return '$count available';
  }

  @override
  String hotelCouponsValidPeriod(Object begin, Object end) {
    return '$begin - $end';
  }

  @override
  String get hotelCouponSpecialPrimarySuffix => 'day';

  @override
  String get hotelCouponSpecialSecondary => 'night';

  @override
  String get hotelFundBenefitTicketAmountCaption => 'Fund stay benefit';

  @override
  String get hotelFundBenefitTicketNoLabel => 'Ticket no.';

  @override
  String get hotelFundBenefitTicketGrantMethodLabel => 'Grant method';

  @override
  String get hotelFundBenefitTicketGrantDateLabel => 'Granted';

  @override
  String get hotelFundBenefitTicketUsedDateLabel => 'Used';

  @override
  String get hotelFundBenefitTicketOrderLabel => 'Order ID';

  @override
  String get hotelFundBenefitTicketGrantMethodSystem => 'System grant';

  @override
  String get hotelFundBenefitTicketGrantMethodManual => 'Manual grant';

  @override
  String get hotelFundBenefitTicketStatusUnused => 'Unused';

  @override
  String get hotelFundBenefitTicketStatusUsed => 'Used';

  @override
  String get hotelFundBenefitTicketStatusVoided => 'Voided';

  @override
  String get hotelFundBenefitTicketStatusUnknown => 'Unknown';

  @override
  String get hotelBookingPaymentTitle => 'Select payment method';

  @override
  String get hotelBookingCreditCardPay => 'Credit card';

  @override
  String get hotelBookingAccountBalancePay => 'Standby balance';

  @override
  String get hotelBookingAccountBalanceLoading => 'Loading available balance';

  @override
  String hotelBookingAccountBalanceAvailable(num balance) {
    return 'Available balance: $balance JPY';
  }

  @override
  String hotelBookingRegisteredCards(int count) {
    return '$count saved cards';
  }

  @override
  String get hotelBookingAddCreditCard => 'Add credit card';

  @override
  String get hotelBookingAlipay => 'Alipay';

  @override
  String get hotelBookingWechatPay => 'WechatPay';

  @override
  String get hotelBookingBookerInfoTitle => 'Guest booking information';

  @override
  String get hotelBookingRoomGuestInfoTitle => 'Room guest information';

  @override
  String get hotelBookingGuestName => 'Guest name';

  @override
  String get hotelBookingLastName => 'Last name';

  @override
  String get hotelBookingFirstName => 'First name';

  @override
  String get hotelBookingCountryRegion => 'Country/region';

  @override
  String get hotelBookingEmail => 'Email';

  @override
  String get hotelBookingPhoneNumber => 'Phone number';

  @override
  String get hotelBookingAdults => 'Adults';

  @override
  String get hotelBookingChildren => 'Children';

  @override
  String get hotelBookingInvoice => 'Invoice';

  @override
  String get hotelBookingUseGuestName =>
      'Use the booking guest name by default';

  @override
  String get hotelBookingUseBookerInfoForGuest => 'Use booker information';

  @override
  String get hotelBookingInvoiceTitle => 'Invoice title';

  @override
  String get hotelBookingMessageTitle => 'Booking note';

  @override
  String get hotelBookingMessageHint =>
      'Special requests cannot be guaranteed, but we will do our best.';

  @override
  String get hotelBookingConfirmAction => 'Confirm booking';

  @override
  String get hotelBookingRequiredFieldsMissing =>
      'Enter the required booker information.';

  @override
  String get hotelBookingRoomGuestRequiredFieldsMissing =>
      'Enter the required guest information for each room.';

  @override
  String get hotelBookingCreateFailed =>
      'Could not create the pre-order. Please try again later.';

  @override
  String get hotelPaymentComingSoon => 'Payment flow will be added later';

  @override
  String get hotelPaymentPageTitle => 'Payment';

  @override
  String get hotelPaymentOrderIdLabel => 'Order ID';

  @override
  String get hotelPaymentSelectCreditCardTitle => 'Select credit card';

  @override
  String get hotelPaymentSecureTitle => 'Credit card verification';

  @override
  String get hotelPaymentNoCreditCard => 'Please add a credit card first.';

  @override
  String get hotelPaymentCreditCardFailed =>
      'Credit card payment failed. Please try again later.';

  @override
  String get hotelPaymentCreditCardSuccess =>
      'Payment completed. Please check your order.';

  @override
  String get hotelPaymentNativeConfigMissing =>
      'Payment app configuration is missing.';

  @override
  String get hotelPaymentWechatNotInstalled => 'WeChat is not installed.';

  @override
  String get hotelPaymentAlipayNotInstalled => 'Alipay is not installed.';

  @override
  String get hotelPaymentNativePayloadMissing =>
      'Could not start payment. Please try again later.';

  @override
  String get hotelPaymentNativeFailed =>
      'Payment failed. Please try again later.';

  @override
  String get hotelPaymentNativeCancelled => 'Payment was cancelled.';

  @override
  String get hotelPaymentNativeSuccess =>
      'Payment completed. Please check your order.';

  @override
  String get hotelPaymentAccountBalanceInsufficient =>
      'Your standby balance is lower than the payment amount.';

  @override
  String get hotelPaymentAddCreditCardAndPay => 'Add credit card and pay';

  @override
  String get hotelPaymentExitTitle => 'Payment is not complete';

  @override
  String get hotelPaymentExitMessage =>
      'Closing this page may interrupt the current payment process. Do you want to exit?';

  @override
  String get hotelPaymentExitConfirm => 'Exit';

  @override
  String get hotelBookingResultAppBarTitle => 'Booking result';

  @override
  String get hotelBookingResultTitle => 'Your booking is not complete yet';

  @override
  String get hotelBookingResultSuccessTitle => 'Booking confirmed';

  @override
  String get hotelBookingResultOrderNumber => 'Reservation number';

  @override
  String get hotelBookingResultPaymentMethod => 'Payment method';

  @override
  String get hotelBookingResultPaymentAmount => 'Payment amount';

  @override
  String get hotelBookingResultNoticeTitle => 'Please pay within 15 minutes';

  @override
  String get hotelBookingResultNotice =>
      'This page leads from Tanimachikun Travel to the payment information entry page. Press the button below to continue to payment. If payment is not completed within 15 minutes, the order will be cancelled.';

  @override
  String get hotelBookingServiceProviderFooter =>
      'The accommodation booking service is provided by MR.T Travel Co., Ltd.';

  @override
  String get hotelBookingResultBackToOrders => 'Order history';

  @override
  String get hotelBookingResultPay => 'Continue to payment';

  @override
  String get hotelOrdersTitle => 'My orders';

  @override
  String get hotelOrdersFilterAll => 'All';

  @override
  String get hotelOrdersFilterAwaitingPayment => 'Awaiting payment';

  @override
  String get hotelOrdersFilterBooked => 'Booked';

  @override
  String get hotelOrdersFilterCancelled => 'Cancelled';

  @override
  String get hotelOrdersEmpty => 'No orders yet';

  @override
  String get hotelOrdersLoadMore => 'Load more';

  @override
  String get hotelOrdersOrderNoPrefix => 'Order #';

  @override
  String get hotelOrdersAmountLabel => 'Order amount';

  @override
  String get hotelOrdersCheckInLabel => 'Check-in';

  @override
  String get hotelOrdersCheckOutLabel => 'Check-out';

  @override
  String get hotelOrdersRebookAction => 'Book again';

  @override
  String get hotelOrdersCancelAction => 'Cancel';

  @override
  String get hotelOrdersDetailAction => 'Details';

  @override
  String get hotelOrdersRebookComingSoon =>
      'Book-again flow will be added later';

  @override
  String get hotelOrdersCancelComingSoon =>
      'Cancellation will be connected later';

  @override
  String get hotelOrdersCancelSuccess => 'Cancelled successfully.';

  @override
  String get hotelOrdersCancelFailed =>
      'Failed to cancel the order. Please try again later.';

  @override
  String get hotelOrdersDetailComingSoon => 'Order details will be added later';

  @override
  String get hotelOrderDetailTitle => 'Order detail';

  @override
  String get hotelOrderDetailBookingTypeRoom => 'Room booking';

  @override
  String get hotelOrderDetailGuestCountLabel => 'Guests';

  @override
  String get hotelOrderDetailTotalAmount => 'Total amount';

  @override
  String get hotelOrderDetailCheckInGuide => 'Check-in guide';

  @override
  String get hotelOrderDetailNoGuide => 'No check-in guide yet';

  @override
  String get hotelOrderDetailGatePassword => 'Gate password';

  @override
  String get hotelOrderDetailCopy => 'Copy';

  @override
  String get hotelOrderDetailCopied => 'Copied';

  @override
  String get hotelOrderDetailBookerInfo => 'Booker information';

  @override
  String get hotelOrderDetailGuestInfo => 'Guest information';

  @override
  String hotelOrderDetailGuestBadge(Object count) {
    return '$count guests';
  }

  @override
  String get hotelOrderDetailCustomerName => 'Guest name';

  @override
  String get hotelOrderDetailNationality => 'Country/region';

  @override
  String get hotelOrderDetailEmail => 'Email';

  @override
  String get hotelOrderDetailPhone => 'Phone';

  @override
  String get hotelOrderDetailCreatedAt => 'Created at';

  @override
  String get hotelOrderDetailAdult => 'Adult';

  @override
  String get hotelOrderDetailRoomNumber => 'Room no.';

  @override
  String get hotelOrderDetailLocation => 'Location';

  @override
  String get hotelOrderDetailCancelPolicy => 'Cancellation policy';

  @override
  String get hotelOrderDetailPayNow => 'Pay now';

  @override
  String get hotelOrderDetailRefundRequest => 'Request refund';

  @override
  String get hotelOrderDetailNotCheckedIn => 'Not checked in';

  @override
  String get hotelOrderDetailCheckedIn => 'Checked in';

  @override
  String get hotelOrderDetailMoreComingSoon =>
      'More actions will be added later';

  @override
  String get hotelOrderDetailMoreMenuTitle => 'More actions';

  @override
  String get hotelOrderDetailPaymentComingSoon =>
      'Payment flow will be added later';

  @override
  String get hotelOrderDetailRefundComingSoon =>
      'Refund flow will be added later';

  @override
  String get hotelOrderDetailPaymentInfo => 'Order payment information';

  @override
  String get hotelOrderDetailOrderTime => 'Order time';

  @override
  String get hotelOrderDetailOrderStatus => 'Order status';

  @override
  String get hotelOrderDetailCouponDiscount => 'Discount amount';

  @override
  String get hotelOrderDetailCouponUnused => 'No coupon used';

  @override
  String hotelOrderDetailStayBenefitDiscount(Object amount, Object ticketNo) {
    return 'Stay benefit · $amount ($ticketNo)';
  }

  @override
  String get hotelOrderDetailPaidAmount => 'Payment amount';

  @override
  String get hotelOrderDetailPaymentStatus => 'Payment status';

  @override
  String get hotelOrderDetailReceiptTitle => 'Receipt';

  @override
  String get hotelOrderInvoiceReceiptTitleLabel => 'Receipt recipient';

  @override
  String get hotelOrderInvoiceEmailLabel => 'Enter an email address';

  @override
  String get hotelOrderInvoiceDownloadAction => 'Download';

  @override
  String get hotelOrderInvoiceValidationMessage =>
      'Enter a receipt recipient and email address.';

  @override
  String get hotelOrderInvoiceRequested => 'Receipt request submitted.';

  @override
  String get hotelOrderInvoiceFailed =>
      'Failed to download the receipt. Please try again later.';

  @override
  String get hotelOrderDetailBookingComment => 'Booking message';

  @override
  String get hotelOrderDetailRoomGuestCount => 'Room guests';

  @override
  String get hotelPaymentStatusNotPaid => 'Payment pending';

  @override
  String get hotelPaymentStatusInvalidPaid => 'Invalid payment';

  @override
  String get hotelPaymentStatusPartialPay => 'Partial payment';

  @override
  String get hotelPaymentStatusPaid => 'Payment completed';

  @override
  String get hotelPaymentStatusOverpaid => 'Overpaid';

  @override
  String get hotelPaymentStatusNotRefunded => 'Not refunded';

  @override
  String get hotelPaymentStatusRefunding => 'Refund in progress';

  @override
  String get hotelPaymentStatusPartialRefunded => 'Partial refund in progress';

  @override
  String get hotelPaymentStatusRefunded => 'Refund completed';

  @override
  String get hotelDetailNoRooms => 'No available rooms';

  @override
  String get hotelDetailFacilities => 'Facilities';

  @override
  String get hotelFeatureDetailsLink => 'Details';

  @override
  String get hotelDetailDescription => 'Property details';

  @override
  String get hotelDetailSurrounding => 'Surroundings';

  @override
  String get hotelDetailTravel => 'Access';

  @override
  String get hotelDetailCheckInGuide => 'Check-in guide';

  @override
  String get hotelDetailPolicy => 'House rules';

  @override
  String get hotelDetailRefundPolicy => 'Cancellation policy';

  @override
  String get hotelDetailCheckInTime => 'Check-in/out time';

  @override
  String hotelDetailCheckInAfter(Object time) {
    return 'Check in after $time';
  }

  @override
  String hotelDetailCheckOutBefore(Object time) {
    return 'Check out before $time';
  }

  @override
  String get hotelDetailContact => 'Contact phone';

  @override
  String get hotelDetailShowMoreAction => 'Show more';

  @override
  String get hotelDetailAddress => 'Location';

  @override
  String get hotelMapAppPickerTitle => 'Please select';

  @override
  String get hotelMapAppNotInstalled => 'This app is not installed.';

  @override
  String hotelDetailPerStay(int nights) {
    return ' / $nights nights';
  }

  @override
  String hotelDetailDiscount(Object discount) {
    return '$discount% OFF';
  }

  @override
  String hotelDiscountBadgeValue(Object discount) {
    return '$discount%OFF';
  }

  @override
  String get hotelDiscountDetailTitle => 'Discount details';

  @override
  String get hotelDiscountDetailOriginalPrice => 'Original price';

  @override
  String get hotelDiscountDetailDiscount => 'Discount';

  @override
  String get hotelDiscountDetailFinalPrice => 'Discounted price';

  @override
  String get hotelDiscountDetailBookAction => 'Book';

  @override
  String get hotelDiscountDetailLoadFailed =>
      'Could not load discount details.';

  @override
  String hotelResultsCount(int count) {
    return '$count stays';
  }

  @override
  String get hotelUnnamedProperty => 'Hotel';

  @override
  String get hotelUnavailable => 'Unavailable';

  @override
  String get hotelPriceAsk => 'Price on request';

  @override
  String get hotelPricePerNight => ' from / night';

  @override
  String hotelCardMeta(Object location, int count) {
    return '$location · Up to $count guests';
  }

  @override
  String hotelRemainingRooms(int count) {
    return '$count rooms left';
  }

  @override
  String hotelRemainingRoomsFew(int count) {
    return 'Only $count rooms left';
  }

  @override
  String get hotelRemainingRoomsMany => '4+ rooms left';

  @override
  String hotelRemainingBuildingsFew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buildings left',
      one: '1 building left',
    );
    return '$_temp0';
  }

  @override
  String get hotelRemainingBuildingsMany => '4+ buildings left';

  @override
  String get hotelBuildingTypeApartment => 'Apartment';

  @override
  String get hotelBuildingTypeMachiya => 'Machiya';

  @override
  String get hotelBuildingTypeTownhouse => 'Townhouse';

  @override
  String get hotelNoRooms => 'No vacancy';

  @override
  String get hotelRefreshFailed =>
      'Unable to refresh. Showing the previous results.';

  @override
  String get hotelLoadFailed => 'Unable to load hotels.';

  @override
  String get hotelEmptyResults => 'No hotels match the current search.';

  @override
  String get discussionTabHeadline => 'Investment Discussion Board (Framework)';

  @override
  String get discussionTabSubtitle =>
      'Interactive message-board area for replies, likes, pinning, and moderation.';

  @override
  String get discussionTabReplyAction => 'Reply';

  @override
  String get kizunarkSubtitle => 'Investor community';

  @override
  String get kizunarkInvestorOnlyNotice =>
      'Only verified investors can post & comment';

  @override
  String get kizunarkComposePlaceholder => 'Share your investment thoughts...';

  @override
  String get kizunarkAssociateFundAction => 'Link Fund';

  @override
  String get kizunarkAssociateFundSheetTitle => 'Select a Fund to Link';

  @override
  String get kizunarkAssociateFundEmpty =>
      'No active funds are available to link.';

  @override
  String get kizunarkPostAction => 'Post';

  @override
  String get kizunarkReplyPlaceholder => 'Write a comment...';

  @override
  String get kizunarkReplySendAction => 'Send';

  @override
  String get kizunarkJustNow => 'Just now';

  @override
  String kizunarkTimeMinutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String kizunarkTimeHoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String get kizunarkFallbackDisplayName => 'Investor**';

  @override
  String get kizunarkFallbackHandle => 'usr***@';

  @override
  String get kizunarkInvestorBadge => 'Investor';

  @override
  String get kizunarkPostSuccessNotice => 'Post submitted.';

  @override
  String get kizunarkReplySuccessNotice => 'Comment sent.';

  @override
  String get kizunarkSendFailedDialogTitle => 'Send failed';

  @override
  String get kizunarkSendFailedDraftSavedMessage =>
      'Sending failed. It has been saved to drafts.';

  @override
  String get kizunarkSendFailedRetryAction => 'Send again';

  @override
  String kizunarkSendingQueueTitle(int count) {
    return 'Sending $count posts...';
  }

  @override
  String get kizunarkDeleteAction => 'Delete';

  @override
  String get kizunarkDeleteConfirmTitle => 'Delete this comment?';

  @override
  String get kizunarkDeleteConfirmBody => 'This action cannot be undone.';

  @override
  String get kizunarkDeleteCancelAction => 'Cancel';

  @override
  String get kizunarkDeleteConfirmAction => 'Delete';

  @override
  String get kizunarkDeleteSuccessNotice => 'Comment deleted.';

  @override
  String get kizunarkDeleteFailedNotice => 'Failed to delete comment.';

  @override
  String get kizunarkCopyAction => 'Copy';

  @override
  String get kizunarkCopySuccessNotice => 'Message copied.';

  @override
  String get kizunarkMenuCancelAction => 'Cancel';

  @override
  String get kizunarkLoginRequiredToPost =>
      'Please sign in to post and comment.';

  @override
  String get kizunarkGuestLoginPrompt =>
      'Sign in or create an account to comment.';

  @override
  String get kizunarkEmptyState => 'No posts yet. Start the first discussion.';

  @override
  String get kizunarkEntryTitle => 'Share an investment topic';

  @override
  String get kizunarkEntrySubtitle => 'Attach related funds and photos';

  @override
  String get kizunarkComposeSheetTitle => 'Create post';

  @override
  String get kizunarkComposeCloseAction => 'Cancel';

  @override
  String get kizunarkComposeAuthorLabel => 'Your investment topic';

  @override
  String get kizunarkComposeDraftAction => 'Drafts';

  @override
  String get kizunarkComposeDeleteDraftAction => 'Delete';

  @override
  String get kizunarkComposeSaveDraftAction => 'Save draft';

  @override
  String get kizunarkDraftListTitle => 'Drafts';

  @override
  String get kizunarkDraftEmptyState => 'No drafts yet.';

  @override
  String get kizunarkDraftLoadError => 'Failed to load drafts.';

  @override
  String get kizunarkDraftDeleteAction => 'Delete';

  @override
  String get kizunarkDraftDeleteConfirmTitle => 'Delete draft?';

  @override
  String get kizunarkDraftDeleteConfirmBody =>
      'This draft cannot be restored after deletion.';

  @override
  String get kizunarkDraftImageOnlyLabel => 'Image draft';

  @override
  String get kizunarkDraftPostTypeLabel => 'Post';

  @override
  String get kizunarkDraftReplyTypeLabel => 'Reply';

  @override
  String get kizunarkDraftThreadUnavailableNotice =>
      'The original message cannot be opened right now. Please refresh and try again.';

  @override
  String get kizunarkComposeAudienceEveryone => 'Everyone';

  @override
  String get kizunarkComposeReplyPermissionEveryone => 'Everyone can reply';

  @override
  String get kizunarkAddImageAction => 'Add image';

  @override
  String kizunarkImageCounter(int count) {
    return '$count / 4';
  }

  @override
  String get kizunarkReplySheetTitle => 'Create reply';

  @override
  String kizunarkReplyAuthorLabel(String name) {
    return 'Replying to $name';
  }

  @override
  String get kizunarkReplyTargetLabel => 'Replying to';

  @override
  String kizunarkRepliesTitle(int count) {
    return '$count replies';
  }

  @override
  String get kizunarkRepliesSectionTitle => 'Replies';

  @override
  String get kizunarkWriteReplyAction => 'Write a reply';

  @override
  String get investmentTabHeadline => 'Investment Module (Framework)';

  @override
  String get investmentTabSubtitle =>
      'Products, portfolio, subscriptions/redemptions, and statements will be added here.';

  @override
  String get investmentTabPortfolioLabel => 'Holdings';

  @override
  String get investmentTabWatchlistLabel => 'Watchlist';

  @override
  String get profileTabHeadline => 'Profile Center (Framework)';

  @override
  String get profileTabSubtitle =>
      'Manage account details, profile intake, preferences, and member status.';

  @override
  String get settingsTabHeadline => 'Settings';

  @override
  String get settingsTabSubtitle =>
      'Account, security, legal documents, and preference settings will be integrated here.';

  @override
  String get homeMenuNews => 'NEWS / JOURNAL';

  @override
  String get homeMenuAbout => 'About us';

  @override
  String get homeMenuRegister => 'Sign up';

  @override
  String get homeMenuJapanese => 'JP';

  @override
  String get homeMenuEnglish => 'EN';

  @override
  String get menuTitle => 'Menu';

  @override
  String get menuSectionAccount => 'Account';

  @override
  String get menuSectionSecurity => 'Security';

  @override
  String get menuSectionDocsTax => 'Documents & Tax';

  @override
  String get menuSectionPreferences => 'Preferences';

  @override
  String get menuSectionSupport => 'Support';

  @override
  String get menuItemTheme => 'Theme';

  @override
  String get menuItemEditProfile => 'Member profile';

  @override
  String get memberProfileBankAccounts => 'Withdrawal accounts';

  @override
  String get memberProfileOverviewTitle => 'Member Profile';

  @override
  String get memberProfileOverviewStatusEmailUnbound => 'Email not linked';

  @override
  String get memberProfileOverviewStatusIncomplete => 'Incomplete';

  @override
  String get memberProfileOverviewStatusUnverified => 'Not verified';

  @override
  String get memberProfileOverviewStatusPending => 'Pending review';

  @override
  String get memberProfileOverviewStatusFailed => 'Verification failed';

  @override
  String get memberProfileOverviewStatusVerified => 'Verified';

  @override
  String get memberProfileOverviewUnverifiedTitle =>
      'Complete identity verification now (about 3 min)';

  @override
  String get memberProfileOverviewUnverifiedMessage =>
      'After identity verification, you can start investing with ¥3,000 in investment credit.';

  @override
  String get memberProfileOverviewFailedTitle => 'Verification failed';

  @override
  String get memberProfileOverviewFailedMessage =>
      'Restart the member profile intake flow to verify again.';

  @override
  String get memberProfileOverviewStartIntakeAction => 'Go to profile intake';

  @override
  String get commonEditText => 'Edit';

  @override
  String get commonReplaceText => 'Change';

  @override
  String get menuItemBankSettings => 'Withdrawal Account Management';

  @override
  String get menuItemCreditCardSettings => 'Credit Card Management';

  @override
  String get creditCardListTitle => 'Credit Card Management';

  @override
  String get creditCardManagementSubtitle =>
      'Manage credit cards used to pay for hotel reservations';

  @override
  String get creditCardSettingsTitle => 'Add credit card';

  @override
  String get creditCardAddAction => 'Add credit card';

  @override
  String get creditCardRegisteredSectionTitle => 'Registered cards';

  @override
  String get creditCardAddSectionTitle => 'Card information';

  @override
  String get creditCardNoRegistered => 'No registered credit cards.';

  @override
  String get creditCardMaskedCardFallback => 'Card information';

  @override
  String get creditCardDefaultChip => 'Default';

  @override
  String get creditCardNumberLabel => 'Card number';

  @override
  String get creditCardHolderLabel => 'Card holder';

  @override
  String get creditCardExpiryLabel => 'Expiry date';

  @override
  String get creditCardMonthHint => 'Month';

  @override
  String get creditCardYearHint => 'Year';

  @override
  String get creditCardCvvLabel => 'CVV';

  @override
  String get creditCardBankContactHint =>
      'Enter the email address or phone number registered with your bank.';

  @override
  String get creditCardBankEmailLabel => 'Bank registered email';

  @override
  String get creditCardIntlCodeLabel => 'Country code';

  @override
  String get creditCardMobileLabel => 'Bank registered mobile phone';

  @override
  String get creditCardDefaultPaymentLabel =>
      'Use as the default payment card for future orders.';

  @override
  String get creditCardBackAction => 'Back';

  @override
  String get creditCardSaveAction => 'Save card information';

  @override
  String get creditCardSaved => 'Card information saved.';

  @override
  String get creditCardDeleteAction => 'Delete';

  @override
  String get creditCardDeleteConfirmTitle => 'Delete credit card?';

  @override
  String get creditCardDeleteConfirmBody =>
      'This card will be removed from your saved payment methods.';

  @override
  String get creditCardDeleted => 'Card information deleted.';

  @override
  String get creditCardDeleteFailed => 'Failed to delete card information.';

  @override
  String get creditCardValidationRequired =>
      'Enter card information and a contact method.';

  @override
  String get creditCardTokenKeyMissing =>
      'Card verification key is not configured.';

  @override
  String get creditCardTokenFailed => 'Could not verify card information.';

  @override
  String get creditCardPreviewCardHolder => 'Card Holder';

  @override
  String get creditCardPreviewFullName => 'FULL NAME';

  @override
  String get creditCardPreviewExpires => 'Expires';

  @override
  String get creditCardPreviewUnknown => 'Unknown';

  @override
  String get menuItemChangePassword => 'Change password';

  @override
  String get menuItemTwoFactor => 'Two-factor authentication';

  @override
  String get settingsTwoFactorDescription =>
      'Manage email and phone verification.';

  @override
  String get settingsEmailVerificationTitle => 'Email verification';

  @override
  String get settingsPhoneVerificationTitle => 'Phone verification';

  @override
  String get settingsFaceVerificationTitle => 'Face verification';

  @override
  String get settingsVerificationStatusVerified => 'Verified';

  @override
  String get settingsVerificationStatusUnverified => 'Not verified';

  @override
  String get settingsVerificationEmailLabel => 'Verified email';

  @override
  String get settingsVerificationPhoneLabel => 'Verified number';

  @override
  String get settingsVerificationLastUpdatedLabel => 'Last verified';

  @override
  String get settingsEmailVerificationDescription =>
      'Send a verification code to your current email address and update the email verification status.';

  @override
  String get settingsCurrentEmailLabel => 'Current email address';

  @override
  String get settingsEmailUnavailable => 'No email address registered.';

  @override
  String get settingsEmailVerificationInputDescription =>
      'Enter the email address to use for verification and send a verification code.';

  @override
  String get settingsEmailAutoFillHint =>
      'Enter the verification code from the email to complete verification.';

  @override
  String get settingsEmailVerifyAction => 'Verify email address';

  @override
  String get settingsEmailCodeRequired => 'Enter the verification code first.';

  @override
  String get settingsEmailCodeSent => 'Verification code sent.';

  @override
  String get settingsEmailVerificationSuccess =>
      'Email verification completed.';

  @override
  String get settingsEmailVerifiedReadonlyDescription =>
      'A verified email address cannot be changed from this screen.';

  @override
  String get settingsPhoneVerificationDescription =>
      'Send a one-time code to your registered phone number and update verification status on this device.';

  @override
  String get settingsCurrentPhoneLabel => 'Current phone number';

  @override
  String get settingsPhoneUnavailable => 'No phone number registered.';

  @override
  String get settingsPhoneVerificationPhoneMissing =>
      'Register a phone number in your member profile first.';

  @override
  String get settingsPhoneVerificationInputDescription =>
      'Enter the phone number to use for verification and send a one-time code.';

  @override
  String get settingsPhoneAutoFillHint =>
      'On supported devices, the SMS verification code can appear as an autofill suggestion.';

  @override
  String get settingsPhoneVerifyAction => 'Verify phone number';

  @override
  String get settingsPhoneCodeRequired => 'Enter the verification code first.';

  @override
  String get settingsPhoneCodeSent => 'Verification code sent.';

  @override
  String get settingsPhoneVerificationSuccess =>
      'Phone verification completed.';

  @override
  String get settingsFaceVerificationDescription =>
      'Enable face verification on this device as a security measure. After setup, it will be used to confirm your identity for sensitive actions.';

  @override
  String get settingsFaceVerificationUploadTitle => 'Upload a selfie';

  @override
  String get settingsFaceVerificationUploadDescription =>
      'Upload a selfie for identity verification and face verification will start automatically. You can also retry it manually.';

  @override
  String get settingsFaceVerificationSelfieTitle =>
      'Selfie for identity verification';

  @override
  String get settingsFaceVerificationSelfieDescription =>
      'Face the camera directly and make sure your full face is clearly visible.';

  @override
  String get settingsFaceVerificationReverifyAction => 'Verify again';

  @override
  String get menuItemAnnualReport => 'Annual transaction report';

  @override
  String get menuItemContractList => 'Contract document list';

  @override
  String get menuItemMyNumber => 'My Number management';

  @override
  String get menuItemLanguage => 'Language';

  @override
  String get settingsFontSizeTitle => 'Font size';

  @override
  String get settingsFontSizeNormal => 'Normal';

  @override
  String get settingsFontSizeLarge => 'Large';

  @override
  String get menuThemeSystem => 'Follow system';

  @override
  String get menuThemeLight => 'Light';

  @override
  String get menuThemeDark => 'Dark';

  @override
  String get menuItemFaqHelp => 'FAQ / Help';

  @override
  String get menuItemChatSupport => 'Chat support';

  @override
  String get menuItemContactUs => 'Contact us';

  @override
  String get menuItemOperatingCompany => 'About the operator';

  @override
  String get settingsContactTitle => 'Contact us';

  @override
  String get settingsContactDescription =>
      'If you have any questions or feedback, please feel free to contact us using the form below.';

  @override
  String get settingsContactNameLabel => 'Full name';

  @override
  String get settingsContactKanaLabel => 'Phonetic name';

  @override
  String get settingsContactKanaFamilySegment => 'SEI';

  @override
  String get settingsContactKanaGivenSegment => 'MEI';

  @override
  String get settingsContactEmailLabel => 'Email address';

  @override
  String get settingsContactEmailHint => 'example@mail.com';

  @override
  String get settingsContactCategoryLabel => 'Inquiry category';

  @override
  String get settingsContactCategoryPlaceholder => 'Please select';

  @override
  String get settingsContactCategoryInvestment => 'About investment';

  @override
  String get settingsContactCategoryAccount => 'About account or login';

  @override
  String get settingsContactCategoryWallet =>
      'About distributions or deposits and withdrawals';

  @override
  String get settingsContactCategoryEkyc =>
      'About identity verification (eKYC)';

  @override
  String get settingsContactCategoryOther => 'Other';

  @override
  String get settingsContactMessageLabel => 'Message';

  @override
  String get settingsContactMessageHint => 'Please enter your inquiry';

  @override
  String get settingsContactConfirmAction => 'Confirm';

  @override
  String get settingsContactConfirmTitle => 'Confirm inquiry details';

  @override
  String get settingsContactSubmitAction => 'Send';

  @override
  String get settingsContactSubmitSuccess => 'Your inquiry has been received.';

  @override
  String get settingsContactSuccessTitle => 'Your inquiry has been\nreceived';

  @override
  String get settingsContactSuccessBody =>
      'Thank you for contacting us.\nWe have sent a confirmation email. Please check your inbox.\nAfter reviewing your inquiry, we will generally reply within three business days.';

  @override
  String get settingsContactSuccessBackAction => 'Back to top page';

  @override
  String get settingsContactPhoneSectionTitle => 'Phone inquiries';

  @override
  String get settingsContactPhoneHours =>
      'Business hours: Weekdays 10:00–18:00 (excluding weekends and holidays)';

  @override
  String get settingsContactCallFailed => 'Could not open the phone app.';

  @override
  String get settingsCompanyMailFailed => 'Could not open the mail app.';

  @override
  String get settingsContactValidationName =>
      'Please enter your family name and given name.';

  @override
  String get settingsContactValidationKana =>
      'Please enter your phonetic name.';

  @override
  String get settingsContactValidationEmail =>
      'Please enter a valid email address.';

  @override
  String get settingsContactValidationCategory =>
      'Please select an inquiry category.';

  @override
  String get settingsContactValidationMessage => 'Please enter your message.';

  @override
  String get settingsOperatingCompanyTitle => 'Operating company';

  @override
  String get settingsContractListDescription =>
      'Review contract documents and reports for your invested projects.';

  @override
  String get settingsContractListEmptyState =>
      'No contract documents available.';

  @override
  String settingsContractListPdfCount(Object count) {
    return '$count PDFs';
  }

  @override
  String settingsContractListDocumentTypeCount(Object count) {
    return '$count document types';
  }

  @override
  String get settingsContractListLatestUpdatedLabel => 'Last updated';

  @override
  String get settingsContractListPendingLabel => 'PDF pending';

  @override
  String get settingsContractDetailTitle => 'Contract documents';

  @override
  String get settingsContractDetailRelatedFilesTitle => 'Related PDFs';

  @override
  String get settingsContractDetailMissingProject =>
      'Contract document details could not be found.';

  @override
  String get settingsContractProjectFilesTitle => 'Project documents';

  @override
  String get settingsContractApplicationFilesTitle => 'Application documents';

  @override
  String settingsContractApplicationStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      's0': 'Application submitted',
      's1': 'Purchase declined',
      's2': 'Approved, awaiting payment confirmation',
      's3': 'Payment confirmed',
      's4': 'Expired',
      's5': 'Withdrawn by applicant',
      'other': 'Unknown status',
    });
    return '$_temp0';
  }

  @override
  String get settingsContractDetailNoPdfAvailable =>
      'There are no PDFs available yet.';

  @override
  String get settingsCompanyTradeNameLabel => 'Trade name';

  @override
  String get settingsCompanyLicenseNumberLabel => 'License number';

  @override
  String get settingsCompanyLicenseTypeLabel => 'License type';

  @override
  String get settingsCompanyRepresentativeLabel => 'Representative';

  @override
  String get settingsCompanyHeadOfficeLabel => 'Head office';

  @override
  String get settingsCompanyTelLabel => 'TEL';

  @override
  String get settingsCompanyEmailLabel => 'Email';

  @override
  String get settingsCompanyEstablishedLabel => 'Established';

  @override
  String get settingsCompanyBusinessLabel => 'Main business';

  @override
  String get settingsCompanyManagerLabel => 'Business manager';

  @override
  String get settingsCompanyRelatedLinksTitle => 'Related links';

  @override
  String get settingsCompanyLinkMileageTerms =>
      'Terms of Use for Host Benefits and Host Miles Services';

  @override
  String get settingsCompanyLinkTerms => 'Terms of use';

  @override
  String get settingsCompanyLinkPrivacy => 'Privacy policy';

  @override
  String get settingsCompanyLinkSolicitation => 'Solicitation policy';

  @override
  String get settingsCompanyLinkAntiSocial => 'Anti-social forces policy';

  @override
  String get menuVersionFootnote =>
      'StellaVia v1.0.0 · Real Estate Specified Joint Enterprise License No. XXX';

  @override
  String get menuDeleteAccountAction => 'Delete account';

  @override
  String get settingsDeleteAccountSupportTitle => 'Delete account';

  @override
  String get settingsDeleteAccountSupportMessage =>
      'To request account deletion, send us a message using the contact form.';

  @override
  String get menuDeleteAccountConfirmTitle => 'Delete account?';

  @override
  String get menuDeleteAccountConfirmBody =>
      'This action cannot be undone. The actual account deletion flow will be connected later.';

  @override
  String get menuDeleteAccountComingSoon =>
      'Account deletion flow will be connected in a later implementation.';

  @override
  String menuFeatureComingSoon(Object feature) {
    return '$feature will be connected in a later implementation.';
  }

  @override
  String get settingsLogoutConfirmTitle => 'Log out?';

  @override
  String get settingsLogoutConfirmBody =>
      'You will need to sign in again to continue using this account.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsLotteryTitle => 'Lottery result';

  @override
  String get notificationsLotterySubtitle =>
      'After API integration, lottery and deposit notifications will appear here.';

  @override
  String get notificationsSystemTitle => 'System notices';

  @override
  String get notificationsSystemSubtitle =>
      'Maintenance, statements, and legal updates.';

  @override
  String get notificationsTabImportant => 'Important';

  @override
  String get notificationsTabGeneral => 'Updates';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String get notificationsNewsPushLabel => 'Receive news notifications';

  @override
  String notificationsMarkAllReadDone(int count) {
    return 'Marked $count items as read.';
  }

  @override
  String get notificationsAllReadAlreadyDone => 'No unread notifications.';

  @override
  String get notificationsEmptyImportant => 'No important notifications.';

  @override
  String get notificationsEmptyGeneral => 'No notifications.';

  @override
  String get notificationsEmptyGuest => 'Sign in to view notifications.';

  @override
  String get notificationsLoginRequired => 'Sign in required.';

  @override
  String get notificationsDetailNoContent => 'No details available.';

  @override
  String get notificationsDetailClose => 'Close';

  @override
  String get homeLogout => 'Sign out';

  @override
  String get uiErrorRequestFailed => 'Request failed. Please try again later.';

  @override
  String get uiErrorNetworkUnavailable =>
      'Network connection error. Please try again later.';

  @override
  String get uiErrorNetworkAccessDenied =>
      'Unable to access the network. Check your connection or system settings.';

  @override
  String get uiErrorAuthExpired => 'Session expired. Please sign in again.';

  @override
  String get uiErrorForbidden =>
      'You do not have permission to access this resource.';

  @override
  String get uiErrorServerUnavailable =>
      'Service is temporarily unavailable. Please try again later.';

  @override
  String get languageFollowSystem => 'Follow system';

  @override
  String get languageChinese => 'Simplified Chinese';

  @override
  String get languageTraditionalChinese => 'Traditional Chinese';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageJapanese => 'Japanese';

  @override
  String get fundDetailEstimatedYieldAnnualLabel =>
      'Estimated yield (annualized)';

  @override
  String get fundDetailYieldDisclaimer => '※ Estimated, not guaranteed';

  @override
  String get fundDetailKeyFactsTitle => 'Key facts';

  @override
  String get fundDetailScheduleTitle => 'Offering & Operation Schedule';

  @override
  String get fundDetailTargetAmountLabel => 'Target amount';

  @override
  String get fundDetailInvestmentUnitLabel => 'Investment unit';

  @override
  String get fundDetailMaximumInvestmentPerPersonLabel =>
      'Maximum per investor';

  @override
  String get fundDetailFundTotalLabel => 'Fund size';

  @override
  String get fundDetailOfferCategoryLabel => 'Offering category';

  @override
  String get fundDetailRemainingDaysLabel => 'Days remaining';

  @override
  String get fundDetailMinimumInvestmentLabel => 'Minimum investment';

  @override
  String get fundDetailDividendLabel => 'Distribution';

  @override
  String get fundDetailDistributionDateLabel => 'Distribution Date';

  @override
  String get fundDetailLotteryDateLabel => 'Lottery date';

  @override
  String get fundDetailOfferingTargetsLabel => 'Offering targets';

  @override
  String get fundDetailPreferredStructureTitle => 'Senior/Junior Structure';

  @override
  String get fundDetailSeniorInvestmentLabel => 'Preferred';

  @override
  String get fundDetailJuniorInvestmentLabel => 'Subordinated';

  @override
  String get fundDetailPropertyInfoTitle => 'Property details';

  @override
  String get fundDetailLocationLabel => 'Location';

  @override
  String get fundDetailPropertyTypeLabel => 'Property type';

  @override
  String get fundDetailStructureLabel => 'Structure';

  @override
  String get fundDetailBuiltYearLabel => 'Built';

  @override
  String get fundDetailCoolingOffLabel => 'Cooling-off';

  @override
  String get fundDetailCoolingOffDefault =>
      '8 days from the day after document delivery';

  @override
  String get fundDetailMapClose => 'Close';

  @override
  String get fundDetailMapDestination => 'Destination';

  @override
  String get fundDetailMapCurrentLocation => 'Current';

  @override
  String get fundDetailMapDirections => 'Route';

  @override
  String get fundDetailMapOpenMapApp => 'Open maps app';

  @override
  String get fundDetailMapCancel => 'Cancel';

  @override
  String get fundDetailMapPermissionDenied =>
      'Location permission is not granted.';

  @override
  String get fundDetailMapUnavailable => 'Unable to load map data.';

  @override
  String get fundDetailContractOverviewTitle => 'Contract Summary';

  @override
  String get fundDetailContractTypeLabel => 'Contract type';

  @override
  String get fundDetailContractTypeValue => 'Silent partnership';

  @override
  String get fundDetailTargetPropertyTypeLabel => 'Target real estate type';

  @override
  String get fundDetailAppraisalValueLabel => 'Appraisal value';

  @override
  String get fundDetailAcquisitionPriceLabel => 'Planned acquisition price';

  @override
  String get fundDetailOfferPeriodLabel => 'Offering period';

  @override
  String get fundDetailOperationStartLabel => 'Planned start date';

  @override
  String get fundDetailOperationEndLabel => 'Planned end date';

  @override
  String get fundDetailOperatorInfoTitle => 'Operator information';

  @override
  String get fundDetailOperatorCompanyLabel => 'Operator';

  @override
  String get fundDetailPermitNumberLabel => 'License number';

  @override
  String get fundDetailRepresentativeLabel => 'Representative';

  @override
  String get fundDetailCompanyAddressLabel => 'Address';

  @override
  String get fundDetailOperatorCapitalLabel => 'Capital';

  @override
  String get fundDetailOperatorEstablishedLabel => 'Established';

  @override
  String get fundDetailOperatorBusinessStartLabel => 'Business start filing';

  @override
  String get fundDetailDocumentsTitle => 'Related documents';

  @override
  String get fundDetailDocumentReady => 'Tap to review';

  @override
  String fundDetailDocumentMultipleReady(int count) {
    return '$count PDF files';
  }

  @override
  String get fundDetailDocumentSelectTitle => 'Select document';

  @override
  String fundDetailDocumentPickerItem(int index) {
    return 'Document $index';
  }

  @override
  String get fundDetailDocumentUnavailable => 'Document URL not available';

  @override
  String get fundDetailPropertyPreviewBadge => 'Property preview';

  @override
  String get fundDetailCommentsTitle => 'Investor voices (KIZUNARK)';

  @override
  String get fundDetailCommentsPlaceholder =>
      'Comments are intentionally left empty for now. UI integration will be added later.';

  @override
  String get fundDetailCommentsPreviewAvatar => 'S';

  @override
  String get fundDetailCommentsPreviewUser => 'Sato**';

  @override
  String get fundDetailCommentsPreviewTime => '2h ago';

  @override
  String get fundDetailCommentsPreviewBody =>
      'The Hakuba project looks solid with steady resort demand. The planned return range of 1.5%–14.6% is wide, but upside could be meaningful depending on the sale.';

  @override
  String get fundDetailCommentsPreviewReplyCount => '3';

  @override
  String get fundDetailCommentsMoreAction => 'View more in KIZUNARK';

  @override
  String get fundDetailFinancialStatusAction =>
      'View operator financial status →';

  @override
  String get fundDetailFinancialStatusToast =>
      'The financial status page will be connected in a later implementation.';

  @override
  String get fundDetailInvestAction => 'Invest';

  @override
  String get fundDetailDemoAction => 'Demo investment';

  @override
  String get fundDetailWaitNotice => 'Please wait until the offering opens.';

  @override
  String fundDetailWaitUntil(String start) {
    return 'Please wait until the offering opens.\nOpening time: $start';
  }

  @override
  String get fundDetailUnavailableAction => 'Unavailable now';

  @override
  String get fundDetailApplyComingSoonToast =>
      'The application flow will be connected in the next implementation.';

  @override
  String get fundApplyPreviewHint =>
      'Preview with sample data. No investment application will be sent.';

  @override
  String get fundApplyTitle => 'Investment application';

  @override
  String get fundApplyDocs => 'Documents';

  @override
  String get fundApplyUnits => 'Units';

  @override
  String get fundApplyReview => 'Review';

  @override
  String get fundApplyDone => 'Done';

  @override
  String get fundApplyReadTitle => 'Review the documents';

  @override
  String get fundApplyReadBody =>
      'Read each document and confirm it before agreeing below.';

  @override
  String get fundApplyRead => 'Reviewed';

  @override
  String get fundApplyUnread => 'Unread';

  @override
  String get fundApplyReviewed => 'I have reviewed this document';

  @override
  String get fundApplyRisk => 'Key risks';

  @override
  String get fundApplyRiskBody =>
      'You may lose principal. Property market conditions can affect returns. Selling before maturity requires a buyer.';

  @override
  String get fundApplyRiskConsent => 'I understand and accept the risks above.';

  @override
  String get fundApplyAgree => 'I understand and agree to the documents above.';

  @override
  String get fundApplyToUnits => 'Next: Enter units';

  @override
  String get fundApplyToReview => 'Review application';

  @override
  String fundApplyEstimate(String period) {
    return 'Estimate for $period';
  }

  @override
  String get fundApplyEstimateNote =>
      'Estimates only. Returns are not guaranteed and you may lose principal. Miles cannot be exchanged for cash and are not equivalent to yen.';

  @override
  String get fundApplyReviewTitle => 'Review application';

  @override
  String get fundApplyAmount => 'Application amount';

  @override
  String get fundApplyFirstCome => 'First come, first served';

  @override
  String get fundApplyDue => 'By the deadline in your selection notice';

  @override
  String get fundApplyFirstDue => 'By the specified deadline';

  @override
  String get fundApplyNote =>
      'Check your email and app notifications for the result. You may lose principal.';

  @override
  String get fundApplySubmit => 'Submit application';

  @override
  String get fundApplySuccess => 'Application submitted';

  @override
  String get fundApplySuccessBody =>
      'Check your registered email. If selected, verify the bank details before transferring funds.';

  @override
  String get fundApplyFirstSuccess =>
      'Check your email and fund management page for payment instructions and deadlines.';

  @override
  String get fundApplyReward =>
      'After operations begin, you earn miles monthly based on your invested balance.';

  @override
  String get fundApplyManage => 'Manage funds';

  @override
  String get fundApplyDocsTag => 'DOCUMENTS';

  @override
  String get fundApplyReviewTag => 'INVEST';

  @override
  String get lotteryApplyFlowTitle => 'Lottery Application';

  @override
  String get lotteryApplyStep1Title => '1. Enter units';

  @override
  String get lotteryApplyStep1BalanceLabel => 'Standby cash balance';

  @override
  String get lotteryApplyStep1DepositAction => 'Deposit';

  @override
  String get lotteryApplyStep1AmountLabel =>
      'Units to apply (1 unit = ¥100,000)';

  @override
  String lotteryApplyStep1AmountLabelWithRules(
    Object unitAmount,
    Object maxAmount,
  ) {
    return 'Units to apply (1 unit = $unitAmount / max $maxAmount)';
  }

  @override
  String get lotteryApplyStep1UnitPriceLabel => 'Price per unit';

  @override
  String get lotteryApplyStep1UnitCountLabel => 'Units';

  @override
  String get lotteryApplyStep1UnitSuffix => 'units';

  @override
  String get lotteryApplyStep1TotalAmountLabel => 'Order total';

  @override
  String lotteryApplyStep1MaximumUnitsNotice(Object maxUnits) {
    return 'You can apply for up to $maxUnits units.';
  }

  @override
  String lotteryApplyStep1MinimumUnitsNotice(Object minUnits) {
    return 'The minimum order is $minUnits unit.';
  }

  @override
  String get lotteryApplyStep1BalanceWarningTitle =>
      'Insufficient standby cash';

  @override
  String get lotteryApplyStep1BalanceWarningBody =>
      'Your balance is lower than the selected amount. Please deposit first, then continue the application.';

  @override
  String get lotteryApplyStep1BalanceWarningAction => 'Go to deposit';

  @override
  String get lotteryApplyStep1MaximumWarningTitle => 'Exceeded maximum limit';

  @override
  String get lotteryApplyStep1MaximumWarningBody =>
      'The selected amount exceeds the per-user limit for this project. Please reduce the number of units.';

  @override
  String get lotteryApplyStep1EstimatedDistributionLabel =>
      'Estimated distribution (before tax)';

  @override
  String get lotteryApplyStep1EstimatedDistributionSuffix => '/year';

  @override
  String get lotteryApplyStep1NextAction => 'Next: Documents';

  @override
  String get lotteryApplyStep2Title => '2. Review contract documents';

  @override
  String get lotteryApplyStep2Description =>
      'These documents are required for your investment decision. Please review and check all items.';

  @override
  String get lotteryApplyStep2OpenDocumentFirstNotice =>
      'Please open and review the document first.';

  @override
  String get lotteryApplyDocumentPreContractTitle =>
      'Pre-contract disclosure document';

  @override
  String get lotteryApplyDocumentPreContractSubtitle =>
      'PDF 12 pages | Includes key terms and risk notes';

  @override
  String get lotteryApplyDocumentAgreementTitle => 'Silent partnership terms';

  @override
  String get lotteryApplyDocumentAgreementSubtitle =>
      'PDF 8 pages | Contract terms and distribution details';

  @override
  String get lotteryApplyStep2InfoBody =>
      'Consent for electronic document delivery was collected during account registration. You can revoke or update it anytime in settings.';

  @override
  String get lotteryApplyStep2NextAction =>
      'Continue after confirming all documents';

  @override
  String get lotteryApplyStep3Title => '3. Confirm application details';

  @override
  String get lotteryApplyFundNameLabel => 'Fund';

  @override
  String get lotteryApplyInvestmentAmountLabel => 'Investment amount';

  @override
  String get lotteryApplyAnnualYieldPrefix => 'Annual';

  @override
  String get lotteryApplyNoticeTitle => 'Notice';

  @override
  String get lotteryApplyNoticeBody =>
      'This investment does not guarantee principal. If selected in the lottery, payment is required within the specified deadline.';

  @override
  String get lotteryApplyAgreementLabel =>
      'I have reviewed the above details and agree to proceed with the lottery application.';

  @override
  String get lotteryApplySubmitAction => 'Submit lottery application';

  @override
  String get lotteryApplySubmitFailedFallback =>
      'Failed to submit lottery application. Please try again later.';

  @override
  String get lotteryApplyStep4Headline => 'Lottery application submitted!';

  @override
  String lotteryApplyStep4Body(Object projectName) {
    return 'Your lottery application for \"$projectName\" has been completed. and you\'ll receive a notification in the app.';
  }

  @override
  String get lotteryApplyResultAnnouncementDateLabel =>
      'Result announcement date';

  @override
  String get lotteryApplyApplicationNumberLabel => 'Application number';

  @override
  String get lotteryApplyStep4HintBody =>
      'If selected, please complete payment within 8 days (including cooling-off period). If not selected, no action is needed. If minimum demand is not met, a review and lottery process still applies.';

  @override
  String get lotteryApplyBackHomeAction => 'Back to Home';

  @override
  String get lotteryApplyDemoCheckResultAction => 'View lottery result →';

  @override
  String get lotteryApplyStep5Headline => 'Selection notice';

  @override
  String lotteryApplyStep5Body(Object projectName) {
    return 'Congratulations! You were selected in the \"$projectName\" lottery. Please transfer funds to the designated account.';
  }

  @override
  String get lotteryApplyDeadlineLabel =>
      'Payment deadline (includes 8-day cooling-off)';

  @override
  String get lotteryApplyCoolingOffTitle => 'About cooling-off';

  @override
  String get lotteryApplyCoolingOffBody =>
      'You can cancel unconditionally within 8 days from the day after contract document delivery. Cancellation is also available during cooling-off even after payment.';

  @override
  String get lotteryApplyDepositAmountLabel => 'Payment amount';

  @override
  String get lotteryApplyBankNameLabel => 'Bank';

  @override
  String get lotteryApplyBankBranchLabel => 'Branch';

  @override
  String get lotteryApplyBankAccountLabel => 'Account';

  @override
  String get lotteryApplyBankHolderLabel => 'Account holder';

  @override
  String get lotteryApplyMockBankName => 'GMO Aozora Net Bank';

  @override
  String get lotteryApplyMockBankBranch => 'Corporate First Branch (101)';

  @override
  String get lotteryApplyMockBankAccount => 'Ordinary 1234567';

  @override
  String get lotteryApplyMockBankHolder => 'FUNDEX Co., Ltd.';

  @override
  String get lotteryApplyReportDepositAction => 'Report payment completed';

  @override
  String get lotteryApplyReportDepositSuccess =>
      'Payment completion report sent.';

  @override
  String get lotteryApplyReportDepositFailure =>
      'Failed to send the payment completion report. Please try again later.';

  @override
  String get lotteryApplyStandbyBalanceLabel => 'Standby cash balance';

  @override
  String get lotteryApplyStandbyPurchaseAction => 'Purchase with standby cash';

  @override
  String get lotteryApplyStandbyPurchaseConfirmTitle =>
      'Purchase with standby cash?';

  @override
  String lotteryApplyStandbyPurchaseConfirmBody(
    Object projectName,
    Object amount,
  ) {
    return 'Project: $projectName\nTransaction amount: $amount';
  }

  @override
  String get lotteryApplyStandbyPurchaseConfirmAction => 'Purchase';

  @override
  String get lotteryApplyStandbyPurchaseMissingProcess =>
      'Unable to confirm the purchase information. Please refresh and try again.';

  @override
  String get lotteryApplyStandbyShortageLabel => 'Shortage';

  @override
  String get lotteryApplyStandbyPurchaseSuccess =>
      'Purchased with standby cash.';

  @override
  String get lotteryApplyStandbyPurchaseFailure =>
      'Failed to purchase with standby cash.';

  @override
  String get lotteryApplyDepositReportConfirmedTitle =>
      'We have received your payment completion notice.';

  @override
  String get lotteryApplyDepositReportConfirmedBody =>
      'Thank you for your response.\nWe will review the details and proceed as quickly as possible.';

  @override
  String get lotteryApplyDepositReportBackAction => 'Back';

  @override
  String get lotteryApplyLaterDepositAction => 'Pay later';

  @override
  String get lotteryApplyCopyAction => 'Copy';

  @override
  String get lotteryApplyCopyAccountInfoAction => 'Copy account info';

  @override
  String get lotteryApplyCopyDoneToast => 'Copied';

  @override
  String get walletDepositTransferNameCopyAction => 'Copy payer name';

  @override
  String get lotteryApplyStep6Headline => 'Investment process completed';

  @override
  String get lotteryApplyStep6Body =>
      'We have confirmed your payment. \nDistribution schedules will be sent via notifications.';

  @override
  String get lotteryApplyReceiptLabel => 'Receipt No:';

  @override
  String get corporateInvestmentVerificationRequired =>
      'Corporate verification must be complete before you can apply for or purchase a fund. View your application progress in Member Information.';

  @override
  String get fundApplySoldOut => 'This fund has reached its application limit.';

  @override
  String get fundApplyVerificationRequiredTitle => 'Verification required';

  @override
  String get fundApplyVerificationRequiredMessage =>
      'Fund applications are available only to verified members. Please complete verification first.';

  @override
  String get fundDetailUnknownValue => '--';

  @override
  String get fundDetailProductSummaryTitle => 'Product Summary';

  @override
  String get fundDetailFeaturesTitle => 'Features';

  @override
  String get fundDetailReferenceVideoTitle => 'Reference video';

  @override
  String get fundDetailReferenceVideoLoadError => 'Failed to load the video.';

  @override
  String get fundDetailReferenceVideoOpenInBrowser => 'Play in browser';

  @override
  String get fundDetailReferenceVideoExternalHint =>
      'This video opens on an external page.';

  @override
  String get fundDetailReferenceVideoOpenFailed =>
      'Could not open the video page.';

  @override
  String get fundDetailReferenceVideoPlayAction => 'Play';

  @override
  String fundDetailInvestmentUnitValue(Object amount) {
    return '$amount円 / 1 unit';
  }

  @override
  String fundDetailMaximumInvestmentPerPersonValue(
    Object amount,
    Object units,
  ) {
    return '$amount円 / $units units';
  }

  @override
  String get fundDetailOneUnitSuffix => '(1 unit)';

  @override
  String get fundDetailMonthlyDistribution => 'Monthly';

  @override
  String get fundDetailQuarterlyDistribution => 'Quarterly';

  @override
  String get fundDetailSemiAnnualDistribution => 'Semi-annually';

  @override
  String get fundDetailAnnualDistribution => 'Annually';

  @override
  String get fundDetailPlannedDistributionRateLabel =>
      'Planned distribution rate (before tax)';

  @override
  String get fundDetailAchievementRateLabel => 'Funding achievement rate';

  @override
  String get fundDetailGainTypeTitle => 'Type of Return';

  @override
  String get fundDetailSubordinatedRatioLabel =>
      'Subordinated investment ratio';

  @override
  String get fundDetailDistributionInfoTitle => 'Distribution details';

  @override
  String get fundDetailDistributionCalculationPeriodLabel =>
      'Distribution calculation period';

  @override
  String get fundDetailDistributionCalculationPeriodMonth =>
      'Calculated for each natural month. A natural month means the period from the first day to the last day of each month.';

  @override
  String get fundDetailDistributionCalculationPeriodSeason =>
      'Calculated for each natural quarter. A natural quarter means each period from January 1 to March 31, April 1 to June 30, July 1 to September 30, and October 1 to December 31 of every year.';

  @override
  String get fundDetailDistributionCalculationPeriodYear =>
      'Calculated for each natural year. A natural year means the period from January 1 to December 31 of every year.';

  @override
  String get fundDetailDistributionScheduleLabel => 'Planned distribution';

  @override
  String get fundDetailDistributionScheduleDefault =>
      'By the last business day of the corresponding month, two months after each calculation period';

  @override
  String get fundDetailGainTypeDescriptionTitle => 'About the Type of Return';

  @override
  String get fundDetailGainTypeIncomeGainTitle => '1. Income Gain';

  @override
  String get fundDetailGainTypeIncomeGainBody =>
      'Meaning: Regular income generated from held assets\n\nFeatures: Stable cash flow received monthly or quarterly\n\nExamples: Rental income from real estate, revenue from minpaku and hotel operations';

  @override
  String get fundDetailGainTypeCapitalGainTitle => '2. Capital Gain';

  @override
  String get fundDetailGainTypeCapitalGainBody =>
      'Meaning: Profit earned by selling an asset after its price increases\n\nFeatures: One-time profit realized when the asset is sold\n\nExamples: Profit from real estate sales';

  @override
  String get fundDetailGainTypeMixedTitle => '3. Mixed (Income + Capital)';

  @override
  String get fundDetailGainTypeMixedBody =>
      'Meaning: A strategy that targets both income gain and capital gain\n\nFeatures: Can expect both stable income such as dividends or interest and upside from price appreciation\n\nExamples: Rental income + profit from property sales';

  @override
  String get fundDetailTabPropertyOverview => 'Property overview';

  @override
  String get fundDetailTabIncomeScheme => 'Income scheme';

  @override
  String fundDetailPropertyCountHint(int count) {
    return 'This fund consists of $count properties.';
  }

  @override
  String fundDetailPropertyItemPrefix(int index) {
    return 'Property $index';
  }

  @override
  String get fundDetailPropertyNameLabel => 'Property name';

  @override
  String get fundDetailTransportationLabel => 'Transportation';

  @override
  String get fundDetailLandSectionTitle => 'Land';

  @override
  String get fundDetailLandCategoryLabel => 'Land category';

  @override
  String get fundDetailAreaLabel => 'Area';

  @override
  String get fundDetailRightsLabel => 'Rights';

  @override
  String get fundDetailBuildingSectionTitle => 'Building';

  @override
  String get fundDetailFloorAreaLabel => 'Floor area';

  @override
  String get fundDetailBuiltYearMonthLabel => 'Built year/month';

  @override
  String get fundDetailRegulationSectionTitle => 'Regulation';

  @override
  String get fundDetailLandUseZoneLabel => 'Land-use zone';

  @override
  String get fundDetailBuildingCoverageRatioLabel => 'Building coverage ratio';

  @override
  String get fundDetailFloorAreaRatioLabel => 'Floor area ratio';

  @override
  String get fundDetailOperationContractSectionTitle =>
      'Operation contract summary';

  @override
  String get fundDetailOperationTypeLabel => 'Operation type';

  @override
  String get fundDetailLandlordLabel => 'Landlord / principal';

  @override
  String get fundDetailTenantLabel => 'Tenant / contractor';

  @override
  String get fundDetailContractPeriodLabel => 'Contract period';

  @override
  String get fundDetailMonthlyRentLabel => 'Annual operating income';

  @override
  String get fundDetailContractAmendmentMethodLabel =>
      'Contract renewal method';

  @override
  String get fundDetailOtherImportantMattersLabel => 'Other important matters';

  @override
  String get fundDetailOperationTypeLeaseValue => 'Lease contract';

  @override
  String get fundDetailOperationTypeHotelValue =>
      'Hotel / vacation rental operation';

  @override
  String get fundDetailSchemeMarketEstimateNote =>
      '※ Figures are market-based estimates.';

  @override
  String get fundDetailSchemeBreakdownTitle => 'Investment breakdown';

  @override
  String get fundDetailSchemeIncomeTitle => 'Income';

  @override
  String get fundDetailSchemeExpenseTitle => 'Expenses';

  @override
  String get fundDetailSchemePropertyPriceLabel => 'Property price';

  @override
  String get fundDetailSchemeTotalInvestmentLabel => 'Total investment';

  @override
  String get fundDetailSchemeEstimatedAmountLabel => 'Estimated sale proceeds';

  @override
  String get fundDetailSchemeRentalIncomeLabel => 'Operating income';

  @override
  String get fundDetailSchemeIncomeTotalLabel => 'Income total ①';

  @override
  String get fundDetailSchemeLandMiscLabel => 'Land cost + miscellaneous';

  @override
  String get fundDetailSchemeDesignCostLabel => 'Design + construction cost';

  @override
  String get fundDetailSchemeBuildingCostLabel => 'Building cost';

  @override
  String get fundDetailSchemeMaintenanceFeeLabel => 'Maintenance fee';

  @override
  String get fundDetailSchemePublicUtilitiesTaxesLabel =>
      'Public charges and taxes';

  @override
  String get fundDetailSchemeFireInsurancePremiumLabel =>
      'Fire insurance premium';

  @override
  String get fundDetailSchemeBrokerageFeeLabel => 'Brokerage fee';

  @override
  String get fundDetailSchemeAmFeeLabel => 'AM fee';

  @override
  String get fundDetailSchemeAmFeeYear1Label => 'AM fee (Year 1)';

  @override
  String get fundDetailSchemeAmFeeYear2Label => 'AM fee (Year 2)';

  @override
  String get fundDetailSchemeAmCommissionLabel => 'AM commission';

  @override
  String get fundDetailSchemePublicOfferingFeeLabel =>
      'Public offering fees, etc.';

  @override
  String get fundDetailSchemeMarketingCostsLabel => 'Marketing costs';

  @override
  String get fundDetailSchemeAccountantFeeLabel => 'Accountant fee';

  @override
  String get fundDetailSchemeConsignmentFeeLabel =>
      'Consignment management fee';

  @override
  String get fundDetailSchemeNormalConsignmentFeeLabel =>
      'Exclusive consignment fee';

  @override
  String get fundDetailSchemeFundAdministratorFeeLabel =>
      'Fund administrator fee';

  @override
  String get fundDetailSchemeMiscExpensesLabel => 'Miscellaneous expenses';

  @override
  String get fundDetailSchemeSellExpensesLabel => 'Sale expenses';

  @override
  String get fundDetailSchemeOtherLabel => 'Other';

  @override
  String get fundDetailSchemeExpenseTotalLabel => 'Expense total ②';

  @override
  String get fundDetailSchemeDistributedCapitalFormula =>
      'Income ① − Expense ②';

  @override
  String get fundDetailSchemeDistributedCapitalTitle => 'Distributable capital';

  @override
  String get fundDetailSchemeCurrencyUnit => ' JPY';

  @override
  String get myPageTitle => 'My Page';

  @override
  String get myPageTotalAssetsLabel => 'Total assets';

  @override
  String get myPageWelcomeBack => 'Welcome back';

  @override
  String get myPageShareCardTitle => 'My investment journey';

  @override
  String get myPageShareCardSubtitle =>
      'Building the future, one investment at a time';

  @override
  String get myPageShareInvestedLabel => 'Total invested';

  @override
  String get myPageShareProfitLabel => 'Total profit';

  @override
  String get myPageShareProfitRateLabel => 'Profit rate';

  @override
  String get myPageShareSendToAction => 'Send to';

  @override
  String get myPageShareText => 'My investment journey on STE//AVIA';

  @override
  String get myPageShareFailedNotice => 'Unable to share the image.';

  @override
  String get myPageTotalAssetsCaption => 'Operating + standby cash';

  @override
  String get myPageMetricOperating => 'Operating';

  @override
  String get myPageMetricStandby => 'Standby cash';

  @override
  String get myPageMetricAccumulatedDistribution => 'Total distributions';

  @override
  String get myPageMetricLoanType => 'Lending';

  @override
  String get myPageAssetTrendTitle => 'Asset Trend';

  @override
  String get myPageDepositAction => 'Deposit';

  @override
  String get myPageWithdrawAction => 'Withdraw';

  @override
  String get myPagePendingApplicationsTitle => 'Pending Applications';

  @override
  String get myPageApplyHistoryTitle => 'Application History';

  @override
  String get myPageCoolingOffTitle => 'Cooling-off Period';

  @override
  String get myPageOrderInquirySectionTitle => 'Sell Order Inquiry';

  @override
  String get myPageOrderInquiryListTitle => 'Order Inquiry';

  @override
  String get myPageOperatingFundsTitle => 'Active Funds';

  @override
  String get myPageInvestmentStatusTitle => 'Investment Status';

  @override
  String get myPageLicenseNotice =>
      'Osaka Prefectural Governor Permit No. 22 (Official Permit) \n Type I, Type II, and Electronic Transaction Services';

  @override
  String get myPageActiveFundHeroEyebrow => 'MY FUND';

  @override
  String get myPageTransactionHistoryAction => 'Transaction History';

  @override
  String get myPageApplyAmountLabel => 'Application amount';

  @override
  String get myPageApplyUnitsAmountLabel => 'Application units / amount';

  @override
  String get myPageResultAnnouncementLabel => 'Result date';

  @override
  String get myPageResultAnnouncementTbd => 'TBD';

  @override
  String get myPageApplySubmittedAtLabel => 'Applied at';

  @override
  String get myPageApplyReviewedAtLabel => 'Reviewed at';

  @override
  String get myPageApplyPaymentNoticeLabel => 'Payment notice';

  @override
  String get myPageApplyPaidAtLabel => 'Paid at';

  @override
  String get myPageApplyCancellationRequestedAtLabel =>
      'Cancellation requested';

  @override
  String get myPageApplyCancelledAtLabel => 'Cancelled at';

  @override
  String get myPageInvestmentAmountLabel => 'Investment amount';

  @override
  String get myPageOrderTimeLabel => 'Order time';

  @override
  String get myPageOrderInvestorTypeLabel => 'Investor type';

  @override
  String get myPageOrderUnitsLabel => 'Ordered / Filled units';

  @override
  String get myPageOrderUnitPriceLabel => 'Order unit price';

  @override
  String get myPageOrderInquiryStatusExecuting => 'Active';

  @override
  String get myPageOrderInquiryStatusPending => 'Pending';

  @override
  String get myPageAccumulatedDistributionLabel => 'Total distributions';

  @override
  String get myPageDocumentDeliveryDateLabel => 'Document date';

  @override
  String get myPageCancelDeadlineLabel => 'Cancellation deadline';

  @override
  String get myPageCoolingOffFootnote =>
      '* Cooling-off cancellation is available for 8 days from the day after receiving the contract document.';

  @override
  String get myPageCancelRequestAction => 'Cancel';

  @override
  String get myPageCancelOrderAction => 'Cancel order';

  @override
  String get myPageCancelRequestComingSoon =>
      'Cancellation flow will be connected in a later implementation.';

  @override
  String get myPageWithdrawConfirmTitle => 'Withdraw this request?';

  @override
  String get myPageWithdrawApplyConfirmBody =>
      'This application will be withdrawn. Do you want to continue?';

  @override
  String get myPageWithdrawOrderConfirmBody =>
      'This resale order will be withdrawn. Do you want to continue?';

  @override
  String get myPageWithdrawConfirmAction => 'Withdraw';

  @override
  String get myPageWithdrawSuccess =>
      'Your withdrawal request has been accepted.';

  @override
  String get myPageWithdrawFailure =>
      'Failed to withdraw. Please try again later.';

  @override
  String get myPageDepositComingSoon =>
      'Deposit page will be connected in a later implementation.';

  @override
  String get myPageWithdrawComingSoon =>
      'Withdraw page will be connected in a later implementation.';

  @override
  String get myPageHistoryComingSoon =>
      'Transaction history page will be connected in a later implementation.';

  @override
  String get walletDepositTitle => 'Deposit';

  @override
  String get walletDepositDetailTitle => 'Deposit Details';

  @override
  String get walletHistoryTitle => 'Deposit History';

  @override
  String get walletTransactionHistoryTitle => 'Transaction History';

  @override
  String get walletHistoryFilterAll => 'All';

  @override
  String get walletHistoryFilterDeposit => 'Deposit';

  @override
  String get walletHistoryFilterWithdraw => 'Withdraw';

  @override
  String get walletDedicatedAccountTitle => 'Your Dedicated Deposit Account';

  @override
  String get walletProjectDepositAccountTitle => 'Project Deposit Account';

  @override
  String get walletProjectOverseasDepositAccountTitle =>
      'Overseas Deposit Account';

  @override
  String get walletProjectDomesticDepositSegment => 'Japanese transfer';

  @override
  String get walletProjectOverseasDepositSegment => 'Overseas transfer';

  @override
  String get walletProjectDepositBankInfoSection => 'Bank information';

  @override
  String get walletProjectDepositRecipientInfoSection =>
      'Recipient information';

  @override
  String get walletProjectDepositSwiftCodeLabel => 'SWIFT Code';

  @override
  String get walletProjectDepositBranchAddressLabel => 'Bank address';

  @override
  String get walletProjectDepositAccountHolderAddressLabel => 'Address';

  @override
  String get walletPaymentConfirmationSentNotice =>
      'Your payment is currently being processed. We have received your payment report. Our staff will confirm the receipt of funds in order, so please wait for a while.';

  @override
  String get walletPaymentConfirmationSentAtLabel => 'Notification time';

  @override
  String get walletDedicatedAccountDescription =>
      'This is your dedicated deposit account. Deposits are reflected automatically (minimum: ¥10,000). If unused for 3 months, the account may be changed.';

  @override
  String walletDepositTransferNotice(Object accountId) {
    return 'Bank transfer fees for investment deposits are borne by the customer. Deposits under a name other than your own cannot be accepted.\n* When making a transfer, please enter\n【$accountId】 in the payer name or remarks.';
  }

  @override
  String get walletBankNameLabel => 'Bank';

  @override
  String get walletBranchNameLabel => 'Branch';

  @override
  String get walletAccountTypeLabel => 'Type';

  @override
  String get walletAccountNumberLabel => 'Account No.';

  @override
  String get walletAccountHolderLabel => 'Account Holder';

  @override
  String get walletStandbyBalanceLabel => 'Standby Balance';

  @override
  String get walletStandbyBalanceHistoryTitle =>
      'Standby Balance Transaction History';

  @override
  String get walletHistorySectionTitle => 'Latest History';

  @override
  String get walletHistoryMoreAction => 'View All';

  @override
  String get walletHistoryEmpty => 'No history yet.';

  @override
  String get walletHistoryUnknownType => 'Record';

  @override
  String get walletHistoryBalanceLabel => 'Balance';

  @override
  String get walletBankAccountMissingDescription =>
      'No dedicated deposit account has been issued yet. Please apply for one before making a deposit.';

  @override
  String get walletBankAccountApplyAction => 'Apply for Account';

  @override
  String get walletBankAccountApplySuccess =>
      'Deposit account application submitted. Refreshing account info.';

  @override
  String get walletBankAccountApplyFailure =>
      'Failed to apply for a deposit account. Please try again later.';

  @override
  String get walletBankSettingsRegisteredTitle => 'Registered Accounts';

  @override
  String get walletBankSettingsSubtitle =>
      'Manage bank accounts used for withdrawals';

  @override
  String get walletBankSettingsEmptyMessage =>
      'No bank account has been registered yet. Add one to continue.';

  @override
  String get walletBankSettingsAddAction => 'Add Account';

  @override
  String get walletBankSettingsAddSheetTitle => 'Add Bank Account';

  @override
  String get walletBankSettingsAddSheetDescription =>
      'Enter the bank account information used for transfers.';

  @override
  String get walletBankSettingsAddEntrySheetTitle => 'Choose an account type';

  @override
  String get walletBankSettingsAddDomesticOption => 'Bank in Japan';

  @override
  String get walletBankSettingsAddOverseasOption => 'Bank outside Japan';

  @override
  String get walletBankSettingsOverseasAddTitle => 'Add Overseas Bank Account';

  @override
  String get walletBankSettingsOverseasAddDescription =>
      'Enter the overseas bank account information used for transfers.';

  @override
  String get walletBankSettingsCancelAction => 'Cancel';

  @override
  String get walletBankSettingsAddSuccess => 'Bank account added.';

  @override
  String get walletBankSettingsAddFailure =>
      'Failed to add bank account. Please try again later.';

  @override
  String get walletBankSettingsRequiredError => 'Please fill in all fields.';

  @override
  String get walletBankSettingsAccountHolderMismatchError =>
      'The account holder name does not match your verified name.';

  @override
  String get walletBankSettingsOverseasBankNameHint => 'Example National Bank';

  @override
  String get walletBankSettingsOverseasBranchNameHint => 'New York Main Branch';

  @override
  String get walletBankSettingsBranchNumberLabel => 'Branch number';

  @override
  String get walletBankSettingsBranchNumberHint => '001';

  @override
  String get walletBankSettingsOverseasBranchNumberHint => '102';

  @override
  String get walletBankSettingsOverseasAccountNumberHint => '1234567890';

  @override
  String get walletBankSettingsOverseasAccountHolderLabel =>
      'Account holder name';

  @override
  String get walletBankSettingsOverseasAccountHolderHint => 'JOHN SMITH';

  @override
  String get walletBankSettingsOwnerAddressLabel => 'Account holder address';

  @override
  String get walletBankSettingsOwnerAddressHint =>
      '123 Example Avenue, New York, NY 10001, USA';

  @override
  String get walletBankSettingsOwnerNationalityLabel =>
      'Account holder nationality';

  @override
  String get walletBankSettingsOwnerNationalityHint => 'United States';

  @override
  String get walletBankSettingsSwiftCodeLabel => 'SWIFT / BIC';

  @override
  String get walletBankSettingsSwiftCodeHint => 'EXNBUS33XXX';

  @override
  String get walletBankSettingsBankCountryLabel => 'Bank country';

  @override
  String get walletBankSettingsBankCountryHint => 'United States';

  @override
  String get walletBankSettingsBranchAddressLabel => 'Branch address';

  @override
  String get walletBankSettingsBranchAddressHint =>
      '456 Sample Street, New York, NY 10005, USA';

  @override
  String get walletBankSettingsDomesticChipLabel => 'Japan';

  @override
  String get walletBankSettingsOverseasChipLabel => 'Overseas';

  @override
  String get walletBankSettingsDeleteAction => 'Delete';

  @override
  String get walletBankSettingsDeleteConfirmTitle => 'Delete Bank Account';

  @override
  String get walletBankSettingsDeleteConfirmBody =>
      'Delete this withdrawal account? This action cannot be undone.';

  @override
  String get walletBankSettingsDeleteSuccess => 'Withdrawal account deleted.';

  @override
  String get walletBankSettingsDeleteFailure =>
      'Failed to delete withdrawal account.';

  @override
  String walletBankAccountExpireNotice(Object date) {
    return 'Please transfer by $date.';
  }

  @override
  String get walletHistoryPendingStatus => 'Pending';

  @override
  String get walletHistoryInflowLabel => 'Inflow';

  @override
  String get walletHistoryOutflowLabel => 'Outflow';

  @override
  String get walletAutoReflectedSuffix => '(Auto reflected)';

  @override
  String get walletDataLoadError => 'Failed to load deposit data.';

  @override
  String get walletPendingDepositEmptyMessage =>
      'There are currently no applied funds awaiting deposit. We do not accept custody of investment funds before an application is made. Please make a deposit only after you have completed an application for an investment product and have been selected.';

  @override
  String get walletPendingDepositEmptyAction => 'View fund list';

  @override
  String get walletPendingDepositUnavailableMessage =>
      'The application requiring a deposit could not be found.';

  @override
  String get walletProjectDepositAccountUnavailableMessage =>
      'Failed to load the deposit account for this project.';

  @override
  String get walletWithdrawTitle => 'Withdraw Request';

  @override
  String get walletWithdrawAvailableAmountLabel => 'Available to withdraw';

  @override
  String get walletWithdrawLockedAmountTitle => 'Non-withdrawable amount';

  @override
  String get walletWithdrawLockedBreakdownTitle => 'Breakdown';

  @override
  String get walletWithdrawLockedReasonPrefix => 'Note: ';

  @override
  String get walletWithdrawLockedStartLabel => 'Lock start';

  @override
  String get walletWithdrawLockedReleaseLabel => 'Planned unlock';

  @override
  String get walletWithdrawAmountLabel => 'Withdrawal amount';

  @override
  String get walletWithdrawAmountHint => '¥100,000';

  @override
  String get walletWithdrawDestinationLabel => 'Transfer destination';

  @override
  String get walletWithdrawFeeLabel => 'Fee';

  @override
  String walletWithdrawMaxAfterFee(String amount) {
    return 'After the fee, you can withdraw up to $amount.';
  }

  @override
  String get walletWithdrawSelectDestination => 'Select destination';

  @override
  String get walletWithdrawNeedAccountMessage =>
      'No withdrawal bank account is registered. Please add one first.';

  @override
  String get walletWithdrawNeedAccountAction => 'Add withdrawal account';

  @override
  String get walletWithdrawProfileVerificationRequiredTitle =>
      'Identity verification required';

  @override
  String get walletWithdrawProfileVerificationRequiredMessage =>
      'Complete identity verification before submitting a withdrawal request.';

  @override
  String get walletWithdrawProfileVerificationRequiredAction =>
      'Go to identity verification';

  @override
  String get walletWithdrawProfileVerificationPendingTitle =>
      'Identity verification is under review';

  @override
  String get walletWithdrawProfileVerificationPendingMessage =>
      'Please submit your withdrawal request after the review is complete.';

  @override
  String get walletWithdrawPhoneVerificationRequiredMessage =>
      'Phone verification is required before you can submit a withdrawal.';

  @override
  String get walletWithdrawPhoneVerificationRequiredAction =>
      'Go to phone verification';

  @override
  String get walletWithdrawSelectSheetTitle => 'Select transfer destination';

  @override
  String get walletWithdrawSubmitAction => 'Submit Withdraw Request';

  @override
  String get walletWithdrawConfirmTitle => 'Confirm Withdraw Details';

  @override
  String get walletWithdrawEstimatedArrivalLabel => 'Estimated arrival';

  @override
  String get walletWithdrawEstimatedArrivalValue => '1-3 business days';

  @override
  String get walletWithdrawNetAmountLabel => 'Net amount received';

  @override
  String get walletWithdrawCodeSentTargetLabel =>
      'Verification code will be sent to';

  @override
  String get walletWithdrawConfirmHint =>
      'After confirmation, a verification code will be sent to your registered phone. Please complete identity verification.';

  @override
  String get walletWithdrawConfirmSendCodeAction => 'Confirm and send code';

  @override
  String get walletWithdrawBackEditAction => 'Back to edit';

  @override
  String get walletWithdrawVerificationHint =>
      'Once verification succeeds, this withdrawal request will be submitted.';

  @override
  String get walletWithdrawCodeSent => 'Verification code sent.';

  @override
  String get walletWithdrawCodeRequired =>
      'Enter the 6-digit verification code.';

  @override
  String get walletWithdrawVerifyTitle => 'Verification';

  @override
  String walletWithdrawCountdownLabel(Object seconds) {
    return 'You can resend in ${seconds}s';
  }

  @override
  String get walletWithdrawResendReady =>
      'You can resend the verification code now';

  @override
  String walletWithdrawVerifyAmountHint(Object amount) {
    return 'After verification, a withdrawal request for $amount will be submitted.';
  }

  @override
  String get walletWithdrawVerifySubmitAction => 'Verify and submit';

  @override
  String get walletWithdrawSubmitPending =>
      'Withdraw API will be connected in a later implementation.';

  @override
  String get walletWithdrawAmountInvalid =>
      'Please enter a valid withdrawal amount.';

  @override
  String get walletWithdrawAmountExceedsAvailable =>
      'The withdrawal amount exceeds the available amount.';

  @override
  String get walletWithdrawInsufficientBalance =>
      'Your balance is not enough to cover the withdrawal amount and fee.';

  @override
  String get walletWithdrawSelectAccountFirst =>
      'Please select a destination bank account.';

  @override
  String get walletWithdrawSubmitSuccess => 'Withdrawal request submitted.';

  @override
  String get walletWithdrawSubmitFailure =>
      'Failed to submit the withdrawal request. Please try again later.';

  @override
  String get walletWithdrawCancelAction => 'Cancel';

  @override
  String get walletWithdrawCancelConfirmTitle =>
      'Cancel this withdrawal request?';

  @override
  String get walletWithdrawCancelConfirmBody =>
      'This unpaid withdrawal request will be cancelled. Do you want to continue?';

  @override
  String get walletWithdrawCancelConfirmAction => 'Confirm cancel';

  @override
  String get walletWithdrawCancelSuccess => 'Withdrawal request cancelled.';

  @override
  String get walletWithdrawCancelFailure =>
      'Failed to cancel the withdrawal request. Please try again later.';

  @override
  String get walletWithdrawingAction => 'Withdrawing';

  @override
  String get walletWithdrawHistoryAction => 'Withdraw History';

  @override
  String get walletWithdrawingPageTitle => 'Withdrawing List';

  @override
  String get walletWithdrawHistoryPageTitle => 'Withdraw History';

  @override
  String get walletWithdrawHistoryFilterAll => 'All';

  @override
  String get walletWithdrawRecordEmpty => 'No withdrawal records available.';

  @override
  String get walletWithdrawRecordFeeLabel => 'Fee';

  @override
  String get walletWithdrawRecordApplyTimeLabel => 'Applied at';

  @override
  String get walletWithdrawRecordPaidTimeLabel => 'Completed at';

  @override
  String get walletWithdrawRecordBookedTimeLabel => 'Booked time';

  @override
  String get walletWithdrawRecordBankNumberLabel => 'Bank account';

  @override
  String get walletWithdrawRecordTypeBankTransfer => 'Bank transfer';

  @override
  String get walletWithdrawRecordTypeCash => 'Cash withdrawal';

  @override
  String get walletWithdrawRecordTypeGentlePay => 'Withdraw to GentlePay';

  @override
  String get walletWithdrawRecordStatusPending => 'Processing';

  @override
  String get walletWithdrawRecordStatusDone => 'Completed';

  @override
  String get walletWithdrawRecordStatusUnpaid => 'Processing payout';

  @override
  String get walletWithdrawRecordStatusPaid => 'Paid';

  @override
  String get walletWithdrawRecordStatusFailedUnconfirmed =>
      'Payout failed / unconfirmed';

  @override
  String get walletWithdrawRecordStatusFailedConfirmed =>
      'Payout failed / confirmed';

  @override
  String get walletWithdrawRecordStatusRevoked => 'Cancelled';

  @override
  String get walletWithdrawRecordStatusUnknown => 'Unknown';

  @override
  String get myPagePendingEmptyState =>
      'No applications or lottery-waiting items.';

  @override
  String get myPageOrderInquiryEmptyState => 'No order inquiries.';

  @override
  String get myPageApplyHistoryEmptyState => 'No application history yet.';

  @override
  String get myPageCoolingOffEmptyState =>
      'No contracts in the cooling-off period.';

  @override
  String get myPageInvestmentStatusEmptyState =>
      'No investment status records yet.';

  @override
  String get myPageOperatingFundsEmptyState => 'No operating funds yet.';

  @override
  String get myPageOperatingEndedFundsEmptyState =>
      'No operation-ended funds yet.';

  @override
  String get myPageOperatingFundsEmptyAction => 'Browse funds';

  @override
  String get myPageSectionLoadError =>
      'Failed to load this section. Please try again.';

  @override
  String get myPageApplyHistoryListTitle => 'Application History';

  @override
  String get myPageApplyFilterAll => 'All';

  @override
  String get myPageApplyFilterApplying => 'Applying';

  @override
  String get myPageApplyFilterPendingConfirmation => 'Pending';

  @override
  String get myPageApplyFilterCompleted => 'Purchase successful';

  @override
  String get myPageApplyFilterInvalid => 'Invalid';

  @override
  String get myPageApplyStatusApplying => 'Applying';

  @override
  String get myPageApplyStatusPendingConfirmation => 'Pending';

  @override
  String get myPageApplyStatusCompleted => 'Purchase successful';

  @override
  String get myPageApplyStatusInvalid => 'Invalid';

  @override
  String get myPageApplyInvalidToast => 'This application is no longer valid.';

  @override
  String get myPageApplyConfirmationPendingAtLabel => 'Pending since';

  @override
  String get myPageApplyCompletedAtLabel => 'Completed at';

  @override
  String get myPageApplyInvalidAtLabel => 'Invalidated at';

  @override
  String get myPageApplyStatusUnderReview => 'Under review';

  @override
  String get myPageApplyStatusReviewed => 'Reviewed';

  @override
  String get myPageApplyStatusAwaitingPayment => 'Awaiting payment';

  @override
  String get myPageApplyStatusPaid => 'Paid';

  @override
  String get myPageApplyStatusCancellationReview => 'Cancellation in review';

  @override
  String get myPageApplyStatusCancelled => 'Cancelled';

  @override
  String myPageApplyWinningUnitsDetail(String count) {
    return 'Winning units: $count';
  }

  @override
  String myPageApplyInvestmentUnitsDetail(String count) {
    return 'Investment units: $count';
  }

  @override
  String myPageApplyInvestmentAmountDetail(String amount) {
    return 'Investment amount: $amount';
  }

  @override
  String myPageApplyPurchaseSucceededAtDetail(String dateTime) {
    return 'Purchase completed at: $dateTime';
  }

  @override
  String myPageCoolingOffDeadlineRemaining(Object date, int days) {
    return 'Until $date ($days days left)';
  }

  @override
  String myPageCoolingOffDeadlineExpired(Object date) {
    return 'Expired on $date';
  }

  @override
  String get myPageActiveFundDetailTitle => 'Active Fund Detail';

  @override
  String get myPageHiwariPreOpExplain =>
      'When your purchase and payment are completed before operations begin, earnings accrue daily through the day before the operation start date based on the fund\'s assumed yield.';

  @override
  String get myPageHiwariTransfer => 'Proration on transfer';

  @override
  String get myPageHiwariDeposit => 'Proration on deposit';

  @override
  String get myPageHiwariContract => 'Proration on purchase';

  @override
  String get myPageHiwariCalculationPeriod => 'Calculation period';

  @override
  String get myPageHiwariDistributionPeriod =>
      'Distribution period for payment';

  @override
  String get myPageHiwariPaymentExplanation =>
      'Prorated earnings are paid together with the regular distribution for the period shown.';

  @override
  String get myPageHiwariContractDate => 'Contract date';

  @override
  String get myPageHiwariInfoTitle => 'Prorated Earnings Details';

  @override
  String get myPageHiwariRevenueBaseDate => 'Earnings base date';

  @override
  String get myPageHiwariContractUnits => 'Contracted units';

  @override
  String get myPageHiwariPreOpProRataBadge => 'Pre-operation prorated earnings';

  @override
  String get myPageHiwariReturnPeriod => 'Earnings period';

  @override
  String get myPageHiwariEligibleUnits => 'Eligible units';

  @override
  String get myPageHiwariMissingValue => '—';

  @override
  String myPageHiwariPeriodRange(Object start, Object end) {
    return '$start–$end';
  }

  @override
  String get myPageActiveFundMetaTitle => 'Contract Info';

  @override
  String get myPageActiveFundValidInvestmentAmountLabel =>
      'Valid investment amount';

  @override
  String get myPageActiveFundInvestUnitsLabel => 'Investment units';

  @override
  String get myPageActiveFundValidUnitsLabel => 'Valid units';

  @override
  String get myPageActiveFundSellingUnitsLabel => 'Selling in progress';

  @override
  String get myPageActiveFundRemainingUnitsLabel => 'Remaining units';

  @override
  String get myPageActiveFundRedeemedStatus => 'Repaid';

  @override
  String get myPageActiveFundFloatingYieldLabel => 'Floating';

  @override
  String get myPageInvestorTypeInvestment => 'Investment';

  @override
  String get myPageInvestorTypeBorrowing => 'Loan';

  @override
  String myPageInvestorReturnFixedYield(Object pct) {
    return 'Assumed yield $pct%';
  }

  @override
  String get myPageInvestorReturnFloating => 'Floating';

  @override
  String myPageInvestorReturnFixedFloating(Object pct) {
    return 'Fixed$pct% + floating';
  }

  @override
  String myPageInvestorReturnBorrowRate(Object pct) {
    return 'Rate $pct%';
  }

  @override
  String get myPageActiveFundProcessIdLabel => 'Process ID';

  @override
  String get myPageActiveFundInvestorCodeLabel => 'Investor class';

  @override
  String get myPageActiveFundAppliedAtLabel => 'Applied at';

  @override
  String get myPageActiveFundWithdrawnAtLabel => 'Withdrawn at';

  @override
  String get myPageActiveFundTotalBenefitLabel => 'Total benefit';

  @override
  String get myPageActiveFundBenefitHistoryTitle => 'Benefit history';

  @override
  String get myPageActiveFundBenefitAmountLabel => 'Benefit amount';

  @override
  String get myPageActiveFundTaxLabel => 'Tax';

  @override
  String get myPageActiveFundNetBenefitLabel => 'Net benefit';

  @override
  String get myPageActiveFundReportAction => 'Report';

  @override
  String get myPageActiveFundReportTitle => 'Benefit report';

  @override
  String get myPageActiveFundReportUnavailableNotice =>
      'There are no related documents yet.';

  @override
  String get myPageActiveFundWithdrawAction => 'Request withdrawal';

  @override
  String get myPageActiveFundWithdrawDone => 'Withdrawn';

  @override
  String get myPageActiveFundCoolingPeriod => 'Cooling Period';

  @override
  String get myPageActiveFundWithdrawConfirmTitle =>
      'Submit a withdrawal request?';

  @override
  String get myPageActiveFundWithdrawConfirmBody =>
      'A withdrawal request will be sent for this benefit.';

  @override
  String get myPageActiveFundWithdrawConfirmAction => 'Submit';

  @override
  String get myPageActiveFundWithdrawSuccess => 'Withdrawal request submitted.';

  @override
  String get myPageActiveFundWithdrawFailure =>
      'Failed to submit the withdrawal request. Please try again later.';

  @override
  String get myPageActiveFundResaleAction => 'Request resale';

  @override
  String get myPageActiveFundResaleComingSoon =>
      'Resale request will be connected in a later implementation.';

  @override
  String get myPageActiveFundBenefitEmptyState => 'No benefit history yet.';

  @override
  String get myPageActiveFundBenefitLoadError =>
      'Failed to load benefit history.';

  @override
  String myPageActiveFundBenefitSeq(int seq) {
    return 'Benefit #$seq';
  }

  @override
  String myPageActiveFundBenefitPeriodRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get myPageResaleOrderTitle => 'Sell Order';

  @override
  String get myPageResaleTabOrder => 'Sell';

  @override
  String get myPageResaleTabConfirm => 'Order Details';

  @override
  String get myPageResaleFundNameLabel => 'Fund name';

  @override
  String get myPageResaleInvestorTypeLabel => 'Investor type';

  @override
  String get myPageResaleOrderMethodLabel => 'Order method';

  @override
  String get myPageResaleOrderMethodValue => 'Sell order';

  @override
  String get myPageResaleAvailableUnitsLabel => 'Available units';

  @override
  String get myPageResaleSellUnitsLabel => 'Sell units';

  @override
  String get myPageResaleUnitPriceLabel => 'Unit price';

  @override
  String get myPageResaleFeeLabel => 'Sell fee';

  @override
  String get myPageResaleFeeValue => '1.65% of transaction amount';

  @override
  String get myPageResaleAgreementLabel => 'Document confirmation';

  @override
  String get myPageResaleAgreementBody =>
      'I agree to the document below and submit a normal sell order.';

  @override
  String get myPageResaleAgreementSampleLabel =>
      'Assignment of contractual status agreement (sample)';

  @override
  String get myPageResaleTotalAmountLabel => 'Total amount';

  @override
  String get myPageResaleFeeAmountLabel => 'Fee amount';

  @override
  String get myPageResaleNetAmountLabel => 'Estimated receivable';

  @override
  String get myPageResaleValidationMessage =>
      'Enter a quantity within the available units.';

  @override
  String get myPageResalePriceUnavailable =>
      'The sale unit price is unavailable.';

  @override
  String get myPageResaleConfirmButton => 'Confirm';

  @override
  String get myPageResaleBackButton => 'Edit';

  @override
  String get myPageResaleSubmitButton => 'Submit';

  @override
  String get myPageResaleUnitsSuffix => 'units';

  @override
  String get myPageResaleYenSuffix => 'JPY';

  @override
  String get myPageResaleFlowOrderTitle => 'Enter resale details';

  @override
  String get myPageResaleFlowOrderSubtitle =>
      'Review the units to sell and the unit price.';

  @override
  String get myPageResaleFlowConfirmTitle => 'Review resale details';

  @override
  String get myPageResaleFlowConfirmSubtitle =>
      'If everything looks right, submit the sell order from this screen.';

  @override
  String get myPageResaleQuantityHint =>
      'Enter the quantity and unit price you want to list.';

  @override
  String get myPageResaleQuickMax => 'MAX';

  @override
  String get myPageResaleLiveEstimateFormulaLabel => 'Current order estimate';

  @override
  String get myPageResaleAgreementSectionTitle => 'Documents and confirmations';

  @override
  String get myPageResaleReviewSectionTitle => 'Order details';

  @override
  String get myPageResaleReviewHint =>
      'Review the listing conditions and expected proceeds before you place the order.';

  @override
  String get myPageResaleSummarySectionTitle => 'Expected proceeds';

  @override
  String get myPageResaleFinalNoticeTitle =>
      'The sell order will be sent after final confirmation';

  @override
  String get myPageResaleFinalNoticeBody =>
      'Once submitted, the listing will proceed with these details. Please review the quantity, price, and expected proceeds one more time.';

  @override
  String myPageResaleFixedYieldLabel(Object ratio) {
    return 'Fixed $ratio yield';
  }

  @override
  String myPageResaleInvestorTypeFallback(Object ratio) {
    return 'Fixed $ratio yield';
  }

  @override
  String get myPageResaleHintTitle => 'Hint';

  @override
  String myPageResaleFinalConfirmMessage(Object price, Object units) {
    return 'Do you confirm selling $units unit(s) of this project at $price JPY per unit?';
  }

  @override
  String get myPageResaleSubmitSuccess => 'Sell order submitted.';

  @override
  String get myPageResaleSubmitFailure =>
      'Failed to submit the sell order. Please try again later.';

  @override
  String get secondaryMarketListLoadError =>
      'Failed to load the flea market listings.';

  @override
  String get secondaryMarketDetailLoadError =>
      'Failed to load the flea market detail.';

  @override
  String get secondaryMarketDetailUnavailable =>
      'The listing could not be found.';

  @override
  String get secondaryMarketDetailSoldOutMessage =>
      'This listing has already sold out.';

  @override
  String get secondaryMarketBuyAction => 'Buy';

  @override
  String get secondaryMarketOrderTimeLabel => 'Order Time';

  @override
  String get secondaryMarketInvestorTypeLabel => 'Investor Type';

  @override
  String get secondaryMarketSellUnitsLabel => 'Listed Units';

  @override
  String get secondaryMarketSoldUnitsLabel => 'Matched Units';

  @override
  String get secondaryMarketRemainingUnitsLabel => 'Remaining Units';

  @override
  String get secondaryMarketCompletionRateLabel => 'Fill Rate';

  @override
  String get secondaryMarketPricePerUnitCaption => 'Per unit';

  @override
  String get secondaryMarketOverviewTitle => 'Order Overview';

  @override
  String get secondaryMarketUpdateTimeLabel => 'Updated At';

  @override
  String get secondaryMarketOrderIdLabel => 'Order ID';

  @override
  String get secondaryMarketActivityTitle => 'Market Activity';

  @override
  String get secondaryMarketApplicationsCountLabel => 'Applications';

  @override
  String get secondaryMarketDealsCountLabel => 'Deals';

  @override
  String get secondaryMarketLatestApplicationLabel => 'Latest Application';

  @override
  String get secondaryMarketLatestDealLabel => 'Latest Deal';

  @override
  String get secondaryMarketDocumentsTitle => 'Related Documents';

  @override
  String get secondaryMarketDocumentPending => 'Preparing';

  @override
  String get secondaryMarketDocumentOpenAction => 'Open Document';

  @override
  String get secondaryMarketBuyOrderTitle => 'Buy Order';

  @override
  String get secondaryMarketTradeTabBuy => 'Buy';

  @override
  String get secondaryMarketTradeTabConfirm => 'Confirm';

  @override
  String get secondaryMarketBuyOrderMethodLabel => 'Order Method';

  @override
  String get secondaryMarketBuyOrderMethodValue => 'Buy Order';

  @override
  String get secondaryMarketBuyAvailableUnitsLabel => 'Available Units';

  @override
  String get secondaryMarketBuyUnitsLabel => 'Buy Units';

  @override
  String get secondaryMarketBuyUnitPriceLabel => 'Unit Price';

  @override
  String get secondaryMarketBuyFeeLabel => 'Fee';

  @override
  String get secondaryMarketBuyFeeValue => '1.65% of transaction amount';

  @override
  String get secondaryMarketElectronicTradeDocument =>
      'Important information about electronic transactions';

  @override
  String get secondaryMarketBuyAgreementLabel => 'Document Confirmation';

  @override
  String get secondaryMarketBuyAgreementBody =>
      'I agree to the following documents and submit the purchase request.';

  @override
  String get secondaryMarketBuyAgreementSampleLabel =>
      'Review related document';

  @override
  String get secondaryMarketBuyConfirmButton => 'Continue';

  @override
  String get secondaryMarketBuyBackButton => 'Back';

  @override
  String get secondaryMarketBuySubmitButton => 'Submit Buy Order';

  @override
  String get secondaryMarketBuyValidationMessage =>
      'Enter the buy units and agree to the document confirmation.';

  @override
  String get secondaryMarketBuyFlowInputTitle => 'Enter Order Details';

  @override
  String get secondaryMarketBuyFlowInputSubtitle =>
      'Set the quantity and review the documents before continuing.';

  @override
  String get secondaryMarketBuyFlowConfirmTitle => 'Final Review';

  @override
  String get secondaryMarketBuyFlowConfirmSubtitle =>
      'If everything looks correct, submit the purchase request from this screen.';

  @override
  String get secondaryMarketBuyQuantityHint =>
      'Choose how many units you want to purchase.';

  @override
  String get secondaryMarketBuyQuickMax => 'MAX';

  @override
  String get secondaryMarketBuyLiveEstimateTitle => 'Live Estimate';

  @override
  String get secondaryMarketBuyLiveEstimateFormulaLabel => 'Current order';

  @override
  String get secondaryMarketBuySummarySectionTitle => 'Payment Summary';

  @override
  String get secondaryMarketBuyAgreementSectionTitle =>
      'Documents & Confirmation';

  @override
  String get secondaryMarketBuyStickyAmountLabel => 'Estimated Payment';

  @override
  String get secondaryMarketBuyReviewSectionTitle => 'Order Review';

  @override
  String get secondaryMarketBuyReviewHint =>
      'Review the details one last time before sending the purchase request.';

  @override
  String get secondaryMarketBuyFinalNoticeTitle =>
      'The purchase request will be sent after this final check';

  @override
  String get secondaryMarketBuyFinalNoticeBody =>
      'Once submitted, the purchase process will proceed based on this order. Please review the quantity and estimated payment carefully.';

  @override
  String get secondaryMarketBuyTotalAmountLabel => 'Purchase Total';

  @override
  String get secondaryMarketBuyFeeAmountLabel => 'Fee';

  @override
  String get secondaryMarketBuyPaymentAmountLabel => 'Total Payment';

  @override
  String get secondaryMarketBuyFinalConfirmTitle => 'Notice';

  @override
  String secondaryMarketBuyFinalConfirmMessage(Object price, Object units) {
    return 'Confirm purchasing $units units of this project at $price yen per unit?';
  }

  @override
  String get secondaryMarketBuySubmitSuccess => 'Purchase order submitted.';

  @override
  String get secondaryMarketBuySubmitFailure =>
      'Failed to submit the purchase order. Please try again later.';

  @override
  String get commonNext => 'Next';

  @override
  String get commonSkipChevron => 'Skip ›';

  @override
  String get commonOther => 'Other';

  @override
  String get verificationPreviewLiveness => 'Try live detection (SDK)';

  @override
  String get verificationPreviewNoSubmit =>
      'The app will not submit the photo for identity verification.';

  @override
  String get verificationPreviewCaptured => 'Liveness capture complete';

  @override
  String get verificationPreviewSimulateSuccess => 'Simulate success';

  @override
  String get verificationPreviewSimulateFailure => 'Simulate failure';

  @override
  String get verificationPreviewTitle => 'Personal verification preview';

  @override
  String get verificationPreviewHint =>
      'Uses sample data. Photos and applications are not sent. Do not use real identity documents.';

  @override
  String get verificationPreviewFailOnce => 'Fail the first submission';

  @override
  String get documentCameraTitle => 'Photograph your ID';

  @override
  String get documentCameraFront => 'Front';

  @override
  String get documentCameraBack => 'Back';

  @override
  String get documentCameraTilt => 'Edge';

  @override
  String get documentCameraFace => 'Face';

  @override
  String get documentCameraAlign => 'Fit the entire document inside the frame.';

  @override
  String get documentCameraHint =>
      'Avoid glare and shadows. Tap the shutter when the text is clear.';

  @override
  String get documentCameraReview =>
      'Check that the whole document is visible and the text is legible.';

  @override
  String get documentCameraRetake => 'Retake';

  @override
  String get documentCameraUse => 'Use photo';

  @override
  String get documentCameraFallback => 'Open system camera';

  @override
  String get personalBankEyebrow => 'BANK ACCOUNT';

  @override
  String get personalBankTitle => 'Register a withdrawal account';

  @override
  String get personalBankBody =>
      'Register an account in your own name to receive distributions, repayments and sale proceeds.';

  @override
  String get personalReviewNext => 'Review details';

  @override
  String get personalReviewTitle => 'Review your details';

  @override
  String get personalReviewEdit => 'Edit';

  @override
  String get personalReviewName => 'Name';

  @override
  String get personalReviewDocument => 'Document';

  @override
  String get personalReviewPhotos => 'Photos';

  @override
  String get personalReviewExperience => 'Experience';

  @override
  String get personalReviewAccount => 'Account';

  @override
  String get personalReviewSkipped => 'Not registered';

  @override
  String get personalReviewSubmit => 'Submit application';

  @override
  String get personalAuditPendingTitle => 'Your application is under review';

  @override
  String get personalAuditPendingBody =>
      'We received your application. We’ll send the result by push notification and email.';

  @override
  String get personalAuditRegistered => 'Account created';

  @override
  String get personalAuditApplied => 'Application submitted';

  @override
  String get personalAuditReviewing => 'In review';

  @override
  String get personalAuditApproved => 'Verification complete · Start investing';

  @override
  String get personalAuditWaiting => 'While you wait';

  @override
  String get personalAuditFunds => 'Browse host funds';

  @override
  String get personalAuditSimulation => 'Simulate distributions and host miles';

  @override
  String get personalAuditHotels => 'Explore hotels available with host miles';

  @override
  String get personalAuditRetryTitle => 'Please reapply for verification';

  @override
  String get personalAuditRetryBody =>
      'We couldn’t verify your submission. Please check the information below and reapply.';

  @override
  String get personalAuditReasons => 'Why we couldn’t verify your details';

  @override
  String get personalAuditReasonNotice =>
      'Check your review notification for details or contact us for assistance.';

  @override
  String get personalAuditRetryNote =>
      'Review your saved details, correct the affected items and resubmit.';

  @override
  String get personalAuditRetryAction => 'Edit and reapply';

  @override
  String get personalAuditSamplePhoto => 'The document photo was unclear.';

  @override
  String get personalAuditSampleAddress =>
      'The address entered did not match the document.';

  @override
  String get personalApprovedTitle => 'Registration complete';

  @override
  String get personalApprovedBody => 'You can now invest in host funds.';

  @override
  String get personalApprovedReward => 'Registration bonus';

  @override
  String get personalApprovedCredited => 'Added to your Host Miles balance';

  @override
  String get personalApprovedNote =>
      'Host Miles are not cash distributions. Their value varies. One mile does not equal one yen.';

  @override
  String get personalApprovedFunds => 'Explore host funds';

  @override
  String get personalApprovedSampleCampaign =>
      'Earn up to 40,000 Host Miles on your first fund investment (Dec 14–21, 2026).';

  @override
  String get personalReceivedTitle => 'Application received';

  @override
  String get personalReceivedBody =>
      'We’ll send your review result by push notification and email. You can browse funds and hotels while you wait.';

  @override
  String get personalReceivedStatus => 'Membership status';

  @override
  String get personalReceivedPending => 'Pending review';

  @override
  String get personalReceivedCheck => 'View review status';

  @override
  String get personalReceivedHome => 'Home';

  @override
  String get personalIdentityEyebrow => 'IDENTITY';

  @override
  String get personalDocumentSelect => 'Choose an identity document';

  @override
  String get personalDocumentFrame =>
      'Fit the front of your document inside the frame.';

  @override
  String get personalDocumentLighting =>
      'Take the photos in good light and avoid glare.';

  @override
  String get personalDocumentStart => 'Start taking photos';

  @override
  String get personalSuitabilityEyebrow => 'SUITABILITY';

  @override
  String get personalExperienceHint => 'Select your investment experience';

  @override
  String get personalContactEyebrow => 'CONTACT INFO';

  @override
  String get personalContactTitle => 'Contact and address';

  @override
  String get personalMobileLabel => 'Mobile number';

  @override
  String get personalSmsAction => 'Verify by SMS';

  @override
  String get personalSmsVerified => 'Phone verified by SMS';

  @override
  String get personalBuildingLabel => 'Building and unit number';

  @override
  String get personalBasicEyebrow => 'PROFILE';

  @override
  String get personalStageBasic => 'Profile';

  @override
  String get personalStageSuitability => 'Suitability';

  @override
  String get personalFacePhotoStage => 'Selfie';

  @override
  String get personalFaceVerifyStage => 'Face verification';

  @override
  String get personalFaceReview => 'Check your selfie';

  @override
  String get personalFaceReady => 'Selfie uploaded';

  @override
  String get personalFaceNext =>
      'Next, verify your identity with a live face check.';

  @override
  String get personalFaceStart => 'Start face verification';

  @override
  String get personalFaceRetake => 'Retake selfie';

  @override
  String get personalFaceTurn =>
      'Center your face in the frame and slowly turn your head from side to side.';

  @override
  String get personalFaceAccessories => 'Remove your hat, mask and sunglasses.';

  @override
  String get personalStageIdentity => 'Identity';

  @override
  String get personalStageBank => 'Bank account';

  @override
  String get personalFamilyKana => 'Family name (Kana)';

  @override
  String get personalGivenKana => 'Given name (Kana)';

  @override
  String get personalGuideNav => 'Registration guide';

  @override
  String get personalGuideEyebrow => 'REGISTRATION';

  @override
  String get personalGuideTitle => 'Complete registration to start investing';

  @override
  String get personalGuideBody =>
      'Identity verification is required to invest in Host Funds. The application takes about 5 minutes.';

  @override
  String get personalGuideBasicDetail => 'Name, date of birth and address';

  @override
  String get personalGuideExperience => 'Occupation and investment experience';

  @override
  String get personalGuideSuitability => 'Investor suitability check';

  @override
  String get personalGuidePhotos => 'Photograph your ID';

  @override
  String get personalGuideBank => 'Withdrawal account';

  @override
  String get personalGuideBankDetail =>
      'Account for distributions and repayments';

  @override
  String get personalGuideMinute => '~1 min';

  @override
  String get personalGuideTwoMinutes => '~2 min';

  @override
  String get personalGuideCamera => 'A smartphone with a camera';

  @override
  String get personalGuideSave =>
      'Use “Save draft” to save your progress and resume later.';

  @override
  String get memberProfileFlowTitle => 'Profile Information';

  @override
  String get memberProfileStep1Title => 'Step 1: Basic Info';

  @override
  String get memberProfileStep1Description =>
      'Enter your family name, given name, phonetic name, romanized name, and contact information.';

  @override
  String get memberProfileNameKanjiLabel => 'Full name';

  @override
  String get memberProfileNameKanjiHint => 'Taro Tanaka';

  @override
  String get memberProfileNameKanaLabel => 'Phonetic name';

  @override
  String get memberProfileNameKanaHint => 'TANAKA TARO';

  @override
  String get memberProfileFamilyNameLabel => 'Family name';

  @override
  String get memberProfileFamilyNameHint => 'Tanaka';

  @override
  String get memberProfileGivenNameLabel => 'Given name';

  @override
  String get memberProfileGivenNameHint => 'Taro';

  @override
  String get memberProfileFamilyNameKanaLabel => 'Family name (Kana)';

  @override
  String get memberProfileFamilyNameKanaHint => 'TANAKA';

  @override
  String get memberProfileGivenNameKanaLabel => 'Given name (Kana)';

  @override
  String get memberProfileGivenNameKanaHint => 'TARO';

  @override
  String get memberProfileFullNameRomanLabel => 'Full name (Roman, uppercase)';

  @override
  String get memberProfileFamilyNameRomanLabel =>
      'Family name (Roman, uppercase)';

  @override
  String get memberProfileFamilyNameRomanHint => 'TANAKA';

  @override
  String get memberProfileGivenNameRomanLabel =>
      'Given name (Roman, uppercase)';

  @override
  String get memberProfileGivenNameRomanHint => 'TARO';

  @override
  String get memberProfileBirthdayLabel => 'Date of birth';

  @override
  String get memberProfileBirthdayHint => 'Select your date of birth';

  @override
  String get memberProfileSexLabel => 'Sex';

  @override
  String get memberProfileSexFemale => 'Female';

  @override
  String get memberProfileSexMale => 'Male';

  @override
  String get memberProfileSexOther => 'Other';

  @override
  String get memberCountryJapan => 'Japan';

  @override
  String get memberCountryUnitedStates => 'United States';

  @override
  String get memberCountryCanada => 'Canada';

  @override
  String get memberCountrySingapore => 'Singapore';

  @override
  String get memberCountryUnitedKingdom => 'United Kingdom';

  @override
  String get memberCountryChina => 'China';

  @override
  String get memberCountryHongKong => 'Hong Kong';

  @override
  String get memberCountryTaiwan => 'Taiwan';

  @override
  String get memberCountrySouthKorea => 'South Korea';

  @override
  String get memberCountryTurkey => 'Turkey';

  @override
  String get memberCountryGermany => 'Germany';

  @override
  String get memberCountryFrance => 'France';

  @override
  String get memberCountryThailand => 'Thailand';

  @override
  String get memberCountryMalaysia => 'Malaysia';

  @override
  String get memberCountryAustralia => 'Australia';

  @override
  String get memberCountryRussia => 'Russia';

  @override
  String get memberCountryPhilippines => 'Philippines';

  @override
  String get memberCountryOther => 'Other';

  @override
  String get memberProfileNationalityLabel => 'Nationality';

  @override
  String get memberProfileDocumentExample => 'Example photo';

  @override
  String get memberProfileTaxCountryLabel => 'Country of tax residence';

  @override
  String get memberProfileTaxCountryHint => 'Japan';

  @override
  String get memberProfileUnderageTitle =>
      'This service is available only to users aged 18 or older.';

  @override
  String get memberProfileUnderageBody =>
      'Under the Real Estate Specified Joint Enterprise Act, minors cannot apply for investments.';

  @override
  String get memberProfilePhoneLabel => 'Phone number';

  @override
  String get memberProfilePhoneHint => '090-1234-5678';

  @override
  String get memberProfileStep2Title => 'Step 2: Address Info';

  @override
  String get memberProfileStep2Description =>
      'Required for identity verification.';

  @override
  String get memberProfilePostalCodeLabel => 'Postal code';

  @override
  String get memberProfilePostalCodeHint => '1000001';

  @override
  String get memberProfileAddressSearch => 'Search address';

  @override
  String get memberProfileAddressSearchPending =>
      'Address lookup will be connected in a later implementation.';

  @override
  String get memberProfileAddressSearchZipError =>
      'Please enter a 7-digit postal code.';

  @override
  String get memberProfileAddressSearchEmpty =>
      'No address was found for this postal code.';

  @override
  String get memberProfileAddressSearchSelectTitle => 'Select an address';

  @override
  String get memberProfilePrefectureLabel => 'Prefecture';

  @override
  String get memberProfileCityAddressLabel => 'City / Street address';

  @override
  String get memberProfileCityAddressHint => '1-1-1 Marunouchi, Chiyoda-ku';

  @override
  String get memberProfileStep3Title => 'Step 3: Investor Suitability';

  @override
  String get memberProfileStep3Description =>
      'We confirm your investment experience under Article 25 of the Real Estate Specified Joint Enterprise Act.';

  @override
  String get memberIndustryLabel => 'Industry';

  @override
  String get memberEmployerLabel => 'Employer';

  @override
  String get memberIndustryIt => 'IT and telecommunications';

  @override
  String get memberIndustryFinance => 'Finance and insurance';

  @override
  String get memberIndustryManufacturing => 'Manufacturing';

  @override
  String get memberIndustryRetail => 'Retail and services';

  @override
  String get memberIndustryRealEstate => 'Real estate';

  @override
  String get memberIndustryMedical => 'Healthcare and social welfare';

  @override
  String get memberIndustryPublic => 'Government and organizations';

  @override
  String get memberIndustryEducation => 'Education';

  @override
  String get memberIndustryOther => 'Other';

  @override
  String get memberProfileOccupationLabel => 'Occupation';

  @override
  String get memberProfileAnnualIncomeLabel => 'Annual income';

  @override
  String get memberProfileFinancialAssetsLabel => 'Financial assets';

  @override
  String get memberProfileInvestmentExperienceLabel =>
      'Investment experience (multiple selection allowed)';

  @override
  String get memberProfileInvestmentPurposeLabel => 'Investment purpose';

  @override
  String get memberProfileFundSourceLabel => 'Nature of investment funds';

  @override
  String get memberProfileFundSourceWarningTitle => 'Please be aware';

  @override
  String get memberProfileFundSourceWarningStandard =>
      'This product does not guarantee principal, and you may lose your full investment. Please invest only within surplus funds.';

  @override
  String get memberProfileFundSourceWarningHighRisk =>
      'This product does not guarantee principal, and you may lose your full investment. Investing with living funds or borrowed money is not recommended. Please invest within your surplus funds.';

  @override
  String get memberProfileRiskToleranceLabel => 'Risk tolerance';

  @override
  String get memberProfileStep4Title => 'Step 4: Identity Verification (eKYC)';

  @override
  String get memberProfileStep4Description =>
      'Please photograph your identity verification documents.';

  @override
  String get memberProfileDocumentGuideTitle => 'Upload document guide';

  @override
  String get memberProfileDocumentGuideBody =>
      'Please submit one of the following identity verification documents.\n\n1. Residents\n- Individual Number Card (My Number Card, front side only)\n- Residence card\n- Special Permanent Resident Certificate\n- Driver\'s license\n\n2. Non-residents\n- Government-issued photo ID from your home country\n- Passport (photo page and bearer information page)';

  @override
  String get memberProfileDocumentTypeLabel => 'Select document';

  @override
  String get memberProfilePhotoDocumentTitle => 'Photo ID (Front & Back)';

  @override
  String get memberProfilePhotoDocumentDescription => 'Tap to open the camera';

  @override
  String get memberProfilePhotoDocumentFrontTitle => 'Photo ID (Front)';

  @override
  String get memberProfilePhotoDocumentFrontDescription =>
      'Tap to upload the front side';

  @override
  String get memberProfilePhotoDocumentObliqueTitle => 'Photo ID (Angled View)';

  @override
  String get memberProfilePhotoDocumentObliqueDescription =>
      'Tilt the document so its front and thickness are visible in the same photo.';

  @override
  String get memberProfilePhotoDocumentBackTitle => 'Photo ID (Back)';

  @override
  String get memberProfilePhotoDocumentBackDescription =>
      'Tap to upload the back side';

  @override
  String get memberProfileSelfieTitle => 'Take a selfie photo';

  @override
  String get memberProfileSelfieDescription => 'Face the camera directly';

  @override
  String get memberProfileUploadDocumentPending =>
      'Document capture will be connected in a later implementation.';

  @override
  String get memberProfileUploadSelfiePending =>
      'Selfie capture will be connected in a later implementation.';

  @override
  String get memberProfileStep5RealPersonTitle =>
      'Step 5: Real-Person Verification (Liveness)';

  @override
  String get memberProfileStep5RealPersonDescription =>
      'Use the camera to complete live face verification.';

  @override
  String get memberProfileStep5RealPersonSelfieRequired =>
      'Please upload a selfie photo first.';

  @override
  String get memberProfileStep5Title => 'Step 5: Bank Account';

  @override
  String get memberProfileStep5Description =>
      'Register the bank account for distribution transfers.';

  @override
  String get memberProfileBankRegionLabel => 'Bank region';

  @override
  String get memberProfileBankNameLabel => 'Financial institution';

  @override
  String get jpBankSearch => 'Search by bank name, code or kana';

  @override
  String get jpBranchSearch => 'Search by branch name, code or kana';

  @override
  String get jpBankNoMatch => 'No matching bank found.';

  @override
  String get jpBranchManual =>
      'No matching branch. Enter the branch name and three-digit code.';

  @override
  String get jpSelectBankFirst => 'Select a bank first';

  @override
  String get memberProfileBankNameHint => 'MUFG Bank';

  @override
  String get memberProfileBranchLabel => 'Branch';

  @override
  String get memberProfileBranchHint => 'Marunouchi Branch';

  @override
  String get memberProfileAccountTypeLabel => 'Account type';

  @override
  String get memberProfileAccountNumberLabel => 'Account number';

  @override
  String get memberProfileAccountNumberHint => '1234567';

  @override
  String get memberProfileAccountHolderLabel => 'Account holder (katakana)';

  @override
  String get memberProfileAccountHolderHint => 'TANAKA TARO';

  @override
  String get memberProfileNextConsent => 'Next: Consent Confirmation';

  @override
  String get memberProfileStep6Title => 'Step 6: Consent';

  @override
  String get memberProfileStep6Description =>
      'Please review the following items and agree to all of them.';

  @override
  String get memberProfileElectronicDeliveryTitle =>
      'Electronic delivery of documents';

  @override
  String get memberProfileElectronicDeliveryBody =>
      'We will deliver the following documents required under the Real Estate Specified Joint Enterprise Act electronically in the app as PDF files instead of on paper.';

  @override
  String get memberProfileElectronicDeliveryItem1 =>
      'Pre-contract disclosure document';

  @override
  String get memberProfileElectronicDeliveryItem2 =>
      'Contract conclusion document';

  @override
  String get memberProfileElectronicDeliveryItem3 =>
      'Property management report';

  @override
  String get memberProfileElectronicDeliveryItem4 =>
      'Business and asset status documents';

  @override
  String get memberProfileElectronicDeliveryFootnote =>
      '※ You may withdraw your consent to electronic delivery at any time from Settings. After withdrawal, documents will be mailed in paper form.';

  @override
  String get memberProfileElectronicDeliveryConsent =>
      'I agree to the electronic delivery method above.';

  @override
  String get memberProfileAntiSocialTitle =>
      'Declaration of not being an anti-social force';

  @override
  String get memberProfileAntiSocialBody =>
      'I represent and warrant that I am not, now or in the future, part of any anti-social force such as organized crime groups, members, affiliates, or similar entities.';

  @override
  String get memberProfileAntiSocialConsent =>
      'I declare that I do not belong to any anti-social force.';

  @override
  String get memberProfilePrivacyConsent =>
      'I agree to the handling of personal information and the privacy policy.';

  @override
  String get memberProfileAgreeAndComplete =>
      'Agree to all and complete registration';

  @override
  String get memberProfileCompletedToast =>
      'Profile information registration is complete.';

  @override
  String get memberProfileSavingProgressMessage => 'Uploading and saving...';

  @override
  String get memberProfilePhotoUploadSuccess => 'Photo uploaded successfully.';

  @override
  String get memberProfileSelfieUploadBypassedNotice =>
      'Selfie upload is not supported in the test environment, so you can continue to the next step.';

  @override
  String get occupationEmployee => 'Company employee';

  @override
  String get occupationSelfEmployed => 'Self-employed';

  @override
  String get occupationPublicServant => 'Public servant';

  @override
  String get occupationHomemaker => 'Homemaker';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationPensioner => 'Pensioner';

  @override
  String get incomeUnder3m => 'Under JPY 3M';

  @override
  String get income3to5m => 'JPY 3M to under 5M';

  @override
  String get income5to7m => 'JPY 5M to under 7M';

  @override
  String get income7to10m => 'JPY 7M to under 10M';

  @override
  String get income5to10m => 'JPY 5M to under 10M';

  @override
  String get incomeOver10m => 'JPY 10M or more';

  @override
  String get assetsUnder1m => 'Under JPY 1M';

  @override
  String get assets1to3m => 'JPY 1M to under 3M';

  @override
  String get assets3to5m => 'JPY 3M to under 5M';

  @override
  String get assets1to5m => 'JPY 1M to under 5M';

  @override
  String get assets5to10m => 'JPY 5M to under 10M';

  @override
  String get assets10to30m => 'JPY 10M to under 30M';

  @override
  String get assetsOver10m => 'JPY 10M or more';

  @override
  String get assetsOver30m => 'JPY 30M or more';

  @override
  String get purposeAssetGrowth => 'Asset growth';

  @override
  String get purposeDividendIncome => 'Regular income from distributions';

  @override
  String get purposeIdleFunds => 'Managing surplus cash';

  @override
  String get purposeDiversification => 'Portfolio diversification';

  @override
  String get fundSourceSurplus => 'Surplus funds with no impact on daily life';

  @override
  String get fundSourceLivingFunds => 'Part of living expenses';

  @override
  String get fundSourceBorrowed => 'Borrowed money';

  @override
  String get riskToleranceAcceptLoss =>
      'I understand and can tolerate principal loss.';

  @override
  String get riskToleranceLowRisk => 'I only want low-risk investments.';

  @override
  String get riskToleranceHighRisk =>
      'I can tolerate high-risk, high-return investments.';

  @override
  String get documentTypeDriversLicense => 'Driver\'s license';

  @override
  String get documentTypeMyNumber => 'My Number card';

  @override
  String get documentTypeResidenceCard => 'Residence card';

  @override
  String get documentTypePassport => 'Passport';

  @override
  String get documentTypeOther => 'Other personal ID';

  @override
  String get accountTypeOrdinary => 'Ordinary';

  @override
  String get accountTypeChecking => 'Checking';

  @override
  String get prefectureTokyo => 'Tokyo';

  @override
  String get prefectureOsaka => 'Osaka';

  @override
  String get prefectureKanagawa => 'Kanagawa';

  @override
  String get prefectureAichi => 'Aichi';

  @override
  String get prefectureFukuoka => 'Fukuoka';

  @override
  String get memberProfileExperienceStocks => 'Stocks / ETF';

  @override
  String get memberProfileExperienceMutualFunds => 'Mutual funds';

  @override
  String get memberProfileExperienceRealEstate => 'Real estate investment';

  @override
  String get memberProfileExperienceRealEstateCrowdfunding =>
      'Real estate crowdfunding / FTK';

  @override
  String get memberProfileExperienceBonds => 'Bonds';

  @override
  String get memberProfileExperienceFxCrypto => 'FX / Crypto assets';

  @override
  String get memberProfileExperienceNone => 'No investment experience';

  @override
  String get identityAuthPageTitle => 'Identity Verification';

  @override
  String get identityAuthPageDescription =>
      'Use facial verification to complete real-person authentication for security-sensitive actions.';

  @override
  String get identityAuthStartAction => 'Start verification';

  @override
  String get identityAuthAlreadyVerified =>
      'Identity verification is already completed.';

  @override
  String get identityAuthVerifySuccess => 'Identity verification succeeded.';

  @override
  String get identityAuthVerifyFailed =>
      'Identity verification failed. Please try again.';

  @override
  String get identityAuthCollectFailed =>
      'Face capture failed. Please try again.';

  @override
  String get identityAuthLivenessNotConfigured =>
      'Liveness collector is not configured.';

  @override
  String get identityAuthBiometricNotConfigured =>
      'Biometric authentication is not configured.';

  @override
  String get identityAuthSensitiveBlocked =>
      'Unable to continue this sensitive action.';

  @override
  String get identityAuthCameraPermissionRequired =>
      'Allow camera access to continue face verification.';

  @override
  String get identityAuthCameraPermissionSettingsRequired =>
      'Open system settings and allow camera access to continue face verification.';

  @override
  String get permissionSettingsTitle => 'Permission required';

  @override
  String get permissionSettingsCameraMessage =>
      'Camera access is disabled. Open system settings and allow camera access.';

  @override
  String get permissionSettingsPhotosMessage =>
      'Photo library access is disabled. Open system settings and allow photo access.';

  @override
  String get permissionSettingsLocationMessage =>
      'Location access is disabled. Open system settings and allow location access.';

  @override
  String get identityAuthBaiduLicenseMissing =>
      'Baidu face SDK license is missing.';

  @override
  String get xAccountServiceName => 'X account';

  @override
  String get xAccountSettingsTitle => 'X account connection';

  @override
  String get xAccountStatusDisconnected => 'Not connected';

  @override
  String get xAccountStatusConnecting => 'Waiting for authorization';

  @override
  String get xAccountStatusConnected => 'Connected';

  @override
  String get xAccountConnectAction => 'Connect X account';

  @override
  String get xAccountSecurityDescription =>
      'Authorization is completed on X. StellaVia does not receive your X password, and your authorization token is managed securely by the server.';

  @override
  String get xAccountAuthorizationOpenFailed =>
      'Unable to open X authorization.';

  @override
  String get xAccountConnectionFailed =>
      'Unable to update the X account connection.';

  @override
  String get xAccountConnectedNotice => 'X account connected.';

  @override
  String get xAccountDisconnectAction => 'Disconnect';

  @override
  String get xAccountDisconnectConfirmTitle => 'Disconnect X account?';

  @override
  String get xAccountDisconnectConfirmBody =>
      'After disconnecting, KIZUNARK posts can no longer sync to X. You can reconnect later.';

  @override
  String get xAccountDisconnectedNotice => 'X account disconnected.';

  @override
  String get xAccountDisconnectFailed => 'Unable to disconnect the X account.';

  @override
  String get kizunarkXConnectionPromptTitle => 'Connect your X account?';

  @override
  String get kizunarkXConnectionPromptBody =>
      'Connect X to optionally sync content you publish in KIZUNARK on the StellaVia app. You can choose whether to sync each time you post.';

  @override
  String get kizunarkXConnectionLaterAction => 'Not now';

  @override
  String get kizunarkXConnectionAction => 'Connect X';

  @override
  String get kizunarkXSyncLabel => 'Sync to X';

  @override
  String get kizunarkXSyncConnectedDescription =>
      'Also publish this post to your connected X account.';

  @override
  String get kizunarkXSyncDisconnectedDescription =>
      'Connect an X account to enable syncing.';

  @override
  String get commonCopy => 'Copy';

  @override
  String get inviteFriendsTitle => 'Invite friends';

  @override
  String get inviteFriendsHeroTitle => 'Invite friends to StellaVia';

  @override
  String get inviteFriendsHeroDescription =>
      'Invite your friends and embark on a rewarding investment journey together.';

  @override
  String get inviteFriendsCountLabel => 'friends invited so far';

  @override
  String get inviteFriendsCodeLabel => 'Invitation code';

  @override
  String get inviteFriendsCodeDescription =>
      'Enter this invitation code when creating an account.';

  @override
  String get inviteFriendsLinkLabel => 'Invitation link';

  @override
  String get inviteFriendsLinkDescription =>
      'Use this URL to create an account.';

  @override
  String get inviteFriendsCodeCopied => 'Invitation code copied.';

  @override
  String get inviteFriendsLinkCopied => 'Invitation link copied.';

  @override
  String get inviteFriendsShareAction => 'Share with friends';

  @override
  String get inviteFriendsShareHint => 'Choose an app to send your invitation.';

  @override
  String get inviteFriendsShareTitle => 'Invitation to StellaVia';

  @override
  String inviteFriendsShareMessage(String inviteCode, String inviteLink) {
    return 'Would you like to enjoy new experiences together on StellaVia?\n\nInvitation code: $inviteCode (enter when registering with the StellaVia App)\nRegister here: $inviteLink';
  }

  @override
  String get inviteFriendsShareUnavailable =>
      'Sharing is not available on this device.';

  @override
  String get inviteFriendsLoadErrorTitle => 'Unable to load your invitation';

  @override
  String get inviteFriendsLoadErrorDescription =>
      'Check your connection and try again.';

  @override
  String get inviteFriendsForbiddenTitle => 'Invitations are not available';

  @override
  String get inviteFriendsForbiddenDescription =>
      'Your current account does not have permission to use the friend invitation feature.';

  @override
  String get inviteFriendsReturnToSettings => 'Back to settings';

  @override
  String get inviteFriendsRequestErrorTitle =>
      'Unable to display your invitation';

  @override
  String get inviteFriendsRequestErrorDescription =>
      'The invitation service is temporarily unavailable. Please try again later.';

  @override
  String homeMemberGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeMemberIntro =>
      'Your investments and host miles, all in one place.';

  @override
  String get homeMemberHeroTitle => 'Turn investments into journeys.';

  @override
  String get homeMemberHeroBody =>
      'Bring your next journey closer with host miles.';

  @override
  String get homeQuickActionsTitle => 'Quick actions';

  @override
  String get homeFindFunds => 'Explore funds';

  @override
  String get homeFindHotels => 'Explore hotels';

  @override
  String get homeHostMiles => 'Host miles';

  @override
  String get homeMembershipExample => 'Sample membership details and balances';

  @override
  String get homeViewReservations => 'View reservations';

  @override
  String get homeViewHeldFunds => 'View my funds';

  @override
  String get homeBookWithMiles => 'Book with miles';

  @override
  String get homeGuestBenefitsTitle => 'Host benefits';

  @override
  String get homeGuestBenefitsBody =>
      'Peace of mind for tomorrow. Joy for today.';

  @override
  String get bannerFeatures => 'Service features';

  @override
  String get featuresInvestmentKicker => 'Why STELLAVIA — Investment';

  @override
  String get featuresStayKicker => 'Why STELLAVIA — Hotel Stay';

  @override
  String get featuresFaqEyebrow => 'FAQ';

  @override
  String get featuresDetailTitle => 'STELLAVIA features';

  @override
  String get featuresFuture1Title =>
      'Become a hotel Host from ¥10,000 per unit';

  @override
  String get featuresFuture1Body =>
      'Invest in Host Funds from ¥10,000 per unit. Start investing in hotels with a small amount, without needing substantial capital.';

  @override
  String get featuresFuture2Title =>
      'Grow future assets without daily trading decisions';

  @override
  String get featuresFuture2Body =>
      'Expected yield and operating period are clearly stated at fundraising, so you can aim for medium- to long-term wealth building without watching the market to decide when to buy or sell.';

  @override
  String get featuresFuture3Title => 'Early exit also possible with no fees';

  @override
  String get featuresFuture3Body =>
      'Receive monthly distributions while also being able to exit early with no fees. Adjust your investment plan flexibly as your life plans change.';

  @override
  String get featuresFutureNote =>
      '* Yields and operating periods are estimates and do not guarantee future performance. * Profits and losses may fluctuate due to real estate market conditions and other factors. * Monthly distributions apply only to income-gain-type eligible funds. Distributions are made only when the fund generates a profit. * A sale is possible only when a buyer is found; liquidity is not guaranteed. * “No fees” refers to transfer fees received by our company.';

  @override
  String get featuresNow1Title =>
      'Hold your investment and earn Host Miles monthly';

  @override
  String get featuresNow1Body =>
      'Earn Host Miles for hotel stays every month based on your Host Fund balance. Earning rates and booking windows vary by rank.';

  @override
  String get featuresNow2Title => 'Book hotels with Host Miles';

  @override
  String get featuresNow2Body =>
      'Use accumulated Host Miles to book STELLAVIA hotels. Enjoy not only investment returns, but the experience of travel today.';

  @override
  String get featuresNow3Title =>
      'Stay at your booked hotel and experience it firsthand';

  @override
  String get featuresNow3Body =>
      'Stay at a hotel you invested in or booked, and experience its appeal firsthand—beyond numbers and photos.';

  @override
  String get featuresNowNote =>
      '* The Host Miles program may be changed in the future. * Check My Page for your current rank and mileage earning rate.';

  @override
  String get featuresFaqTitle => 'FAQ';

  @override
  String get featuresFaqCta => 'See all FAQs';

  @override
  String get featuresFaq1Q => 'What kind of service is STELLAVIA?';

  @override
  String get featuresFaq1A =>
      'A service that lets you invest in hotel-focused Host Funds from ¥10,000 per unit. In addition to distributions, its key feature is Host Benefits, which earns Host Miles for hotel stays based on your assets under management.';

  @override
  String get featuresFaq2Q => 'Is there a fee to register as a Host?';

  @override
  String get featuresFaq2A => 'Host registration is free.';

  @override
  String get featuresFaq3Q => 'How much do I need to start investing?';

  @override
  String get featuresFaq3A => 'You can invest from ¥10,000 per unit.';

  @override
  String get featuresFaq4Q => 'How do I earn Host Miles?';

  @override
  String get featuresFaq4A =>
      'Each month, Host Miles are earned by applying your rank rate (0.5–0.6% monthly) to your total assets under management across all funds.';

  @override
  String get featuresFaq5Q => 'How do I book with Host Miles?';

  @override
  String get featuresFaq5A =>
      'From “Hotels You Can Stay At” on My Page, choose an available date, number of guests, and room. Your booking is confirmed when the miles are used, and a confirmation email is sent immediately.';

  @override
  String get featuresReturnsFutureH => 'Aim for investment returns';

  @override
  String get featuresReturnsFutureBody =>
      'Invest in host funds with expected annual yields of 6–10%. Build medium- to long-term wealth without watching the market to decide when to buy or sell.';

  @override
  String get featuresReturnsFutureNote =>
      '* Expected annual yields vary by Host Fund offering and do not guarantee future performance. * Returns may fluctuate due to real estate market conditions and other factors.';

  @override
  String get featuresReturnsNowH => 'Travel with Host Miles';

  @override
  String get featuresReturnsNowBody =>
      'Use your Host Miles to book STELLAVIA hotels and enjoy the experience of travel today.';

  @override
  String get benefitsStoriesEn => 'EARNING MILEAGE';

  @override
  String get benefitsStory1Label => 'STORY 01';

  @override
  String get benefitsStory1TagAmount => 'Investment ¥100,000';

  @override
  String get benefitsStoryTerm => 'Term 12 months';

  @override
  String get benefitsStory1Step2Sub => 'In progress';

  @override
  String get benefitsStory2Label => 'STORY 02';

  @override
  String get benefitsStory2TagAmount => 'Investment ¥100,000 + ¥1,000,000';

  @override
  String get benefitsStory2RankUp => 'RANK UP ↑';

  @override
  String get benefitsStepEndSub => 'Completed';

  @override
  String get benefitsResultRankLabel => 'Rank';

  @override
  String get benefitsAssetLabel => 'Portfolio value';

  @override
  String get benefitsMilesUnit => 'miles';

  @override
  String get benefitsFundA => 'Fund A';

  @override
  String get benefitsFundB => 'Fund B';

  @override
  String get benefitsSimEyebrow => 'SIMULATION';

  @override
  String get benefitsSimLead =>
      'Enter an investment amount to estimate your distributions and Host Miles.';

  @override
  String get benefitsStoriesJp => 'How Host Miles Accumulate';

  @override
  String get benefitsStoriesLead =>
      'See how Host Miles and rank change with two different investment styles.';

  @override
  String get benefitsStoriesNote =>
      '* Miles are estimates. Rank and earn rate depend on AUM.';

  @override
  String get benefitsTotalMilesLabel => 'Total miles earned';

  @override
  String get benefitsMonth1Full => 'Month 1';

  @override
  String get benefitsMonth6Full => 'Month 6';

  @override
  String get benefitsMonth12Full => 'Month 12';

  @override
  String get benefitsMilesPerMonth => 'miles / mo';

  @override
  String get benefitsStory1Title => 'Start small with ¥100,000';

  @override
  String get benefitsStory2Title => 'Add more and rank up';

  @override
  String get benefitsStory1Step1Action => 'Invest ¥100,000';

  @override
  String get benefitsStory1Step2Action => 'Miles every month';

  @override
  String get benefitsStory1Step3Action => '¥100,000 + returns';

  @override
  String get benefitsStory2Step2Action => 'Add ¥1,000,000';

  @override
  String get benefitsStory2Step3Action => '¥1,100,000 + returns';

  @override
  String get benefitsAfter12Months => 'AFTER 12 MONTHS';

  @override
  String get homeLearnService => 'View service details';

  @override
  String get homeSimulationTitle =>
      'How many nights could your investment bring?';

  @override
  String get homeRankTitle => 'More investment. More journeys.';

  @override
  String get homeRankDetails => 'Explore membership ranks';

  @override
  String get homeRegisterFree => 'Join for free';

  @override
  String get homeFeaturePreparing => 'Coming soon.';

  @override
  String get homeMilesUnavailable => 'Miles balance is unavailable.';

  @override
  String get homeMemberEyebrow => 'YADONUSHI MEMBER';

  @override
  String get homeGuestEyebrow => 'やどぬし';

  @override
  String get homeSimulationEyebrow => 'MILE SIMULATION';

  @override
  String get homeRankEyebrow => 'RANK';

  @override
  String get homeServiceTitle => 'About Host Benefits';

  @override
  String get homeServiceAboutEyebrow => 'WHY STELLAVIA';

  @override
  String get homeServiceAboutTitle =>
      'Grow future security, and enrich life today.';

  @override
  String get homeServiceVideoPending => 'Video coming soon';

  @override
  String get homeServiceAboutBody =>
      'Rather than sacrificing today for the future, grow your assets while enjoying the present with family, your partner, and the people who matter. By investing in Host Funds, you can earn investment returns as well as “Host Miles” for hotel stays through our Host Benefits program. This is STELLAVIA’s new approach to investing.';

  @override
  String get homeServiceBenefitsEyebrow => 'HOST BENEFITS';

  @override
  String get homeServiceBenefitsTitle => 'Travel with Host Benefits';

  @override
  String get homeServiceBenefitsBody =>
      'Host Benefits are exclusive benefits for Hosts, with Host Miles added monthly based on the balance of your Host Funds. Use your accumulated Host Miles to book STELLAVIA hotels and travel. The longer you invest, the more choices and freedom you gain. This is STELLAVIA’s Host Benefits program.';

  @override
  String get homeServiceReturnsEyebrow => 'TWO RETURNS';

  @override
  String get homeServiceReturnsTitle => 'Two kinds of returns from investing.';

  @override
  String get homeServiceFutureEyebrow => 'FUTURE';

  @override
  String get homeServiceFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get homeServiceFinancialTitle => 'Investing that grows the future';

  @override
  String get homeServiceFinancialBody =>
      'Invest in Host Funds from ¥10,000 per unit. Compare each fund’s expected yield and investment term. Actual returns are not guaranteed.';

  @override
  String get homeServiceNowEyebrow => 'NOW';

  @override
  String get homeServiceExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get homeServiceExperienceTitle => 'Travel enriches life today';

  @override
  String get homeServiceExperienceBody =>
      'Use accumulated Host Miles to book STELLAVIA hotels. Enjoy not only investment returns, but the experience of travel today.';

  @override
  String get homeRankDetailTitle =>
      'The more you invest, the further you travel.';

  @override
  String get homeRankDetailBody =>
      'Five rank levels based on your assets under management. As your rank rises, your Host Miles earning rate increases, your booking window expands, and your miles remain valid longer. The longer you continue, the more freedom you have to travel.';

  @override
  String get homeRankEligibilityNote =>
      '* The displayed AUM is the total of all holdings. Rank and host-mile issuance are calculated only from investments in funds whose offering started on or after the Host Mile Service Terms effective date (December 1, 2026); funds that began offering before that date are excluded.';

  @override
  String get homeRankDraftNotice =>
      'Internal draft for discussion. Earning rates have not been published. The program and terms will be finalized following legal review; figures and conditions may change.';

  @override
  String get homeRankProvisionalLabel => 'Host rank (provisional)';

  @override
  String get homeRankInvestmentLabel => 'Outstanding balance';

  @override
  String get homeRankRegularRange => 'Below ¥500,000';

  @override
  String get homeRankBronzeRange => '¥500,000 to below ¥2,000,000';

  @override
  String get homeRankSilverRange => '¥2,000,000 to below ¥5,000,000';

  @override
  String get homeRankGoldRange => '¥5,000,000 to below ¥10,000,000';

  @override
  String get homeRankMasterRange => '¥10,000,000 or more';

  @override
  String get homeRankRateLabel => 'Monthly host-mile earning rate';

  @override
  String get homeRankValidityLabel => 'Host-mile validity';

  @override
  String get homeRankBookingLabel => 'Hotel reservations';

  @override
  String get homeRankAdvanceLabel => 'Advance booking window (check-in)';

  @override
  String get homeRankRoomsLabel => 'Concurrent reservations';

  @override
  String homeRankMonths(int count) {
    return '$count months';
  }

  @override
  String homeRankAdvanceMonths(int count) {
    return 'From $count months before check-in';
  }

  @override
  String homeRankRooms(int count) {
    return 'Up to $count rooms';
  }

  @override
  String get homeServiceStartEyebrow => 'HOW TO START';

  @override
  String get homeServiceStartTitle => 'How to start with STELLAVIA';

  @override
  String get homeServiceStep1Title => 'Register as a Host for free';

  @override
  String get homeServiceStep1Body =>
      'Register easily anytime, anywhere, using only your smartphone.';

  @override
  String get homeServiceStep2Title => 'Choose a Host Fund';

  @override
  String get homeServiceStep2Body =>
      'Review the estimated yield and operating period, then choose a Host Fund.';

  @override
  String get homeServiceStep3Title => 'Earn Host Miles';

  @override
  String get homeServiceStep3Body =>
      'Host Miles are added every month based on your balance and rank.';

  @override
  String get homeServiceStep4Title => 'Stay at hotels';

  @override
  String get homeServiceStep4Body =>
      'Use your Host Miles to book a STELLAVIA hotel.';

  @override
  String get homeServiceMemberNote =>
      'Existing full members can go straight to choosing a fund.';

  @override
  String get hotelHomeTitle => 'Hotels';

  @override
  String get hotelHomeDatesGuests => 'Dates · Guests';

  @override
  String get hotelHomeArea => 'Area';

  @override
  String hotelHomeResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Available hotels · $countString';
  }

  @override
  String get hotelMilesEntryDescription =>
      'Book eligible hotels based on your rank and balance';

  @override
  String get hotelMilesTitle => 'Stay with host miles';

  @override
  String get hotelMilesDescription =>
      'Discover hotels and dates available for your membership rank.';

  @override
  String get hotelMilesPreview =>
      'Design preview · Sample data. Booking is not available yet.';

  @override
  String get hotelMilesRooms => 'Rooms you can still book';

  @override
  String hotelMilesRoomValue(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString rooms';
  }

  @override
  String get hotelMilesAdvanceNotice =>
      'BRONZE members can book from 3 months before check-in. Dates outside this period are unavailable.';

  @override
  String get hotelMilesEligibleHotels => 'Eligible hotels';

  @override
  String hotelMilesEligibility(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Host miles eligible · $countString miles / night';
  }

  @override
  String get hotelMilesSelectHotel => 'Select this hotel';

  @override
  String hotelMilesPerNight(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString miles/night';
  }

  @override
  String get hotelMilesChoose => 'Choose hotel and dates';

  @override
  String get hotelMilesSampleName => 'Hakuba MIZUHO';

  @override
  String get hotelMilesSampleLocation => 'Hakuba · Nagano';

  @override
  String get homeDataLoadError => 'Unable to refresh data.';

  @override
  String homeMilesBalanceLabel(String balance) {
    return 'Available host miles: $balance';
  }

  @override
  String homeRankRangeBetween(String minimum, String maximum) {
    return '$minimum – $maximum';
  }

  @override
  String homeRankRangeFrom(String minimum) {
    return '$minimum or more';
  }

  @override
  String get homeRankLabel => 'Host rank';

  @override
  String get homeRankRulesEmpty => 'Unable to load rank information.';

  @override
  String get simResultTitle => 'Simulation result';

  @override
  String get simHotelPriceNote =>
      '※ Miles shown are the lowest estimate among dates bookable within the next year. Actual miles required vary by stay date, room type, and availability.';

  @override
  String get simResultEyebrow => 'RESULT';

  @override
  String get simReadyToRun =>
      'Enter conditions and tap\nSimulate to see estimated\ndividends and Host Benefits.';

  @override
  String get simConditionsChanged =>
      'Conditions changed. Please simulate again.';

  @override
  String get simRunAction => 'Simulate';

  @override
  String get simPointsHotelsTitle => 'Hotels you can book with current miles';

  @override
  String get simPointsHotelsEmpty => 'No hotels available with current miles';

  @override
  String simPointsHotelStay(String points, int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: 'About $nights nights',
      one: 'About 1 night',
    );
    return 'From $points miles per night · $_temp0';
  }

  @override
  String get simFundTermsUnavailable =>
      'Fund terms are unavailable for this estimate.';

  @override
  String get simTitle => 'Simulation';

  @override
  String get simInvestment => 'Investment';

  @override
  String get simTenThousandYen => '× ¥10,000';

  @override
  String get simAmountMinimum => '¥10,000 (1 unit)';

  @override
  String get simAmountMaximum => '¥50,000,000';

  @override
  String get simAnnualRate => 'Expected yield (p.a.)';

  @override
  String get simTerm => 'Term';

  @override
  String get simMonthsUnit => 'months';

  @override
  String get simDividendType => 'Dividend type';

  @override
  String get simIncome => 'Income';

  @override
  String get simCapital => 'Capital';

  @override
  String get simMonthlyPayment => 'Monthly';

  @override
  String get simMaturityPayment => 'At maturity';

  @override
  String get simMonthlyDividend => 'Monthly dividend';

  @override
  String get simTermDividend => 'Dividend (lump sum)';

  @override
  String get simTotalReceived => 'Total received';

  @override
  String get simEarnedMiles => 'Total miles';

  @override
  String simMiles(String value) {
    return '$value miles';
  }

  @override
  String get simEstimateNote =>
      '* Yields and operating periods are estimates and do not guarantee future performance.\n* The Host Miles program may be changed in the future.\n* This simulation is an estimate. Miles required for a stay are based on current rates and vary by hotel and season.\n* The displayed rank and Host Miles are estimates for a first-time investment. Check My Page for your current rank and earning rate.';

  @override
  String get simRegister => 'Register free to get started';

  @override
  String get simTotalDividend => 'Total dividends';

  @override
  String get simFinancialTitle => 'Dividend';

  @override
  String get simExperienceTitle => 'Host Benefits';

  @override
  String get simRank => 'Rank';

  @override
  String get simMonthlyRateLabel => 'monthly';

  @override
  String get simMonthlyMiles => 'Miles / month';

  @override
  String get simTiming => 'Timing';

  @override
  String simTimingIncome(int months) {
    return 'Monthly + principal repaid after $months months';
  }

  @override
  String simTimingCapital(int months) {
    return 'All after $months months (principal + dividend)';
  }

  @override
  String get simFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get simExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get hotelMilesLogin => 'Log in to view Host Benefits';

  @override
  String get hotelMilesBookingPending =>
      'Browse hotels here. Host Miles booking is coming soon.';

  @override
  String get hotelMilesDateIneligible =>
      'Host Miles do not apply to the selected dates';

  @override
  String get hotelMilesDateEligible => 'Host Miles apply to the selected dates';

  @override
  String get hotelMilesRequiredUnknown => 'Required miles: —';

  @override
  String hotelMilesAdvanceMonths(int months) {
    return 'Your rank allows booking up to $months months before check-in.';
  }

  @override
  String get hotelMilesLoadMore => 'Load more';

  @override
  String get myPageChartAssets => 'Assets';

  @override
  String get myPageChartAvailable => 'Available balance';

  @override
  String get myPageChartCashHint =>
      'Standby cash for deposits, withdrawals, and investments';

  @override
  String get hostManageDividendYenUnit => '(Unit: ¥)';

  @override
  String get myPageChartDividendUnit => '(Unit: ¥1,000)';

  @override
  String get myPageChartMilesBalance => 'Host mile balance';

  @override
  String get myPageMilesHistoryUnit => 'mile';

  @override
  String get manageTierRoomsHint =>
      'Maximum rooms you can book at once. The quota returns after checkout.';

  @override
  String manageMilesPrevMonth(String ym) {
    return '$ym (last month)';
  }

  @override
  String manageMilesThisMonth(String ym) {
    return '$ym (this month)';
  }

  @override
  String manageMilesNextMonth(String ym) {
    return '$ym (next month)';
  }

  @override
  String get manageMilesEarnedDone => 'Host miles (earned)';

  @override
  String get manageMilesEarnedPlan => 'Host miles (expected)';

  @override
  String get manageMilesCumulative => 'Cumulative host miles';

  @override
  String get manageTierCumulativeMiles => 'Cumulative miles';

  @override
  String get myPageMilesHistoryLink => 'Mile history';

  @override
  String get myPageMilesHistoryTitle => 'Host mile history';

  @override
  String myPageMilesHistoryCount(int count) {
    return 'Latest $count';
  }

  @override
  String get myPageMilesHistoryEmpty => 'No mile history yet';

  @override
  String get myPageMilesHistoryError => 'Failed to load mile history';

  @override
  String get myPageMilesHistoryFirstInvestEarn => 'First fund campaign';

  @override
  String get myPageMilesHistoryFirstIdentifyEarn =>
      'Investor registration campaign';

  @override
  String get myPageMilesHistoryRefund => 'Returned';

  @override
  String get myPageMilesHistoryEarn => 'Earned';

  @override
  String get myPageMilesHistoryUse => 'Used';

  @override
  String get myPageMilesHistoryExpired => 'Expired';

  @override
  String get myPageMilesHistoryOther => 'Other';

  @override
  String get hostMilesNoExpiry => 'No expiry';

  @override
  String myPageMilesHistoryExpiryDate(String date) {
    return 'Expires: $date';
  }

  @override
  String get myPageMilesHistoryNext => 'Next';

  @override
  String get myPageMilesHistoryPrev => 'Previous';

  @override
  String get hostManageFundExpectDisclaimer =>
      '*Future redemptions and dividends are not guaranteed.';

  @override
  String get hostManageFundExpectPrincipalUnit => '(unit: ¥10,000)';

  @override
  String get hostManageResidencyUnknown =>
      'Your residency could not be confirmed. Deposit account details are unavailable.';

  @override
  String get hostManageOverseasBankEmpty =>
      'No overseas deposit account is available for this fund.';

  @override
  String get hostManageFundBankEmpty => 'No transfer account available';

  @override
  String get hostManageBankFee =>
      '※ Transfer fees are borne by the customer. Please make sure the amount credited after fees is not short of your application amount.';

  @override
  String get hostManageFundTabApplying => 'Applying';

  @override
  String get hostManageFundTabPending => 'Awaiting deposit';

  @override
  String get hostManageFundTabBeforeOperation => 'Before operation';

  @override
  String get hostManageFundEmptyBeforeOperation =>
      'No funds awaiting operation';

  @override
  String get hostManageFundTabRunning => 'In operation';

  @override
  String get hostManageFundTabRedeem => 'Redemption / dividends due';

  @override
  String get hostManageFundTabDividend => 'Dividend history';

  @override
  String get hostManageFundEmptyHint =>
      'Browse host funds and apply for a fund that interests you.';

  @override
  String get hostManageFundPendingHint =>
      'Applications awaiting payment will appear here.';

  @override
  String get hostManageFundWithdraw => 'Withdraw application';

  @override
  String get hostManageFundOperatingUnits => 'Units in operation';

  @override
  String get hostManageFundDistribution => 'Distribution details';

  @override
  String get hostManageFundEmptyApplying => 'No funds currently in application';

  @override
  String get hostManageFundEmptyPending => 'No funds awaiting deposit';

  @override
  String get hostManageFundEmptyRunning => 'No funds currently in operation';

  @override
  String get hostManageFundEmptyDividend => 'No dividend history yet';

  @override
  String get hostManageFundExpectTotal => 'Total';

  @override
  String get hostManageFundExpectPrincipal => 'Expected redemption';

  @override
  String get hostManageFundExpectBenefit => 'Expected dividend';

  @override
  String get hostManageFundThisMonth => 'This month';

  @override
  String get hostManageFundNextMonth => 'Next month';

  @override
  String get hostManageFundBankAccount => 'Transfer account';

  @override
  String get hostManageFundBankConfirm => 'View transfer account';

  @override
  String get hostManageFundDepositDue => 'Deposit deadline';

  @override
  String get hostManageFundDividendDate => 'Date';

  @override
  String get hostManageFundDividendAmount => 'Dividend';

  @override
  String get hostManageFundDividendReceived => 'Received';

  @override
  String get hostManageFundDividendReceivedHint =>
      'Amount after withholding tax is deducted from the dividend.';

  @override
  String get hostManageFundYieldFloating => 'Floating return';

  @override
  String hostManageFundYieldFixedFloating(String pct) {
    return '$pct% + floating return';
  }

  @override
  String get hostManageFundMonthUnit => 'months';

  @override
  String get hostManageFundApplyAmount => 'Amount applied';

  @override
  String get hostManageFundApplyUnits => 'Units applied';

  @override
  String get hostManageFundExpectRange1y => 'Next 1 year';

  @override
  String get hostManageFundExpectRange3y => 'Next 3 years';

  @override
  String get hostManageFundExpectRange5y => 'Next 5 years';

  @override
  String get hostManageFundName => '基金名稱';

  @override
  String get hostManageFundYield => 'Expected yield';

  @override
  String get hostManageFundPeriod => 'Term';

  @override
  String get hostManageGoFundList => 'View fund list';

  @override
  String get myPageChartOperating => 'Operating balance';

  @override
  String get myPageChartDividends => 'Cumulative dividends';

  @override
  String get myPageChartMiles => 'Host Miles';

  @override
  String get myPageChartMileUnit => 'mile';

  @override
  String get myPageChartYenUnit => 'JPY';

  @override
  String get myPageChartRange => 'Time range';

  @override
  String myPageChartYears(int years) {
    return 'Last $years years';
  }

  @override
  String get myPageChartLoadFailed => 'Unable to load data';

  @override
  String get myPageChartEmpty => 'No data for this period';

  @override
  String get myPageRankAbout => 'About ranks';

  @override
  String get myPageMembershipMonthlyRate => 'Monthly miles rate';

  @override
  String get myPageRankAumNote =>
      '(Excludes investments made through November 2026)';

  @override
  String get myPageRankRate => 'Miles earning rate';

  @override
  String get myPageRankMax => 'Highest rank reached';

  @override
  String get myPageNextRankTitle => 'Next rank';

  @override
  String get myPageNextRankBalance => 'Additional invested balance';

  @override
  String get myPageAssetMenu => 'Assets and investments';

  @override
  String get myPageSupportMenu => 'Member information and support';

  @override
  String get myPageAccountSettings => 'Account, card and security settings';

  @override
  String get myPageFaqContact => 'FAQ and contact';

  @override
  String get myPageIdentityDone => 'Identity verified';

  @override
  String get myPageIdentityIncomplete => 'Verification incomplete';

  @override
  String get myPageRankGap => 'Operating balance needed for next rank';

  @override
  String get myPageRankRoomUnit => 'rooms';

  @override
  String get myPageRankBooked => 'Booked';

  @override
  String get myPageRankExpiring => 'Expiring soon';

  @override
  String get myPageRankExpiryTitle => 'Host Miles expiry';

  @override
  String get myPageRankExpiryEmpty => 'No Host Miles are scheduled to expire.';

  @override
  String get mainTabBookings => 'Bookings';

  @override
  String myPageAssetGreeting(String name) {
    return 'Assets for $name';
  }

  @override
  String get myPageAssetHelper =>
      'View your total assets and host miles together.';

  @override
  String get myPageHideAmounts => 'Hide amounts';

  @override
  String get myPageShowAmounts => 'Show amounts';

  @override
  String get hotelManagementUnpaidOrders => 'Reservations awaiting payment';

  @override
  String get hotelManagementNoUnpaidOrders =>
      'You have no reservations awaiting payment.';

  @override
  String get hotelManagementConcurrent => 'Concurrent miles bookings';

  @override
  String hotelManagementRoomQuota(String used, String max) {
    return '$used / $max rooms';
  }

  @override
  String get hotelManagementCapacity => 'Concurrent reservations';

  @override
  String get hotelManagementCapacityHint =>
      'Booking limit for your current tier';

  @override
  String get hotelManagementNextTrip => 'Book your next trip';

  @override
  String get hotelManagementNextTripHint => 'Find hotels accepting host miles';

  @override
  String get hotelManagementLoadFailed => 'Unable to load reservation counts';

  @override
  String get hotelDetailMilesQuoteAfterSelection =>
      'Select rooms to quote miles';

  @override
  String get hotelDetailDecreaseRoom => 'Remove a room';

  @override
  String get hotelDetailIncreaseRoom => 'Add a room';

  @override
  String get hotelDetailSelection => 'Selection';

  @override
  String get hotelDetailRequiredMiles => 'Total miles required';

  @override
  String get hotelDetailStayTotal => 'Total stay price';

  @override
  String get hotelDetailEstimatedMiles => 'Estimated miles after booking';

  @override
  String get hotelDetailEstimatedRooms =>
      'Estimated room allowance after booking';

  @override
  String hotelRoomExtraGuests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extra guests',
      one: '1 extra guest',
    );
    return '$_temp0';
  }

  @override
  String hotelRoomExtraGuestsMiles(int count, String miles) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count extra guests',
      one: '1 extra guest',
    );
    return '$_temp0, +$miles miles';
  }

  @override
  String get hotelDetailNoVacancy => 'Sold out';

  @override
  String get hotelDetailRoomAllowanceUsed => 'No room allowance remaining';

  @override
  String hotelDetailMilesShortfall(String amount) {
    return 'You need $amount more miles to add a room.';
  }

  @override
  String get hotelDetailEstimateNotice =>
      'These are estimates. Miles and room allowance are updated when the booking is confirmed.';

  @override
  String get hotelBookWithoutMiles => 'Book without miles';

  @override
  String get hotelAcceptCancellationPolicy =>
      'I agree to the cancellation policy';

  @override
  String get hotelCancellationPolicyUnavailable =>
      'The cancellation policy could not be loaded.';

  @override
  String get hotelDetailMilesInsufficient => 'Insufficient host miles.';

  @override
  String get hotelDetailRoomsInsufficient => 'Room allowance exceeded.';

  @override
  String get hotelDetailMilesUnavailable =>
      'A miles quote is unavailable for this selection.';

  @override
  String get hotelDetailMilesPending => 'Miles booking coming soon';

  @override
  String get hotelDetailProceed => 'Continue to booking';

  @override
  String get hotelDetailRoomsHeading => 'ROOMS';

  @override
  String get hotelSortNone => 'No selection';

  @override
  String hotelMilesReferenceStayFrom(String count) {
    return 'From $count miles';
  }

  @override
  String hotelMilesReferenceStay(String count) {
    return '$count miles';
  }

  @override
  String get hotelQuoteAssigning => 'Assigning guests…';

  @override
  String get hotelQuoteCalculating => 'Calculating total miles…';

  @override
  String get hotelQuoteFailed =>
      'Could not retrieve the miles quote. Please retry.';

  @override
  String get myPageShortcutSummary => 'Summary';

  @override
  String get myPageShortcutFunds => 'Host fund management';

  @override
  String get myPageShortcutMiles => 'Host miles management';

  @override
  String get myPageShortcutDocuments => 'Documents';

  @override
  String get secondaryMarketManage => 'Trading activity';

  @override
  String get secondaryMarketPurchases => 'My purchases';

  @override
  String get secondaryMarketSales => 'My listings';

  @override
  String get secondaryMarketApplicationDetail => 'Purchase application';

  @override
  String get secondaryMarketApplications => 'Purchase applications';

  @override
  String get secondaryMarketNoApplications => 'No purchase applications';

  @override
  String get secondaryMarketLoadMore => 'Load more';

  @override
  String get secondaryMarketRefresh => 'Refresh status';

  @override
  String get secondaryMarketStateSubmitted => 'Awaiting review';

  @override
  String get secondaryMarketStateRejected => 'Rejected';

  @override
  String get secondaryMarketStatePayment => 'Awaiting payment confirmation';

  @override
  String get secondaryMarketStateCompleted => 'Purchase completed';

  @override
  String get secondaryMarketStateExpired => 'Expired';

  @override
  String get secondaryMarketStateWithdrawn => 'Withdrawn';

  @override
  String get secondaryMarketStateUnknown => 'Status unavailable';

  @override
  String get secondaryMarketListingValid => 'Listed';

  @override
  String get secondaryMarketListingInvalid => 'Listing inactive';

  @override
  String get secondaryMarketContract => 'Electronic contract';

  @override
  String get secondaryMarketContractUnsigned => 'Unsigned';

  @override
  String get secondaryMarketContractSigned => 'Signed';

  @override
  String get secondaryMarketContractPending => 'Not effective';

  @override
  String get secondaryMarketContractEffective => 'Effective';

  @override
  String get secondaryContractCompleted => 'Completed';

  @override
  String get secondaryContractDeclined => 'Declined';

  @override
  String get secondaryContractTodoCount => 'Awaiting action';

  @override
  String get secondaryContractEmailMissing =>
      'Check your registered email address.';

  @override
  String get secondaryContractEmailSent =>
      'Contract delivery by email has been requested.';

  @override
  String get secondaryContractProcedure => 'Contract process';

  @override
  String get secondaryBuyerContractReview => 'Contract under review';

  @override
  String get secondaryMarketContractTodo => 'Your signature is required';

  @override
  String get secondaryMarketAwaitingSignature => 'Awaiting signature';

  @override
  String get secondaryMarketViewContract => 'View electronic contract';

  @override
  String get secondaryMarketSign => 'Sign contract';

  @override
  String get secondaryContractProgress => 'Procedure progress';

  @override
  String get secondaryMarketSignatureHint => 'Sign inside the box';

  @override
  String get secondaryMarketClearSignature => 'Clear signature';

  @override
  String get secondaryMarketConfirmSignature => 'Confirm signature';

  @override
  String get secondaryMarketSignatureFailed =>
      'Unable to sign. Return and refresh before trying again.';

  @override
  String get secondaryMarketSignPending =>
      'Signing is currently unavailable. Please contact support.';

  @override
  String get secondaryMarketPaymentPending =>
      'Please wait for payment instructions. Payment status updates after financial confirmation.';

  @override
  String get secondaryPurchaseBreakdown => 'Application details';

  @override
  String get secondaryApprovedUnits => 'Approved units';

  @override
  String get secondaryApprovedAmount => 'Approved amount';

  @override
  String get secondaryApprovedAt => 'Approved at';

  @override
  String get secondaryPaymentReceivedAt => 'Payment received at';

  @override
  String get secondaryListingDetail => 'Listing details';

  @override
  String get secondaryListedAt => 'Listed at';

  @override
  String get secondaryListingNumber => 'Listing ID';

  @override
  String get secondaryMarketProcessId => 'Application ID';

  @override
  String get secondaryMarketContractId => 'Contract ID';

  @override
  String get secondaryMarketCancelListing => 'Cancel listing';

  @override
  String get secondaryMarketCancelApplication => 'Withdraw application';

  @override
  String get secondaryMarketSubmittedNotice =>
      'Application submitted. Track review, contract and payment status in Trading activity.';

  @override
  String get secondaryMarketSellUnavailable =>
      'This holding is currently unavailable for sale. Refresh and try again.';

  @override
  String myPageResaleMaxUnitsNotice(int count) {
    return 'You can sell up to $count units';
  }

  @override
  String get secondaryMarketActiveSalesTitle => 'Active sale listings';

  @override
  String get secondaryMarketActiveSalesEntry => 'View active sale listings';

  @override
  String get secondaryMarketActiveSalesEmpty =>
      'No active sale listings for this purchase.';

  @override
  String get hotelExtraGuestMilesTitle => 'Additional guest reference miles';

  @override
  String get hotelExtraGuestMilesNotice =>
      'Reference miles cover all rooms and the full stay for each room type. The quoted total applies.';

  @override
  String get tradeTabSell => 'Sell funds';

  @override
  String get tradeTabBuy => 'Buy funds';

  @override
  String get tradeTabHistory => 'Trade history';

  @override
  String get tradeSubSell => 'Sell';

  @override
  String get tradeSubBuy => 'Apply';

  @override
  String get tradeInvestAmount => 'Invested amount';

  @override
  String get tradeSellApply => 'Sell order';

  @override
  String get tradeEmptySell => 'No funds available to sell';

  @override
  String get tradeNewOfferings => 'New offerings';

  @override
  String get tradeMemberTransfers => 'Member transfers';

  @override
  String get tradeAvailableApplyUnits => 'Units available to subscribe';

  @override
  String get tradeEmptyBuy => 'No funds available to buy';

  @override
  String get tradeEmptyHistorySell => 'No sell listings';

  @override
  String get tradeEmptyHistoryBuy => 'No buy applications';

  @override
  String get investorTypeTitle => 'Choose an investor type';

  @override
  String get personalInvestor => 'Individual investor';

  @override
  String get corporateInvestor => 'Corporate investor';

  @override
  String get personalInvestorNote => 'Apply in your own name.';

  @override
  String get corporateInvestorNote => 'Apply on behalf of a company.';

  @override
  String get corporateVerificationTitle => 'Corporate verification';

  @override
  String get corporateStatusTitle => 'Application status';

  @override
  String get corporatePrepareTitle => 'What to prepare';

  @override
  String get corporateProcessNote =>
      'After submitting company information and documents, follow the instructions to mail the originals. Verification is complete after receipt of our letter and final confirmation.';

  @override
  String get corporatePrepareBody =>
      'Prepare the company registration certificate, representative’s ID and domestic corporate bank account details. Delegates also need a letter of authorization and their own ID.';

  @override
  String get corporateRefresh => 'Refresh status';

  @override
  String corporateStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'DRAFT': 'Not submitted',
      'SUBMITTED': 'Submitted',
      'CUSTOMER_MAILED': 'Originals mailed',
      'APPROVED': 'Document review passed',
      'ADMIN_MAILED': 'Letter dispatched',
      'MAILED': 'Letter dispatched',
      'RECEIVED': 'Received, awaiting final confirmation',
      'CONFIRMED': 'Verified',
      'REJECTED': 'Changes required',
      'EXPIRED': 'Expired',
      'other': 'Status unavailable',
    });
    return '$_temp0';
  }

  @override
  String get corpFormCompany => 'Company information';

  @override
  String get corpFormRep => 'Representative information';

  @override
  String get corpFormHandler => 'Transaction handler';

  @override
  String get corpFormStart => 'Start application';

  @override
  String get corpFormResume => 'Resume entry';

  @override
  String get corpFormReview => 'Review entries';

  @override
  String get corpFormReviewTitle => 'Review and submit';

  @override
  String get corpLoginEmail => 'Login email address';

  @override
  String get corpFormBusinessName => 'Registered company name';

  @override
  String get corpFormBusinessKana => 'Company name in katakana';

  @override
  String get corpFormForm => 'Legal form';

  @override
  String get corpFormNumber => 'Corporate number';

  @override
  String get corpPostalReentryMessage =>
      'Check the postal code and enter it again.';

  @override
  String get corpPostalReenter => 'Re-enter postal code';

  @override
  String get corpFormPostal => 'Postal code';

  @override
  String get corpFormOffice => 'Registered office address';

  @override
  String get corpFormFounded => 'Date established';

  @override
  String get corpFormPhone => 'Phone number';

  @override
  String get corpFormBusiness => 'Business activities';

  @override
  String get corpFormPurpose => 'Transaction purpose';

  @override
  String get corpFormOtherPurpose => 'Describe the purpose';

  @override
  String get corpFormName => 'Full name';

  @override
  String get corpFormKana => 'Name in katakana';

  @override
  String get corpFormRole => 'Position';

  @override
  String get corpFormAddress => 'Residential address';

  @override
  String get corpFormBirth => 'Date of birth';

  @override
  String get corpFormEmail => 'Email address';

  @override
  String get corpFormDepartment => 'Department and position';

  @override
  String get corpFormSelf => 'The representative';

  @override
  String get corpFormDelegate => 'An authorized delegate';

  @override
  String get corpFormRequired => 'Required';

  @override
  String get corpFormMissing => 'Enter or select a value.';

  @override
  String get corpFormInvalidKana => 'Use full-width katakana.';

  @override
  String get corpFormInvalidNumber => 'Enter 13 digits.';

  @override
  String get corpFormInvalidPostal => 'Enter a 7-digit postal code.';

  @override
  String get corpFormInvalidDate => 'Enter a valid date as YYYY-MM-DD.';

  @override
  String get corpFormInvalidEmail => 'Enter a valid email address.';

  @override
  String get corpFormSurplus => 'Invest surplus funds';

  @override
  String get corpFormAsset => 'Asset management';

  @override
  String get corpFormOther => 'Other';

  @override
  String get corpFormMember => 'Registration';

  @override
  String get corpFormStep => 'Step';

  @override
  String get corpFormRepHint =>
      'Enter the representative listed on the company register.';

  @override
  String get corpFormCompanyHint => 'Enter the registered company details.';

  @override
  String get corpFormHandlerHint => 'Choose who will handle the application.';

  @override
  String get corpFormSelfHint => 'Use the representative’s information.';

  @override
  String get corpFormDelegateHint =>
      'A delegate acts on the representative’s authority.';

  @override
  String get corpOwnerTitle => 'Beneficial owners';

  @override
  String get corpOwnerHint => 'Tell us who ultimately controls the company.';

  @override
  String get corpOwnerDefinition =>
      'Include people who hold more than 25% of the equity or voting rights, or exercise material influence through other means.';

  @override
  String get corpOwnerYes => 'There are beneficial owners';

  @override
  String get corpOwnerNo => 'There are no beneficial owners';

  @override
  String get corpOwnerUnknown => 'Unknown';

  @override
  String get corpOwnerMinimum => 'Add at least one beneficial owner.';

  @override
  String get corpOwnerList => 'People added';

  @override
  String get corpOwnerAdd => 'Add a beneficial owner';

  @override
  String get corpOwnerEdit => 'Edit beneficial owner';

  @override
  String get corpOwnerDelete => 'Delete';

  @override
  String get corpOwnerDeletePrompt => 'Remove this person?';

  @override
  String get corpOwnerCountry => 'Nationality / country of residence';

  @override
  String get corpOwnerControl => 'Type of control';

  @override
  String get corpOwnerOwnership => 'More than 25% of equity or voting rights';

  @override
  String get corpOwnerInfluence => 'Other material influence';

  @override
  String get corpOwnerPercentage => 'Ownership percentage';

  @override
  String get corpOwnerSave => 'Save changes';

  @override
  String get corpOwnerConfirmAdd => 'Add person';

  @override
  String get corpBankTitle => 'Withdrawal account';

  @override
  String get corpBankHint =>
      'Register this account with your initial application.';

  @override
  String get corpBankDomesticError =>
      'Enter the name of a financial institution in Japan.';

  @override
  String get corpBankUnknownBranch =>
      'Check that the branch name and branch code match the selected bank.';

  @override
  String get corpBankHolderMismatch =>
      'The account holder name in kana must match the company name in kana.';

  @override
  String get corpBankNoticeTitle => 'Domestic corporate account';

  @override
  String get corpBankNotice =>
      'Enter the details of a Japanese bank account held in the company’s name.';

  @override
  String get corpBankOtherHint => 'Select Other to enter your bank name.';

  @override
  String get corpBankManual => 'Other bank name';

  @override
  String get corpBankSavings => 'Savings';

  @override
  String get corpBankBranchError => 'Enter a three-digit branch code.';

  @override
  String get corpBankNumberError => 'Enter a seven-digit account number.';

  @override
  String get corpDocsTitle => 'Required documents';

  @override
  String get corpDocsCompany => 'Company documents';

  @override
  String get corpDocsIdentity => 'Identity documents';

  @override
  String get corpDocsHint => 'Choose clearly legible files, up to 10 MB each.';

  @override
  String get corpDocsRegistry => 'Certificate of registered matters';

  @override
  String get corpDocsSeal => 'Corporate seal certificate';

  @override
  String get corpDocsDelegation => 'Power of attorney';

  @override
  String get corpDocsEvidence => 'Beneficial ownership evidence';

  @override
  String get corpDocsFront => 'Front';

  @override
  String get corpDocsBack => 'Back';

  @override
  String get corpDocsType => 'Document type';

  @override
  String get corpDocsPickFromFiles => 'Browse files';

  @override
  String get corpDocsSelect => '＋ Select file';

  @override
  String get corpDocsReplace => 'Replace';

  @override
  String get corpDocsUploading => 'Uploading…';

  @override
  String get corpDocsFailed => 'Upload failed. Retry or choose another file.';

  @override
  String get corpDocsInvalid =>
      'Check the file format and size. Empty files cannot be used.';

  @override
  String get corpDocsMail =>
      'Upload a registry certificate issued within the last six months and mail the original after applying.';

  @override
  String get corpDocsSides =>
      'Upload both sides of a driver’s license or residence card. For a My Number card, upload only the front.';

  @override
  String get corpDocsDiscard => 'Discard selection';

  @override
  String get corpReviewHint =>
      'Review the details before submitting your application.';

  @override
  String get corpReviewTerms => 'Required declarations';

  @override
  String get corpReviewAnti =>
      'The company and related parties are not affiliated with antisocial forces.';

  @override
  String get corpReviewAntiBody =>
      'I have verified this declaration for the company and its related parties.';

  @override
  String get corpReviewMail => 'I acknowledge the mailing procedure.';

  @override
  String get corpReviewMailBody =>
      'I will mail the required originals and receive the mailed documents.';

  @override
  String get corpReviewSubmit => 'Agree and submit';

  @override
  String get corpReviewEdit => 'Edit application details';

  @override
  String get corpReviewMissing => 'Not attached';

  @override
  String get corpReviewFailed =>
      'The application was declined. Please review your details.';

  @override
  String get corpCorrectionPending =>
      'Receipt of these changes is still unconfirmed. Your entries are kept on this screen. Please check the submission status again shortly.';

  @override
  String get corpReviewUnknown =>
      'The submission result is unknown. Check the application status before submitting again.';

  @override
  String get corpReviewCheck => 'Check application status';

  @override
  String get corpReviewAccepted =>
      'Your corporate verification application has been received.';

  @override
  String get corpReviewUnconfirmed =>
      'No submitted application was found. Review the details and declarations before trying again.';

  @override
  String get corpProgressSuccess => 'Application received';

  @override
  String get corpProgressSuccessBody =>
      'Your corporate verification application has been submitted.';

  @override
  String get corpProgressNext => 'Next steps';

  @override
  String get corpMailDestinationTitle => 'Mailing address';

  @override
  String get corpMailRepresentativeOriginal =>
      'Mail the original certificate of registered matters.';

  @override
  String get corpMailDelegateOriginals =>
      'Mail both the original certificate of registered matters and the original completed and stamped power of attorney.';

  @override
  String get corpProgressMailHint =>
      'Mail the original certificate of registered matters. If a delegate is handling the application, also enclose the original completed and stamped power of attorney.';

  @override
  String get corpMailDestination =>
      '〒543-0061\n大阪府大阪市天王寺区伶人町2-31\nStella Asset株式会社\n「StellaVia」事務局 宛';

  @override
  String get corpProgressApplicant => 'Applicant company';

  @override
  String get corpProgressTrading => 'When you can invest';

  @override
  String get corpProgressTradingHint =>
      'You can apply to invest after document review, receipt of the mailed documents and final verification.';

  @override
  String get corpProgressOpen => 'Check application status';

  @override
  String get corpBackHome => 'Back to Home';

  @override
  String get corpProgressMyPage => 'Back to My Page';

  @override
  String get corpProgressTitle => 'Corporate verification status';

  @override
  String get corpProgressCorrection => 'Your application needs changes';

  @override
  String get corpProgressOriginal => 'Mail originals';

  @override
  String get corpProgressReview => 'Document review';

  @override
  String get corpProgressCompanyMail => 'Documents mailed by us';

  @override
  String get corpProgressReceipt => 'Receive documents';

  @override
  String get corpProgressFinal => 'Final verification';

  @override
  String get corpProgressSubmitted => 'Application submitted';

  @override
  String get corpProgressAction => 'Action required';

  @override
  String get corpProgressReviewing =>
      'Your documents are under review. Please wait for the result.';

  @override
  String get corpProgressReceiptHint =>
      'Please confirm receipt after the mailed documents arrive.';

  @override
  String get corpProgressLatest => 'Latest update';

  @override
  String get corpProgressSendOriginal => 'Mail your original documents';

  @override
  String get corpProgressCheckReceipt => 'Have your documents arrived?';

  @override
  String get corpMailSent => 'I mailed the originals';

  @override
  String get corpMailReceived => 'I received the documents';

  @override
  String get corpMailDetails => 'Tell us about your shipment.';

  @override
  String get corpMailAfterSend => 'Notify us after mailing';

  @override
  String get corpMailOriginals =>
      'Confirm that you mailed the original registry certificate and, if applicable, the original power of attorney.';

  @override
  String get corpMailMessage => 'Shipment details';

  @override
  String get corpMailHint =>
      'Enter the mailing date, delivery method or tracking number. You can describe the shipment without a tracking number.';

  @override
  String get corpMailAfter => 'After sending';

  @override
  String get corpMailAfterBody =>
      'You will return to the updated application status.';

  @override
  String get corpMailSubmit => 'Report shipment';

  @override
  String get corpMailConfirmTitle => 'Confirm receipt';

  @override
  String get corpMailQuestion => 'Have you received the documents we mailed?';

  @override
  String get corpMailConfirmAfter => 'Confirm only after receipt';

  @override
  String get corpMailConfirmBody =>
      'After receiving the documents, press the button below to confirm.';

  @override
  String get corpMailNote => 'Note (optional)';

  @override
  String get corpMailNoteHint => 'Add a note if needed';

  @override
  String get corpMailFinalCheck =>
      'After you confirm receipt, we will complete the final verification.';

  @override
  String get corpMailConfirm => 'Confirm receipt';

  @override
  String get corpMailNotYet => 'I have not received them yet';

  @override
  String get corpMailUnavailable =>
      'This action is no longer available. Check the application status.';

  @override
  String get corpMailUnknown =>
      'The result could not be confirmed. Check the latest application status.';

  @override
  String get corpDetailView => 'View application';

  @override
  String get corpDetailTitle => 'Corporate member details';

  @override
  String get corpDetailInfo =>
      'Review the information submitted with your application.';

  @override
  String get corpDetailPeople => 'Representative and contact person';

  @override
  String get corpDetailExpand => 'View details';

  @override
  String get corpDetailFiles => 'Submitted documents';

  @override
  String get corpDetailPreview => 'Preview submitted documents';

  @override
  String get corpDetailEmpty => 'No information on file';

  @override
  String get corpExpiredResubmit =>
      'Your corporate verification application has expired. Select “Edit details” to review and resubmit your previous application.';

  @override
  String get corpDetailCorrect => 'Correct application';

  @override
  String get corpDetailEditTitle => 'Correct registered information';

  @override
  String get corpDetailPrefill =>
      'Your current application details will be prefilled.';

  @override
  String get corpDetailScopeTitle => 'What you can change';

  @override
  String get corpDetailScope =>
      'You can update company, representative, contact, beneficial owner and document details.';

  @override
  String get corpDetailBank =>
      'Your registered bank account is kept when correcting an application.';

  @override
  String get corpDetailResubmit =>
      'Edit the details → Review documents → Agree and resubmit';

  @override
  String get corpDetailChanges =>
      'Changes take effect after you resubmit from the final review screen.';

  @override
  String get corpDetailStart => 'Start correction';

  @override
  String get corpDetailHide => 'Collapse';

  @override
  String get corpVerifiedTitle => 'Corporate verification complete';

  @override
  String get corpVerifiedThanks => 'Thank you for completing verification.';

  @override
  String get corpVerifiedInvestorNote =>
      'You can now use your corporate investor account.';

  @override
  String get corpVerifiedNext => 'Next steps';

  @override
  String get corpVerifiedFundNote =>
      'Browse funds that are accepting applications to get started.';

  @override
  String get corpVerifiedType => 'Registration type';

  @override
  String get corpVerifiedStatus => 'Verification status';

  @override
  String get corpEditDone => 'Done';

  @override
  String get corpVerifiedDone => 'Complete';

  @override
  String get corpVerifiedView => 'View registered corporate information';

  @override
  String get corpVerifiedFunds => 'Browse funds';

  @override
  String get corpExitTitle => 'Close verification?';

  @override
  String get corpExitSaved =>
      'Corporate verification is still in progress. Your submitted application has been saved.';

  @override
  String get corpDraftExitSave =>
      'Closing saves your entries on this device. You can resume with the same account.';

  @override
  String get corpDraftLoadFailed =>
      'Could not load your draft. Please try again.';

  @override
  String get corpDraftSaveFailed =>
      'Could not save your draft. Please try again from this screen.';

  @override
  String get corpDraftClearFailed =>
      'Your application was received. Please retry deleting the local draft.';

  @override
  String get corpExitDraft =>
      'Corporate verification is incomplete. Your current edits may be lost.';

  @override
  String get corpExitStay => 'Continue verification';

  @override
  String get corpMailPending => 'Awaiting original documents';

  @override
  String get corpMailOverview =>
      'We received your application. Please mail the required originals.';

  @override
  String get corpMailProgress =>
      'After mailing the originals, use the button below to provide dispatch details.';

  @override
  String get corpStatusLabel => 'Current status';

  @override
  String get corpFlowLabel => 'Verification steps';

  @override
  String get corpApplicationLabel => 'Application information';

  @override
  String get corpProgressHeading => 'Application status';

  @override
  String get fundListComingSoonLabel => 'COMING SOON';

  @override
  String get fundListNoMatchLabel => 'NO MATCH';

  @override
  String get fundListPreparingTitle => 'New funds are coming soon';

  @override
  String get fundListPreparingBody =>
      'We are preparing new host funds. Please check back for upcoming listings.';

  @override
  String get fundListNoMatchBody =>
      'Try changing your filters or check back later.';

  @override
  String get guestWelcomeTitle => 'Peace of mind for tomorrow.\nJoy for today.';

  @override
  String get guestWelcomeSubtitle => 'Host Benefits start at ¥10,000 per unit';

  @override
  String get guestWelcomeOfferIntro => 'Complete your registration now';

  @override
  String get guestWelcomeOfferReward => 'Get 3,000 Host Miles';

  @override
  String get guestGuideLearn => 'How host benefits work';

  @override
  String get guestGuideMechanism => 'How host benefits work';

  @override
  String get guestGuideSummary =>
      'Explore eligible funds and use your earned host miles for stays at participating hotels.';

  @override
  String get guestGuideSimulation => 'Try it with ¥100,000';

  @override
  String get guestGuideEstimate => 'Estimate dividends and host miles.';

  @override
  String get guestGuideTagline => 'Invest More, Travel More';

  @override
  String get guestGuideEmailIntro =>
      'Register with a code sent to your email. You can verify your identity later.';

  @override
  String get signupProgressDone => 'Done';

  @override
  String get signupEmailTitle => 'Enter your email address';

  @override
  String get signupEmailDescription =>
      'We’ll send a 6-digit code to this email address. You’ll also use it to sign in.';

  @override
  String signupCodeInstructions(String email) {
    return 'Enter the 6-digit code we sent to $email.';
  }

  @override
  String get signupVerificationEyebrow => 'VERIFICATION';

  @override
  String get signupOfferNote =>
      'See the campaign details for dates and conditions.';

  @override
  String get signupPersonalNext =>
      'Your registration is provisional. Verify your identity online to complete registration.';

  @override
  String get signupCorporateNext =>
      'Your registration is provisional. To complete company registration, submit the company details and documents, then complete verification by mail.';

  @override
  String get signupPersonalTimeline => 'How identity verification works';

  @override
  String get signupPersonalIdentity => 'Photograph your ID';

  @override
  String get signupPersonalApply => 'Register your bank account and apply';

  @override
  String get signupPersonalContinue => 'Verify my identity';

  @override
  String get signupCorporateContinue => 'Continue to company verification';

  @override
  String get signupTimelineTitle => 'Steps to start investing';

  @override
  String get signupProvisional => 'Host sign-up (provisional)';

  @override
  String get signupApply => 'Apply for full registration';

  @override
  String get signupDuration => 'About 5 min';

  @override
  String get signupReview => 'Review and approval';

  @override
  String get signupInvest => 'Invest in Host Funds';

  @override
  String get signupMinimum => 'From ¥10,000 per unit';

  @override
  String get guestAccountEyebrow => 'SIGN UP';

  @override
  String get guestCreatedEyebrow => 'ACCOUNT CREATED';

  @override
  String get guestSendCode => 'Send verification code';

  @override
  String get guestSpamHint =>
      'Check your spam folder too. To change your email address, go back one step.';

  @override
  String get guestExistingLogin => 'Already a member? Log in';

  @override
  String guestSentTo(String email) {
    return 'We sent a verification code to $email.';
  }

  @override
  String get guestCodeHint => 'Enter verification code';

  @override
  String guestResendIn(int seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get guestInviteToggle => 'Have an invitation code?';

  @override
  String get guestAgreements => 'Review and agree';

  @override
  String get guestElectronic => 'Electronic delivery of information';

  @override
  String get guestAntiSocial => 'Exclusion of antisocial forces';

  @override
  String get guestPersonal => 'Handling of personal information';

  @override
  String get guestSubmitHint =>
      'Enter the code and agree to all items to register.';

  @override
  String get guestNextSteps =>
      'Your registration is provisional. To invest in Host Funds, complete full registration, including identity verification.';

  @override
  String get guestVerifyRequired =>
      'Identity verification is required to invest.';

  @override
  String get guestGuideCheckEmail => 'Enter the verification code';

  @override
  String get guestGuideChangeEmail => 'Change email address';

  @override
  String get guestGuideCreated => 'Your Host account is ready';

  @override
  String get guestGuideVerify => 'Continue to full registration';

  @override
  String get guestGuideLater => 'Later (browse funds)';

  @override
  String get guestGuideVerifyIntro =>
      'Choose individual or corporate verification on the next screen.';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialStart => 'Get started';
}
