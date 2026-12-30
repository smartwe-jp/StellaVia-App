// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get loginTitle => 'ログイン';

  @override
  String get loginSubtitle => '会員向け投資・宿泊特典へ安全にアクセス。';

  @override
  String get loginAccountLabel => '電話番号またはメール';

  @override
  String get loginModeTitle => 'ログイン方法を選択';

  @override
  String get loginCodeLabel => '認証コード';

  @override
  String get loginSendCode => 'コード送信';

  @override
  String get loginEmailInstructions =>
      '登録済みのメールアドレスを入力し、「認証コードを送信」を押すと、4桁の認証コードをお送りします。';

  @override
  String get loginEmailExample => 'stellavia@example.com';

  @override
  String get loginRequestCode => '認証コードを送信';

  @override
  String loginCodeInstructions(String email) {
    return '$email に送信した4桁の認証コードを入力してください。';
  }

  @override
  String get loginCodeMissing => 'コードが届かない場合';

  @override
  String get loginResend => '再送信';

  @override
  String loginResendCountdown(int seconds) {
    return '再送信（$seconds秒）';
  }

  @override
  String get loginSendCodeSuccess => '認証コードを送信しました。';

  @override
  String get loginSubmit => 'ログイン';

  @override
  String get loginBrowseAsGuest => 'ログインせずに閲覧する（ゲストモード）';

  @override
  String get loginCreateAccount => '新規登録';

  @override
  String get commonClose => '閉じる';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonApply => '適用';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonBack => '戻る';

  @override
  String get pushDialogDefaultBlockTitle => 'このアプリは利用できません';

  @override
  String get pushDialogDefaultBlockBody => '指定されたアプリをご利用ください。';

  @override
  String get pushDialogDefaultUpdateTitle => '新しいバージョンがあります';

  @override
  String get pushDialogDefaultUpdateBody => '最新バージョンへアップデートしてください。';

  @override
  String get pushDialogDefaultCampaignTitle => 'キャンペーンのお知らせ';

  @override
  String get pushDialogOpenStore => 'ストアを開く';

  @override
  String get pushDialogUpdateNow => 'アップデート';

  @override
  String get pushDialogUpdateLater => 'あとで';

  @override
  String get pushDialogClose => '確認';

  @override
  String get pushDialogOpenFailed => 'リンクを開けませんでした。';

  @override
  String get discussionAvatarPageTitle => 'アイコン画像';

  @override
  String get discussionAvatarPreviewHint =>
      'デフォルトアイコンを選ぶか、アルバムから画像をアップロードしてください。';

  @override
  String get discussionAvatarDefaultSectionTitle => 'デフォルトアイコン';

  @override
  String get discussionAvatarSaveAction => 'アイコンを保存';

  @override
  String get discussionAvatarSaveSuccess => 'アイコン画像を更新しました。';

  @override
  String get discussionAvatarPickFailed => '画像の選択に失敗しました。もう一度お試しください。';

  @override
  String get profileImageSizeTooLarge => '画像サイズが大きすぎます。10MB未満の画像を選択してください。';

  @override
  String get discussionAvatarPhotoLibraryPermissionRequired =>
      '写真ライブラリへのアクセスを許可してください。';

  @override
  String get discussionAvatarCropTitle => 'アイコンを調整';

  @override
  String get discussionAvatarCropHint => '画像をドラッグして、ピンチで拡大・縮小し、円形の範囲に合わせてください。';

  @override
  String get discussionAvatarCropApplyAction => 'この画像を使用';

  @override
  String get commonOpenSettings => '設定を開く';

  @override
  String get pdfViewerPageTitle => 'PDF';

  @override
  String get pdfViewerOpenExternalTooltip => '外部アプリで開く';

  @override
  String get pdfViewerOpenExternalLabel => '外部アプリで開く';

  @override
  String get pdfViewerShareTooltip => '共有';

  @override
  String get pdfViewerShareLabel => '共有';

  @override
  String get fundDetailShareTooltip => 'ファンドを共有';

  @override
  String get fundDetailShareFailedNotice => 'ファンドを共有できませんでした。';

  @override
  String get pdfViewerLoadingLabel => 'PDFを読み込んでいます…';

  @override
  String get pdfViewerLoadFailedLabel => 'PDFの読み込みに失敗しました。';

  @override
  String get pdfViewerInvalidUrlNotice => 'PDFのURLが無効です。';

  @override
  String get pdfViewerOpenExternalFailedNotice => 'PDFを開けませんでした。';

  @override
  String get pdfViewerShareFailedNotice => 'PDFを共有できませんでした。';

  @override
  String get imageViewerLoadingLabel => '画像を読み込んでいます…';

  @override
  String get imageViewerLoadFailedLabel => '画像の読み込みに失敗しました。';

  @override
  String get imageViewerRetryLabel => '再試行';

  @override
  String get imageViewerInvalidSourceNotice => '画像ソースが無効です。';

  @override
  String get webViewerLoadingLabel => 'ページを読み込んでいます…';

  @override
  String get webViewerLoadFailedLabel => 'ページの読み込みに失敗しました。';

  @override
  String get webViewerInvalidUrlNotice => 'ページのURLが無効です。';

  @override
  String get imageViewerCloseTooltip => '閉じる';

  @override
  String get favoriteAddedToast => 'お気に入りに追加しました';

  @override
  String get favoriteRemovedToast => 'お気に入りから削除しました';

  @override
  String get networkOfflineBannerTitle => '現在オフラインです';

  @override
  String get networkOfflineBannerMessage => '接続が回復すると最新データを自動で更新します。';

  @override
  String get networkAccessDeniedBannerTitle => 'ネットワークにアクセスできません';

  @override
  String get networkAccessDeniedBannerMessage =>
      '接続状況を確認するか、iPhone の設定で StellaVia のネットワークアクセスを許可してください。';

  @override
  String get loginForgotPassword => 'パスワードを忘れた場合';

  @override
  String get loginFootnote => '日本市場とグローバル利用を意識した、上質で安全なUX設計。';

  @override
  String get loginErrorSendCodeFailed => 'コード送信に失敗しました。後でもう一度お試しください。';

  @override
  String get loginErrorInvalidCode => 'ログインに失敗しました。認証コードを確認してください。';

  @override
  String get loginEmailAccountInvalid => 'メールログインには有効なメールアドレスを入力してください。';

  @override
  String get loginMobileAccountInvalid => '電話ログインには有効な電話番号を入力してください。';

  @override
  String get registerTitle => '新規会員登録';

  @override
  String get registerSubtitle => '投資・予約・会員特典に使う安全なアカウントを設定します。';

  @override
  String get signupIntroStepOne => '1口1万円から宿主に';

  @override
  String get signupIntroStepTwo => '運用リターン＋宿主マイル';

  @override
  String get signupIntroStepThree => '宿主マイルでホテルを予約';

  @override
  String get signupBeforeStart => 'BEFORE YOU START';

  @override
  String get signupPrepare => '登録時にご用意いただくもの';

  @override
  String get signupPersonalSummary => '本人確認はオンラインで完了できます。';

  @override
  String get signupPersonalBank => 'ご本人名義の銀行口座';

  @override
  String get signupPersonalId => '本人確認書類（運転免許証、マイナンバーカードなど）';

  @override
  String get signupPersonalPhone => 'カメラ付きスマートフォン（ICチップの読み取りは不要です）';

  @override
  String get signupCorporateSummary => '法人情報と必要書類の提出後、郵送で確認を行います。';

  @override
  String get signupCorporateInfo => '法人情報とお取引の目的を入力';

  @override
  String get signupCorporateCertificate => '登記事項証明書をアップロード';

  @override
  String get signupCorporateId => '代表者または取引担当者の本人確認書類を提出';

  @override
  String get signupCorporateMail => '必要書類を郵送し、当社の確認・審査を受ける';

  @override
  String get signupPrivacy => '「個人情報の取り扱いに関する事項」に同意します';

  @override
  String get signupStartEmail => 'メールアドレスで新規登録';

  @override
  String get corpGuideTitle => '法人認証の流れ';

  @override
  String get corpGuideIntro =>
      '法人情報・必要書類をご提出いただいた後、郵送による確認を行います。確認完了まで数日かかる場合があります。';

  @override
  String get corpGuideDetails => '法人情報の入力';

  @override
  String get corpGuideUpload => '必要書類のアップロード';

  @override
  String get corpGuideMail => '郵送による確認';

  @override
  String get corpGuideDone => '本登録完了';

  @override
  String get corpGuideStart => '法人認証をはじめる';

  @override
  String get registerQuickTitle => 'アカウントを作成';

  @override
  String get registerQuickSubtitle =>
      'メールアドレスとパスワードだけで登録ができます。投資に必要な情報は後からいつでも入力できます。';

  @override
  String get registerModeTitle => '登録方法';

  @override
  String get authModeEmail => 'メール';

  @override
  String get authModeMobile => '電話';

  @override
  String get splashCompanyName => 'STELLA ASSET CO., LTD.';

  @override
  String get splashBrandName => 'StellaVia';

  @override
  String get splashBrandSlogan => '投資は未来の「道」となり、明日を照らす。';

  @override
  String get splashTagline => '不動産クラウドファンディング';

  @override
  String get authEntryHeadline => '投資・宿泊会員サービスをひとつのログインで';

  @override
  String get authEntryDescription => '電話番号またはメールでログインし、投資・予約・会員特典をまとめて管理できます。';

  @override
  String get authEntryPhoneLogin => '電話でログイン';

  @override
  String get authEntryEmailLogin => 'メールでログイン';

  @override
  String get authEntryNonMemberRegisterNow => '会員ではありませんか？ 今すぐ登録';

  @override
  String get authBeforeMemberDirectLogin => '会員の方はこちらからログイン';

  @override
  String get authBeforeNonMemberRegister => '非会員の方は新規登録';

  @override
  String get authRegisterEntryHeadline => '登録方法を選択';

  @override
  String get authRegisterEntryDescription =>
      '電話番号またはメールでアカウントを作成し、会員サービスを一元管理します。';

  @override
  String get authEntryPhoneRegister => '電話で登録';

  @override
  String get authEntryEmailRegister => 'メールで登録';

  @override
  String get authBackToLoginEntry => 'ログイン方法へ戻る';

  @override
  String get authBackToRegisterEntry => '登録方法へ戻る';

  @override
  String get authIntlCodeLabel => '電話国番号';

  @override
  String get authIntlCodePickerTitle => '電話国番号を選択';

  @override
  String get authMethodFormSubtitle => '認証コードで安全に確認を完了します。';

  @override
  String get profileOnboardingTitle => '詳細情報の入力';

  @override
  String get profileEditTitle => '詳細情報を編集';

  @override
  String get profileOnboardingCardTitle => '取引・宿泊前の本人情報確認';

  @override
  String get profileOnboardingCardSubtitle =>
      '取引・宿泊の確認要件のため詳細情報を入力してください。あとで入力することもできます。';

  @override
  String get profileEditCardTitle => '詳細情報';

  @override
  String get profileEditCardSubtitle => '前回ローカル保存した内容を保持したまま再編集できます。';

  @override
  String get profileLastSavedHint => '前回保存したローカル情報を読み込みました。';

  @override
  String get profileSkipButton => 'あとで入力';

  @override
  String get profileStepName => '氏名';

  @override
  String get profileStepNameSubtitle => '日本式の順序で姓・名を入力します。';

  @override
  String get profileStepContact => '連絡先';

  @override
  String get profileStepContactSubtitle => '住所・電話・メールを入力します（利用可能な場合は自動入力）。';

  @override
  String get profileStepDocument => '本人確認書類の写真';

  @override
  String get profileStepDocumentSubtitle => '後続の取引・宿泊確認のため書類写真をアップロードします。';

  @override
  String get profileFamilyNameLabel => '姓';

  @override
  String get profileFamilyNameHint => '姓を入力';

  @override
  String get profileGivenNameLabel => '名';

  @override
  String get profileGivenNameHint => '名を入力';

  @override
  String get profileAddressLabel => '住所';

  @override
  String get profileAddressHint => '住所を入力（都道府県 / 市区町村 / 番地 / 建物名）';

  @override
  String get profilePhoneLabel => '電話番号';

  @override
  String get profilePhoneHint => '電話番号を入力';

  @override
  String get profileEmailLabel => 'メールアドレス';

  @override
  String get profileEmailHint => 'メールアドレスを入力';

  @override
  String get profileDocumentPhotoLabel => '本人確認書類の写真';

  @override
  String get profileDocumentAddPhoto => '書類写真をアップロード';

  @override
  String get profileDocumentChangePhoto => '書類写真を変更';

  @override
  String get profileDocumentRemovePhoto => '書類写真を削除';

  @override
  String get profileDocumentTakePhoto => '写真を撮る';

  @override
  String get profileDocumentPickFromGallery => '写真ライブラリから選択';

  @override
  String get profileDocumentHint => '後続の確認作業のため、鮮明で文字が見える書類写真をアップロードしてください。';

  @override
  String get profileDocumentAttachedBadge => '添付済み';

  @override
  String get profilePrevStep => '戻る';

  @override
  String get profileNextStep => '次へ';

  @override
  String get profileSaveButton => '保存';

  @override
  String get profileSavedTitle => '詳細情報を保存しました';

  @override
  String get profileSavedAndContinueLoginMessage =>
      '詳細情報はローカルに保存されました。続けてログインできます。';

  @override
  String get profileSavedSnackbar => '詳細情報をローカルに保存しました。';

  @override
  String get memberProfileAutoSavedToast => '保存しました。';

  @override
  String get memberProfileTemporarySaveAction => '一時保存';

  @override
  String get memberProfilePhotoPreviewAction => 'プレビュー';

  @override
  String get memberProfileDraftImportTitle => '保存済みの入力内容があります';

  @override
  String get memberProfileDraftImportMessage => '前回保存した入力内容を読み込みますか？';

  @override
  String get memberProfileDraftImportAction => '読み込む';

  @override
  String get memberProfileDraftImportSkipAction => '読み込まない';

  @override
  String get profileIntakeValidationTitle => '入力未完了';

  @override
  String get profileFamilyNameRequired => '姓を入力してください。';

  @override
  String get profileGivenNameRequired => '名を入力してください。';

  @override
  String get profileAddressRequired => '住所を入力してください。';

  @override
  String get profilePhoneRequired => '有効な電話番号を入力してください。';

  @override
  String get profileEmailRequired => '有効なメールアドレスを入力してください。';

  @override
  String get profileDocumentPhotoRequired => '本人確認書類の写真をアップロードしてください。';

  @override
  String get profileDocumentPickFailed => '書類写真の選択に失敗しました。再度お試しください。';

  @override
  String get profileDocumentCameraPermissionRequired =>
      '書類写真を撮影するにはカメラ権限を許可してください。';

  @override
  String get profileDocumentPhotoLibraryPermissionRequired =>
      '書類写真を選択するには写真ライブラリへのアクセスを許可してください。';

  @override
  String get profileIncompleteBannerTitle => '詳細情報が未完了です';

  @override
  String get profileIncompleteBannerSubtitle => '取引・宿泊には詳細情報の完了が必要です。';

  @override
  String get profileIncompleteBannerBody =>
      '氏名、住所、電話、メール、本人確認書類の写真を入力後に取引または宿泊手続きを進めてください。';

  @override
  String get profileGuardTitle => '先に詳細情報の入力が必要です';

  @override
  String get profileGuardMessage => '取引または宿泊の前に詳細情報を入力してください。';

  @override
  String profileGuardMessageWithAction(Object actionLabel) {
    return '「$actionLabel」の前に詳細情報の入力が必要です。';
  }

  @override
  String get profileGuardCancel => 'キャンセル';

  @override
  String get profileGuardGoFill => '入力する';

  @override
  String profileGuardPassMessage(Object actionLabel) {
    return '詳細情報の確認が完了しました。$actionLabelを続けられます。';
  }

  @override
  String get profileStatusCardTitle => '詳細情報の状態';

  @override
  String get profileStatusCompleted => '完了済み。取引・宿泊を進められます。';

  @override
  String get profileStatusIncomplete => '未完了。取引・宿泊前に詳細情報を入力してください。';

  @override
  String get profileStatusLoadFailed => '詳細情報の状態を読み込めませんでした。';

  @override
  String get profileEditEntryButton => '入力 / 編集';

  @override
  String get profileProtectedBookingAction => '宿泊予約';

  @override
  String get profileProtectedTradeAction => '取引';

  @override
  String get authMobileLoginTitle => '電話ログイン';

  @override
  String get authEmailLoginTitle => 'メールログイン';

  @override
  String get authMobileRegisterTitle => '電話登録';

  @override
  String get authEmailRegisterTitle => 'メール登録';

  @override
  String get registerAccountLabel => '電話番号またはメール';

  @override
  String get registerEmailAccountLabel => 'メールアドレス';

  @override
  String get registerMobileAccountLabel => '電話番号';

  @override
  String get registerCodeLabel => '認証コード';

  @override
  String get registerSendCode => 'コード送信';

  @override
  String get registerSendCodeSuccess => '登録用コードを送信しました。';

  @override
  String get registerContactLabel => '連絡先情報';

  @override
  String get registerContactHelperEmail => 'メール登録の場合は電話番号を入力してください。';

  @override
  String get registerContactHelperMobile => '任意：アカウント連携用メールを入力できます。';

  @override
  String get registerPasswordLabel => 'パスワード';

  @override
  String get registerConfirmPasswordLabel => 'パスワード確認';

  @override
  String get registerInviteCodeLabel => '招待コード（任意）';

  @override
  String get registerInviteCodeTitle => '招待コード';

  @override
  String get registerInviteCodeHolderOnly => '（お持ちの方のみ）';

  @override
  String get registerInviteCodeHint => '例：STLV-ABCD1234';

  @override
  String get registerInviteCodeHelper => '渠道人から受け取った招待コードをご入力ください';

  @override
  String get registerOptionalBadge => '任意';

  @override
  String get registerAcceptPolicy => '利用規約に同意します。';

  @override
  String get registerElectronicDeliveryDocumentTitle => '書面の電磁的方法による交付等の承諾書';

  @override
  String get registerAntiSocialDocumentTitle => '反社会的勢力でないことの表明・確約に関する同意書';

  @override
  String get registerPersonalInformationDocumentTitle => '個人情報の取扱いについての確認書';

  @override
  String get registerPolicyButton => '表示';

  @override
  String get registerPolicyTitle => '規約とプライバシー';

  @override
  String get registerPolicyDescription =>
      'この画面は共通のボトムシートUIを利用したサンプルです。正式な法務コンテンツ連携に置き換えてください。';

  @override
  String get registerSubmit => '登録する';

  @override
  String get registerBackToLogin => '既にアカウントをお持ちですか？ ログインへ';

  @override
  String get registerPasswordMismatchTitle => 'パスワードが一致しません';

  @override
  String get registerPasswordMismatchMessage => '2つのパスワードが同一であることを確認してください。';

  @override
  String get registerUiReadyTitle => '登録UIは実装済みです';

  @override
  String get registerUiReadyMessage => 'UI実装は完了しました。次はAPI連携です。';

  @override
  String get registerEmailMobileRequired => 'メール登録には電話番号が必要です。';

  @override
  String get registerEmailAccountInvalid => 'メール登録には有効なメールアドレスを入力してください。';

  @override
  String get registerMobileAccountInvalid => '電話登録には有効な電話番号を入力してください。';

  @override
  String get registerSubmitFailed => '登録に失敗しました。後でもう一度お試しください。';

  @override
  String get registerSuccessTitle => '登録完了';

  @override
  String get registerSuccessMessage => 'アカウントを作成しました。ログインしてください。';

  @override
  String get forgotPasswordTitle => 'パスワード再設定';

  @override
  String get forgotPasswordSubtitle => '安全な認証でアカウントアクセスを復旧します。';

  @override
  String get forgotPasswordAccountLabel => '電話番号またはメール';

  @override
  String get forgotPasswordCodeLabel => '認証コード';

  @override
  String get forgotPasswordSendCode => 'コード送信';

  @override
  String get forgotPasswordSendCodeSuccess => '認証コードを送信しました。';

  @override
  String get forgotPasswordNewPasswordLabel => '新しいパスワード';

  @override
  String get forgotPasswordConfirmPasswordLabel => '新しいパスワード確認';

  @override
  String get forgotPasswordSubmit => 'パスワード更新';

  @override
  String get forgotPasswordMismatchTitle => 'パスワードが一致しません';

  @override
  String get forgotPasswordMismatchMessage => '新しいパスワードと確認入力を見直してください。';

  @override
  String get forgotPasswordUiReadyTitle => '再設定UIは実装済みです';

  @override
  String get forgotPasswordUiReadyMessage => 'UI実装は完了しました。次はAPI連携です。';

  @override
  String get forgotPasswordRecoverFailed => 'アクセス復旧に失敗しました。認証コードを確認してください。';

  @override
  String get commonOk => '了解';

  @override
  String get commonConfirm => '確認';

  @override
  String get commonPleaseWait => 'お待ちください';

  @override
  String get commonBackToLogin => 'ログインへ戻る';

  @override
  String get homeTitle => 'ホーム';

  @override
  String get mainTabHome => 'ホーム';

  @override
  String get mainTabAssets => 'サマリー';

  @override
  String get mainTabHotel => 'ホテル';

  @override
  String get mainTabDiscussion => '掲示板';

  @override
  String get mainTabInvestment => 'ファンド';

  @override
  String get mainTabProfile => 'マイページ';

  @override
  String get mainTabKizunark => 'KIZUNARK';

  @override
  String get mainTabSettings => '設定';

  @override
  String get homeHeroTitle => '投資サマリー';

  @override
  String get homeHeroSubtitle => '保有状況、評価損益、利用可能資金をすぐに確認できます。';

  @override
  String get homeHeroAssetsLabel => '総資産';

  @override
  String get homeHeroPnlLabel => '評価損益';

  @override
  String get homeHeroCashLabel => '利用可能資金';

  @override
  String homeWelcomeUser(Object name) {
    return 'おかえりなさい、$name';
  }

  @override
  String get homeHeroTotalAssetsAmountLabel => '総資産額';

  @override
  String get homeHeroMonthlyDelta => '+¥127,500（前月比 +3.4%）';

  @override
  String get homeHeroActiveInvestmentLabel => '運用中';

  @override
  String get homeHeroTotalDividendsLabel => '累計分配金';

  @override
  String get homeTopBannerTitle => '未来の資産を、\n信頼できる不動産で。';

  @override
  String get homeTopBannerBody => '厳選した日本の不動産に、1万円からスマートに投資。';

  @override
  String get homeTopBannerRegisterAction => '新規登録（無料）';

  @override
  String get homeGuestBrowsingTitle => 'ログインせずに閲覧中';

  @override
  String get homeGuestBrowsingBody => '投資するにはアカウントが必要です';

  @override
  String get homeGuestRegisterBonusTitle => '新規会員無料登録で';

  @override
  String get homeGuestRegisterBonusBar => '3,000円分の投資金をプレゼント';

  @override
  String get homeLotteryEntryTitle => '抽選チャンス';

  @override
  String get homeLotteryEntryBody => 'ルーレットを回して宿泊優待券を当てましょう。';

  @override
  String get homeLotteryEntryAction => '抽選する';

  @override
  String get benefitLotteryDialogTitle => 'ルーレットを回す';

  @override
  String get benefitLotteryCenterLabel => 'SPIN';

  @override
  String benefitLotteryMockPrizeTitle(Object grade) {
    return '$grade賞';
  }

  @override
  String get benefitLotteryNoWinTitle => 'はずれ';

  @override
  String get benefitLotteryDisclaimer =>
      '※各賞は宿泊優待券（1泊ご招待）です。金額は相当額の目安で、現金化・差額充当はできません。';

  @override
  String get benefitLotterySpinAction => 'ルーレットを回す';

  @override
  String get benefitLotteryRequestingAction => '抽選準備中…';

  @override
  String get benefitLotterySpinningAction => '抽選中…';

  @override
  String get benefitLotteryDetailsAction => '詳しく';

  @override
  String get benefitLotteryDrawFailed => '抽選を完了できませんでした。もう一度お試しください。';

  @override
  String get benefitLotteryWinCongratulations => '当選おめでとうございます！';

  @override
  String benefitLotteryWinPrizeMessage(Object grade) {
    return '$grade賞 宿泊優待券に当選しました';
  }

  @override
  String benefitLotteryWinExpiration(Object date) {
    return '有効期限：$dateまで';
  }

  @override
  String get benefitLotteryWinDateLabel => '当選日';

  @override
  String get benefitLotteryWinFundLabel => '対象ファンド';

  @override
  String get benefitLotteryWinCouponCodeLabel => 'クーポンコード';

  @override
  String get benefitLotteryWinConfirmAction => '確認する';

  @override
  String get benefitLotteryWinHistoryNote => '当選履歴と優待券はホテルのクーポン一覧からいつでも確認できます';

  @override
  String get benefitLotteryWinMockFundName => '第12号 長野白馬';

  @override
  String get benefitLotteryStatusTitle => '優待ステータス';

  @override
  String get benefitLotteryStatusHeroEyebrow => 'OWNER\'S BENEFIT';

  @override
  String get benefitLotteryStatusHeroTitle => 'オーナーズ優待';

  @override
  String get benefitLotteryStatusHeroCaption => '好きな時に好きなだけ';

  @override
  String get benefitLotteryStatusFindFundsAction => '募集中ファンドを見る →';

  @override
  String get benefitLotteryStatusEvaluationTitle => '総合評価について';

  @override
  String get benefitLotteryStatusPrizeListTitle => '賞品一覧';

  @override
  String get benefitLotteryStatusPrizeExampleTitle => '賞品の例';

  @override
  String get benefitLotteryStatusPrizeSubtitle => '1泊ご招待';

  @override
  String get benefitLotteryStatusPrizeLockedSubtitle => '1泊ご招待 ・ 対象施設で利用可';

  @override
  String benefitLotteryStatusPrizeName(Object grade) {
    return '$grade賞 宿泊優待券';
  }

  @override
  String benefitLotteryStatusApproxAmount(Object amount) {
    return '$amount相当';
  }

  @override
  String get benefitLotteryStatusHistoryTitle => '当選履歴';

  @override
  String get benefitLotteryStatusRulesTitle => 'ご利用ルール';

  @override
  String get homeAttractionSectionTitle => 'StellaViaの魅力';

  @override
  String get homeAttractionAreaTitle => 'ホテル・旅館・リゾートに';

  @override
  String get homeAttractionAreaBody => '特化。';

  @override
  String get homeAttractionStructureTitle => '投資した宿に、';

  @override
  String get homeAttractionStructureBody => '実際に泊まれる。';

  @override
  String get homeAttractionFundsTitle => '二重構造で、';

  @override
  String get homeAttractionFundsBody => '資産を守る。';

  @override
  String get homeAttractionAreaDetailBody => '観光需要を直接リターンに変える投資です。';

  @override
  String get homeAttractionStructureDetailBody => '旅の体験そのものが、リターンになります。';

  @override
  String get homeAttractionShieldDetailBody => '会社が先にリスクを負う構造です。';

  @override
  String get homeAttractionShieldFirstLabel => '第1の盾';

  @override
  String get homeAttractionShieldFirstBody => 'Stella Asset株式会社\nの劣後出資';

  @override
  String get homeAttractionShieldSecondLabel => '第2の盾';

  @override
  String get homeAttractionShieldSecondBody => '宿泊運営会社\nの劣後出資';

  @override
  String get homeAttractionShieldFootnote =>
      '案件ごとに劣後出資額は異なります（10%から）。詳しくは案件概要欄をご覧ください。';

  @override
  String get homeInvestmentFlowTitle => '投資の流れ';

  @override
  String get homeInvestmentFlowStep1Title => '会員登録';

  @override
  String get homeInvestmentFlowStep1Body => 'メールアドレスで即時登録';

  @override
  String get homeInvestmentFlowStep2Title => '本人確認';

  @override
  String get homeInvestmentFlowStep2Body => '安全に本人認証を行います';

  @override
  String get homeInvestmentFlowStep3Title => '投資開始';

  @override
  String get homeInvestmentFlowStep3Body => '厳選ファンドへの投資が可能に';

  @override
  String get homeCampaignRegistrationBonus => '＋ 宿主登録で 3,000 マイル';

  @override
  String get homeCampaignTitle => 'キャンペーン';

  @override
  String get homeFundCampaign => 'ファンドキャンペーン';

  @override
  String get homeFirstInvestment => '初回のファンド投資で';

  @override
  String get homeCampaignMaximum => '最大';

  @override
  String homeAccountName(String name) {
    return '$name さま';
  }

  @override
  String homeRegistrationStep(int step) {
    return 'STEP $step / 4';
  }

  @override
  String get homeRegistrationTitle => '本登録で、投資をはじめましょう';

  @override
  String get homeRegistrationHint => '所要時間 約5分｜本人確認書類をご用意ください';

  @override
  String get homeReviewTitle => '本登録を審査中です';

  @override
  String get homeReviewHint => '結果はプッシュ通知とメールでお知らせします。';

  @override
  String get homeTasksTitle => '対応が必要な手続き';

  @override
  String homeTasksCount(int count) {
    return '$count件';
  }

  @override
  String get homeTasksDepositPending => '入金待ち';

  @override
  String get homeTasksDepositConfirming => '入金確認待ち';

  @override
  String get homeTasksSignature => '電子契約への署名';

  @override
  String get homeTasksViewAll => 'すべての手続きを確認する';

  @override
  String get homeTasksViewContract => '契約内容を確認する';

  @override
  String get homeSummaryLabel => 'SUMMARY';

  @override
  String get homeSummaryRate => '宿主マイル獲得率';

  @override
  String get homeSummaryMiles => '保有宿主マイル';

  @override
  String get homeReminderProfileTitle => '本人確認を完了してください';

  @override
  String get homeReminderProfileBody => '登録情報をご確認のうえ、お進みください。';

  @override
  String get homeReminderProfileBadge => '要対応';

  @override
  String get homeReminderVerifyAction => '認証する';

  @override
  String get homeReminderEmailVerificationTitle => 'メールアドレス確認';

  @override
  String get homeReminderEmailVerificationBody =>
      'このアカウントはメールアドレスがないため、メールアドレスを入力して確認してください';

  @override
  String get homeReminderPhoneVerificationTitle => '電話番号認証';

  @override
  String get homeReminderPhoneVerificationBody =>
      'このアカウントは電話番号認証が未完了です。電話番号を入力して認証してください';

  @override
  String get homeReminderRealPersonVerificationTitle => '本人確認';

  @override
  String get homeReminderRealPersonVerificationBody =>
      'このアカウントは本人確認が未完了です。本人確認を完了してください';

  @override
  String get memberProfileEditRequiresFaceVerificationTitle => '先に本人確認が必要です';

  @override
  String get memberProfileEditRequiresFaceVerificationMessage =>
      '提出済みの本人確認情報を編集する前に、本人確認を完了してください。';

  @override
  String get walletWithdrawRequiresFaceVerificationTitle => '先に本人確認が必要です';

  @override
  String get walletWithdrawRequiresFaceVerificationMessage =>
      '出金を続ける前に、本人確認を完了してください。';

  @override
  String get homeReminderCoolingOffTitle => 'クーリングオフ期間中';

  @override
  String get homeReminderCoolingOffBody =>
      '「商業ビル心斎橋」契約書面交付日 3/2 → 取消期限 3/10（8日間）';

  @override
  String get homeReminderCoolingOffBadge => '残り5日';

  @override
  String get homeReminderCoolingOffAction => '取消手続き';

  @override
  String get homeMemberFundsTitle => '宿主ファンド一覧';

  @override
  String get homeFundSubscriptionRate => '応募率';

  @override
  String get homeFeaturedFundsTitle => '最新ファンド';

  @override
  String get homeFeaturedHotelsTitle => '泊まれるホテル';

  @override
  String homeFeaturedFundRemainingDays(Object days) {
    return '残り $days日';
  }

  @override
  String get homeFeaturedFundApplyAction => 'このファンドに申し込む';

  @override
  String get homeFeaturedFundViewDetailAction => '詳細を見る';

  @override
  String get homeFeaturedFundsViewAll => 'すべて見る';

  @override
  String get homeFeaturedHotelsSearch => '探す';

  @override
  String get homeViewAllAction => '一覧を見る';

  @override
  String get homeOfficialSiteAction => 'StellaVia公式サイト';

  @override
  String get homeOfficialSiteOpenFailed => '公式サイトを開けませんでした。';

  @override
  String get homeEstimatedYieldLabel => '想定利回り';

  @override
  String get homeFreeMarketTitle => 'フリーマーケット';

  @override
  String get homeFreeMarketStatusListed => '出品中';

  @override
  String get homeFreeMarketSoldUnitsLabel => '約定口数';

  @override
  String get homeFreeMarketUnitPriceLabel => '販売単価';

  @override
  String get homeFreeMarketEmptyState => '現在公開中のフリーマーケット案件はありません。';

  @override
  String get homeTagOpen => '募集中';

  @override
  String get homeTagLottery => '抽選';

  @override
  String get homeTagUpcoming => '募集前';

  @override
  String get homeActiveFundsTitle => '運用中ファンド';

  @override
  String get homeInvestedAmountLabel => '投資額';

  @override
  String get homeNextDividendLabel => '次回分配予定';

  @override
  String get homeShowMoreAction => 'もっと見る';

  @override
  String get homeShowLessAction => '表示を減らす';

  @override
  String get homeMockFeaturedFundA => '東京都港区 プレミアムレジデンス赤坂';

  @override
  String get homeMockFeaturedFundB => '大阪市中央区 商業ビル心斎橋';

  @override
  String get homeMockFeaturedFundC => '京都市東山区 町家リノベホテル';

  @override
  String get homeMockFeaturedMetaA => '12ヶ月 ・ 2億円';

  @override
  String get homeMockFeaturedMetaB => '18ヶ月 ・ 1.5億円';

  @override
  String get homeMockFeaturedMetaC => '24ヶ月 ・ 3億円';

  @override
  String get homeMockActiveFundA => '渋谷区 オフィスビル #12';

  @override
  String get homeMockActiveFundB => '名古屋市 物流施設 #09';

  @override
  String get homeMockActiveFundC => '福岡市 レジデンスファンド #07';

  @override
  String get homeMockActiveFundD => '札幌市 複合施設ファンド #03';

  @override
  String get fundListHeading => 'HOTEL FUNDS';

  @override
  String get fundListIntro =>
      '現在募集中・運用中・過去のファンドを一覧で開示します。各ステータス毎にソートでき、気になるファンドは詳細ページに進めます。';

  @override
  String get fundListRiskNotice =>
      '※想定利回りは将来の運用成果を保証するものではありません。元本割れが生じるおそれがあります。';

  @override
  String get fundListTitle => 'ファンド一覧';

  @override
  String get fundListFilterAll => 'すべて';

  @override
  String get fundListFilterOperating => '運用中';

  @override
  String get fundListFilterOperatingEnded => '運用終了';

  @override
  String get fundListFilterOpen => '募集中';

  @override
  String get fundListFilterUpcoming => '募集前';

  @override
  String get fundListFilterFavorites => 'お気に入り';

  @override
  String get fundListFilterClosed => '募集終了';

  @override
  String get fundListFilterCompleted => '募集完成';

  @override
  String get fundListFilterFailed => '募集失敗';

  @override
  String get fundListYieldLabel => '利回り';

  @override
  String get fundListPeriodLabel => '運用期間';

  @override
  String fundListMinimumInvestmentValue(Object amount) {
    return '$amount円〜';
  }

  @override
  String get fundListMethodLabel => '募集方式';

  @override
  String get fundListMethodLottery => '抽選';

  @override
  String get fundListGainTypeIncomeGain => 'インカムゲイン';

  @override
  String get fundListGainTypeCapitalGain => 'キャピタルゲイン';

  @override
  String get fundListGainTypeMixed => '混合型（インカム＋キャピタル）';

  @override
  String get fundListMethodUnknown => '未設定';

  @override
  String fundListAppliedAmount(Object amount, Object progress) {
    return '応募金額 $amount（$progress）';
  }

  @override
  String homeFundOfferingStart(String start) {
    return '募集開始 $start';
  }

  @override
  String fundListOpenStartAt(Object start) {
    return '募集開始 $start〜';
  }

  @override
  String get fundListViewDetail => '詳細→';

  @override
  String get fundListLoadError => 'ファンド一覧の取得に失敗しました。再度お試しください。';

  @override
  String get fundListRetry => '再試行';

  @override
  String get fundListEmpty => 'この条件に一致するファンドがありません。';

  @override
  String get fundListStatusOperating => '運用中';

  @override
  String get fundListStatusOperatingEnded => '運用終了';

  @override
  String get fundListStatusOpen => '募集中';

  @override
  String get fundListStatusUpcoming => '募集前';

  @override
  String get fundListStatusClosed => '募集終了';

  @override
  String get fundListStatusCompleted => '募集完成';

  @override
  String get fundListStatusFailed => '募集失敗';

  @override
  String get fundListStatusUnknown => '未設定';

  @override
  String fundListVolume(Object number) {
    return 'Vol. $number';
  }

  @override
  String get hotelBrandMark => 'STELLAVIA STAY';

  @override
  String get hotelHeroTitle => '投資をもっとリアルな価値へ。';

  @override
  String get hotelHeroSubtitle => 'TJ BROTHERS運営の宿を予約できます。';

  @override
  String get hotelTabHeadline => '京都町家と厳選民泊';

  @override
  String get hotelTabSubtitle => '投資家の都市資産から、予約できるリアルな宿泊体験へ。';

  @override
  String get hotelDestinationLabel => '目的地';

  @override
  String get hotelDefaultDestination => 'すべての地域';

  @override
  String get hotelAreaOsaka => '大阪';

  @override
  String get hotelAreaKyoto => '京都';

  @override
  String get hotelAreaHakuba => '白馬';

  @override
  String get hotelPropertyTypeLabel => '宿泊タイプ';

  @override
  String get hotelCheckInDateLabel => '宿泊日';

  @override
  String get hotelGuestFieldLabel => '宿泊人数';

  @override
  String get hotelSearchKeywordHint => 'ホテル名・エリア・駅名';

  @override
  String get hotelSearchAction => '空室を検索';

  @override
  String hotelSearchNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count泊',
      one: '1泊',
    );
    return '$_temp0';
  }

  @override
  String hotelSearchSummaryLine(
    Object destination,
    Object dateRange,
    Object nights,
  ) {
    return '$destination、 $dateRange、 $nights';
  }

  @override
  String get hotelSearchConditionsTitle => '検索条件';

  @override
  String get hotelSearchConditionsHint => '概要バーから表示';

  @override
  String get hotelQuickActionUserInfo => '会員情報';

  @override
  String get hotelQuickActionStayBenefits => '宿泊特典';

  @override
  String get hotelQuickActionOrders => '予約一覧';

  @override
  String get hotelQuickActionCheckIn => 'チェックイン';

  @override
  String get hotelQuickActionContacts => '宿泊者';

  @override
  String get hotelQuickActionCoupons => 'クーポン';

  @override
  String get hotelQuickActionContact => 'お問い合わせ';

  @override
  String get hotelTodayCheckInTitle => 'チェックイン';

  @override
  String get hotelTodayCheckInEmpty => 'チェックインできる予約はありません。';

  @override
  String get hotelTodayCheckInAction => 'チェックインする';

  @override
  String get hotelTodayCheckOutAction => 'チェックアウト';

  @override
  String get hotelTodayCheckInDialogTitle => 'チェックイン';

  @override
  String get hotelTodayCheckInDialogMessage => 'ホテルに到着してチェックイン手続きを行っていますか？';

  @override
  String get hotelTodayCheckOutDialogTitle => 'チェックアウト';

  @override
  String get hotelTodayCheckOutDialogMessage => 'チェックアウト手続きを行いますか？';

  @override
  String get hotelTodayCheckInSuccess => 'チェックインしました。';

  @override
  String get hotelTodayCheckInFailed => 'チェックインできませんでした。';

  @override
  String get hotelTodayCheckOutSuccess => 'チェックアウトしました。';

  @override
  String get hotelTodayCheckOutFailed => 'チェックアウトできませんでした。';

  @override
  String get hotelTodayCheckInCompleted => 'チェックイン済み';

  @override
  String get hotelTodayCheckInWaiting => 'チェックイン待ち';

  @override
  String get hotelTodayCheckInStaying => '宿泊中';

  @override
  String get hotelTodayCheckOutCompleted => 'チェックアウト済み';

  @override
  String get hotelTodayCheckInTimeLabel => 'チェックイン時間：';

  @override
  String get hotelTodayCheckOutTimeLabel => 'チェックアウト時間：';

  @override
  String get hotelTodayCheckInRoomTypeLabel => '部屋タイプ：';

  @override
  String get hotelTodayCheckInRoomNoLabel => '部屋番号：';

  @override
  String get hotelTodayCheckInGuestLabel => '宿泊者：';

  @override
  String get hotelTodayCheckInGuestCountLabel => '客数：';

  @override
  String get hotelTodayCheckInStatusLabel => 'チェックイン状況：';

  @override
  String get hotelTodayCheckInRoomPasswordLabel => '部屋のパスワード：';

  @override
  String get hotelTodayCheckInNoData => 'データなし';

  @override
  String get hotelTodayCheckInWifiLabel => 'Wi-Fi：';

  @override
  String get hotelTodayCheckInWifiValue => 'ID: Tanimachikun\nPW: 12345678';

  @override
  String hotelTodayCheckInWifiPassword(Object password) {
    return 'PW: $password';
  }

  @override
  String hotelTodayCheckInRoomNo(Object roomNo) {
    return '客室 $roomNo';
  }

  @override
  String get hotelMemberProfileTitle => 'プロフィール';

  @override
  String get hotelStayBenefitsTitle => '宿泊特典';

  @override
  String get hotelStayBenefitSingleNightOnly => '宿泊特典は1泊のみ選択できます';

  @override
  String get hotelStayBenefitUnavailableForDate => '現在の日付は宿泊特典対象外です';

  @override
  String get hotelMemberProfileNickname => 'ニックネーム';

  @override
  String get hotelMemberProfileEmail => 'メールアドレス';

  @override
  String get hotelMemberProfilePhone => '電話番号';

  @override
  String get hotelMemberProfileGender => '性別';

  @override
  String get hotelMemberProfileBirthday => '誕生日';

  @override
  String get hotelMemberProfileMemberLevel => '会員レベル';

  @override
  String get hotelMemberProfileAboutLevel => '会員について';

  @override
  String get hotelMemberProfileEdit => '編集';

  @override
  String get hotelMemberProfileUnset => '未設定';

  @override
  String get hotelMemberProfileGenderMale => '男性';

  @override
  String get hotelMemberProfileGenderFemale => '女性';

  @override
  String get hotelMemberProfileSave => '保存';

  @override
  String get hotelMemberProfilePhoneCountryCode => '国番号';

  @override
  String get hotelMemberProfilePhoneNumber => '電話番号';

  @override
  String get hotelMemberProfileSaveSuccess => 'ユーザー情報を更新しました。';

  @override
  String get hotelMemberProfileSaveFailed => 'ユーザー情報を更新できませんでした。もう一度お試しください。';

  @override
  String hotelMemberProfileLevelWithDiscount(Object level, int discount) {
    return '$level · $discount% OFF';
  }

  @override
  String get hotelFilterAllTypes => 'すべての宿';

  @override
  String get hotelSortRecommended => '厳選おすすめ';

  @override
  String get hotelSortPriceLow => '価格順';

  @override
  String get hotelSortPriceHigh => '価格順';

  @override
  String get hotelSortMiles => 'マイル';

  @override
  String get hotelSortMilesAscending => 'マイルの少ない順';

  @override
  String get hotelSortMilesDescending => 'マイルの多い順';

  @override
  String get hotelSortPriceAscending => '価格の低い順';

  @override
  String get hotelSortPriceDescending => '価格の高い順';

  @override
  String get hotelToolbarSort => '並び替え';

  @override
  String get hotelToolbarFilter => '絞り込み';

  @override
  String get hotelToolbarMap => '地図';

  @override
  String get hotelMapListButton => 'リスト';

  @override
  String get hotelMapNearbyButton => '周辺';

  @override
  String get hotelGuestAdults => '大人';

  @override
  String get hotelGuestChildren => '子ども';

  @override
  String get hotelGuestAdultAge => '13歳以上';

  @override
  String get hotelGuestChildAge => '12歳以下';

  @override
  String get hotelGuestRooms => '宿泊室数';

  @override
  String get hotelNoRoomsCount => '検索結果（空室のあるホテル）　0件';

  @override
  String get hotelNoRoomsTitle => '条件に合う空室が見つかりませんでした';

  @override
  String get hotelNoRoomsHint => '日付や人数・部屋数を変更して、\nもう一度検索してください。';

  @override
  String get hotelChangeCriteria => '条件を変更する';

  @override
  String get hotelQuotaTitle => '同時に予約できる室数が足りません。';

  @override
  String get hotelQuotaBody =>
      'ご検索の条件では、同時予約保有数を超えてしまうため予約できません。\n宿主マイル管理ページをご覧ください。';

  @override
  String get hotelQuotaCriteria => 'ご検索の条件';

  @override
  String hotelQuotaRequest(String nights, String rooms, int total) {
    return '$nights × $rooms（$total室分）';
  }

  @override
  String hotelQuotaMaximum(int count) {
    return '$count室まで';
  }

  @override
  String get hotelQuotaBooked => '予約中';

  @override
  String get hotelQuotaNote =>
      '※同時予約保有数は、予約の取りすぎを防ぐための上限です。チェックアウト後、予約できる室数が戻ります。\n宿泊日・泊数・部屋数を変更して再度検索ください。';

  @override
  String get hotelQuotaManagement => '宿主マイル管理ページへ';

  @override
  String hotelGuestRoomQuota(int count) {
    return '同時予約可能数：あと$count室';
  }

  @override
  String hotelGuestSummary(int guests, int rooms) {
    return '大人$guests名・$rooms室';
  }

  @override
  String hotelSummaryAdults(int count) {
    return '大人$count名';
  }

  @override
  String hotelSummaryChildren(int count) {
    return '子ども$count名';
  }

  @override
  String hotelSummaryRooms(int count) {
    return '$count室';
  }

  @override
  String hotelSearchGuestCounts(int adults, int children) {
    return '大人$adults名・子ども$children名';
  }

  @override
  String hotelGuestDetailedSummary(int adults, int children, int rooms) {
    return '大人$adults名・子ども$children名・$rooms室';
  }

  @override
  String get hotelDetailStayDateLabel => '宿泊日 · 退室日';

  @override
  String get hotelDetailGuestRoomLabel => '宿泊人数 · 客室';

  @override
  String get hotelDetailAvailableRooms => '選べる客室';

  @override
  String hotelDetailRemainingRoomsShort(int count) {
    return '残り$count室';
  }

  @override
  String hotelDetailMinimumStay(int count) {
    return '最低宿泊日数$count泊';
  }

  @override
  String hotelDetailRoomCapacity(int count) {
    return '$count名まで';
  }

  @override
  String hotelDetailRoomBaseOccupancy(int count) {
    return '基本人数 $count名';
  }

  @override
  String hotelDetailRoomArea(Object size) {
    return '面積 $size㎡';
  }

  @override
  String hotelDetailBedrooms(int count) {
    return '寝室 $count室';
  }

  @override
  String hotelDetailBathrooms(int count) {
    return '浴室 $count室';
  }

  @override
  String hotelDetailBedSummary(Object name, int quantity, Object width) {
    return '$name: $quantity台 $width';
  }

  @override
  String get hotelRoomBedUnitDefault => '台';

  @override
  String get hotelRoomBedUnitFuton => '枚';

  @override
  String hotelRoomBedSummary(Object name, int quantity, Object unit) {
    return '$name: $quantity$unit';
  }

  @override
  String hotelRoomBedSummaryWithWidth(Object summary, Object width) {
    return '$summary ($width)';
  }

  @override
  String hotelRoomBedWidth(Object width) {
    return '幅${width}cm';
  }

  @override
  String get hotelRoomFacilitiesTitle => '部屋の設備';

  @override
  String get hotelRoomDescriptionTitle => '部屋詳細';

  @override
  String get hotelRoomFacilityGuestRoom => '客室';

  @override
  String get hotelRoomFacilityBathroomAmenities => '浴室設備';

  @override
  String get hotelRoomFacilitySupplies => '備品';

  @override
  String get hotelRoomFacilityLending => '貸出品';

  @override
  String get hotelDetailPayableAmount => 'お支払い金額';

  @override
  String hotelDetailTaxNote(int nights, int rooms) {
    return '$nights日 · $rooms室';
  }

  @override
  String get hotelDetailBookNow => '今すぐ予約';

  @override
  String get hotelDetailUseStayBenefitBookNow => '宿泊特典で予約';

  @override
  String get hotelMilesTabLabel => 'マイルで予約';

  @override
  String get hotelDetailOrdinaryBookNow => '通常予約';

  @override
  String hotelStayBenefitStatusAvailable(Object amount) {
    return '宿泊特典券を利用できます · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitStatusChecking => '宿泊特典券の利用可否を確認中です';

  @override
  String get hotelStayBenefitStatusInfoUnavailable => '宿泊特典券の利用可否を確認できません';

  @override
  String get hotelStayBenefitStatusDateUnavailable => '現在の日付は宿泊特典対象外です';

  @override
  String get hotelStayBenefitStatusOneNightOnly => '宿泊特典券は1泊のみ利用できます';

  @override
  String get hotelStayBenefitStatusOneRoomOnly => '宿泊特典券は1室のみ予約できます';

  @override
  String get hotelStayBenefitStatusNoTicket => '利用可能な宿泊特典券がありません';

  @override
  String hotelStayBenefitStatusAmountInsufficient(Object amount) {
    return '宿泊特典券の金額が不足しているため、この予約では利用できません · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitOrdinaryBookingTitle => '通常予約として続行';

  @override
  String get hotelStayBenefitOrdinaryBookingMessage =>
      '現在の条件では宿泊特典券を利用できません。今回は通常予約として続行します。';

  @override
  String get hotelStayBenefitOrdinaryBookingConfirm => '通常予約を続ける';

  @override
  String get hotelStayBenefitTicketConfirmTitle => '宿泊特典券';

  @override
  String get hotelStayBenefitTicketChecking => '利用可能な券を確認中です';

  @override
  String get hotelStayBenefitTicketNotSelected => '未選択';

  @override
  String hotelStayBenefitTicketSelected(Object amount, Object ticketNo) {
    return '¥$amount円 · $ticketNo';
  }

  @override
  String get hotelStayBenefitNoSuitableTicketTitle => '適した宿泊特典券がありません';

  @override
  String get hotelStayBenefitNoSuitableTicketMessage =>
      '現在の予約金額を超える宿泊特典券がありません。予約を続けますか？';

  @override
  String get hotelStayBenefitNoSuitableTicketConfirm => '予約を続ける';

  @override
  String get hotelDetailSelectRoomFirst => '客室を選択してください';

  @override
  String get hotelAssignOccupancyFailed =>
      '客室数を更新できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get hotelAssignOccupancyDialogTitle => 'ご案内';

  @override
  String get hotelAssignOccupancyDialogConfirm => '確認';

  @override
  String hotelDetailExtraGuestCount(int count) {
    return '追加料金人数：$count名';
  }

  @override
  String hotelDetailExtraGuestPrice(Object price) {
    return '追加料金：$price';
  }

  @override
  String get hotelDetailBookingComingSoon => '予約フローは後で接続します';

  @override
  String get hotelCurrencyCode => '円';

  @override
  String get hotelBookingConfirmTitle => '予約確認';

  @override
  String get hotelBookingCheckInDate => 'チェックイン日';

  @override
  String get hotelBookingCheckOutDate => 'チェックアウト日';

  @override
  String get hotelBookingOfficialBooking => 'アパートメントホテル · 客室予約';

  @override
  String get hotelBookingSelectedRooms => '選択した客室：';

  @override
  String get hotelBookingEditContent => '予約内容を変更';

  @override
  String get hotelBookingCouponOff => 'クーポン利用可';

  @override
  String get hotelBookingCoupons => 'クーポン';

  @override
  String hotelBookingCouponsAvailable(int count) {
    return '$count件利用可';
  }

  @override
  String get hotelBookingNoCoupons => '利用できません';

  @override
  String get hotelCouponsTitle => 'クーポン';

  @override
  String hotelCouponsOrdinarySegment(int count) {
    return 'クーポン $count';
  }

  @override
  String hotelFundBenefitTicketsSegment(int count) {
    return '宿泊特典 $count';
  }

  @override
  String get hotelCouponsEmpty => 'クーポンはありません';

  @override
  String get hotelFundBenefitTicketsEmpty => '宿泊特典券はありません';

  @override
  String get hotelMemberContactsTitle => 'よく使う宿泊者';

  @override
  String get hotelMemberContactsEmpty => 'よく使う宿泊者はまだありません。';

  @override
  String get hotelMemberContactsDefault => 'デフォルト';

  @override
  String get hotelMemberContactsAddAction => '連絡先を追加';

  @override
  String get hotelMemberContactsEditTitle => '連絡先を編集';

  @override
  String get hotelMemberContactsSaveAction => '保存';

  @override
  String get hotelMemberContactsRequiredMessage => '必須項目を入力してください。';

  @override
  String get hotelMemberContactsSavedMessage => '連絡先を保存しました。';

  @override
  String get hotelMemberContactsSaveFailedMessage => '連絡先を保存できませんでした。';

  @override
  String get hotelMemberContactsCountryLoading => '国/地域を読み込み中';

  @override
  String get hotelMemberContactsDeleteAction => '削除';

  @override
  String get hotelMemberContactsDeleteConfirmTitle => '連絡先を削除しますか？';

  @override
  String get hotelMemberContactsDeleteConfirmMessage => '削除した連絡先は元に戻せません。';

  @override
  String get hotelMemberContactsDeletedMessage => '連絡先を削除しました。';

  @override
  String get hotelMemberContactsDeleteFailedMessage => '連絡先を削除できませんでした。';

  @override
  String get hotelBookingUseSavedContactAction => '登録済み宿泊者';

  @override
  String get hotelCouponsSelectTitle => 'クーポンを選択';

  @override
  String get hotelCouponsClearSelection => '使用しない';

  @override
  String hotelCouponsAvailableSegment(int count) {
    return '利用可 $count';
  }

  @override
  String hotelCouponsUnavailableSegment(int count) {
    return '対象外 $count';
  }

  @override
  String get hotelCouponTypeDiscount => '割引券';

  @override
  String get hotelCouponTypeVoucher => '金券';

  @override
  String get hotelCouponTypeSpecial => '特別券';

  @override
  String hotelCouponsQuantity(int count) {
    return '$count件';
  }

  @override
  String hotelCouponsValidPeriod(Object begin, Object end) {
    return '$begin - $end';
  }

  @override
  String get hotelCouponSpecialPrimarySuffix => '日';

  @override
  String get hotelCouponSpecialSecondary => '泊';

  @override
  String get hotelFundBenefitTicketAmountCaption => '基金宿泊特典';

  @override
  String get hotelFundBenefitTicketNoLabel => '特典券番号';

  @override
  String get hotelFundBenefitTicketGrantMethodLabel => '発行方法';

  @override
  String get hotelFundBenefitTicketGrantDateLabel => '発行日';

  @override
  String get hotelFundBenefitTicketUsedDateLabel => '利用日';

  @override
  String get hotelFundBenefitTicketOrderLabel => '注文ID';

  @override
  String get hotelFundBenefitTicketGrantMethodSystem => 'システム発行';

  @override
  String get hotelFundBenefitTicketGrantMethodManual => '手動発行';

  @override
  String get hotelFundBenefitTicketStatusUnused => '未使用';

  @override
  String get hotelFundBenefitTicketStatusUsed => '使用済み';

  @override
  String get hotelFundBenefitTicketStatusVoided => '無効';

  @override
  String get hotelFundBenefitTicketStatusUnknown => '不明';

  @override
  String get hotelBookingPaymentTitle => 'お支払い方法を選択';

  @override
  String get hotelBookingCreditCardPay => 'クレジットカード決済';

  @override
  String get hotelBookingAccountBalancePay => '待機資金で支払う';

  @override
  String get hotelBookingAccountBalanceLoading => '利用可能残高を読み込み中';

  @override
  String hotelBookingAccountBalanceAvailable(num balance) {
    return '利用可能残高：$balance 円';
  }

  @override
  String hotelBookingRegisteredCards(int count) {
    return '登録済みカード $count件';
  }

  @override
  String get hotelBookingAddCreditCard => 'クレジットカードを追加';

  @override
  String get hotelBookingAlipay => 'Alipay';

  @override
  String get hotelBookingWechatPay => 'WechatPay';

  @override
  String get hotelBookingBookerInfoTitle => '予約者情報を入力';

  @override
  String get hotelBookingRoomGuestInfoTitle => '宿泊者情報を入力';

  @override
  String get hotelBookingGuestName => '宿泊者氏名';

  @override
  String get hotelBookingLastName => '姓';

  @override
  String get hotelBookingFirstName => '名';

  @override
  String get hotelBookingCountryRegion => '国/地域';

  @override
  String get hotelBookingEmail => 'メールアドレス';

  @override
  String get hotelBookingPhoneNumber => '携帯電話番号';

  @override
  String get hotelBookingAdults => '大人人数';

  @override
  String get hotelBookingChildren => '子供人数';

  @override
  String get hotelBookingInvoice => '領収書';

  @override
  String get hotelBookingUseGuestName => '予約者名を使用';

  @override
  String get hotelBookingUseBookerInfoForGuest => '予約者情報を使用';

  @override
  String get hotelBookingInvoiceTitle => '宛名';

  @override
  String get hotelBookingMessageTitle => '予約メッセージ';

  @override
  String get hotelBookingMessageHint => '特別なご要望は保証できませんが、できる限り対応いたします';

  @override
  String get hotelBookingConfirmAction => '予約を確認';

  @override
  String get hotelBookingRequiredFieldsMissing => '予約者の必須情報を入力してください。';

  @override
  String get hotelBookingRoomGuestRequiredFieldsMissing =>
      '各部屋の宿泊者必須情報を入力してください。';

  @override
  String get hotelBookingCreateFailed => '仮予約を作成できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get hotelPaymentComingSoon => '支払いフローは後で接続します';

  @override
  String get hotelPaymentPageTitle => '支払い';

  @override
  String get hotelPaymentOrderIdLabel => '注文番号';

  @override
  String get hotelPaymentSelectCreditCardTitle => 'クレジットカードを選択';

  @override
  String get hotelPaymentSecureTitle => 'クレジットカード認証';

  @override
  String get hotelPaymentNoCreditCard => '先にクレジットカードを追加してください。';

  @override
  String get hotelPaymentCreditCardFailed =>
      'クレジットカード決済に失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get hotelPaymentCreditCardSuccess => 'お支払いが完了しました。注文をご確認ください。';

  @override
  String get hotelPaymentNativeConfigMissing => '決済アプリの設定が不足しています。';

  @override
  String get hotelPaymentWechatNotInstalled => 'WeChat がインストールされていません。';

  @override
  String get hotelPaymentAlipayNotInstalled => 'Alipay がインストールされていません。';

  @override
  String get hotelPaymentNativePayloadMissing =>
      'お支払いを開始できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get hotelPaymentNativeFailed => 'お支払いに失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get hotelPaymentNativeCancelled => 'お支払いはキャンセルされました。';

  @override
  String get hotelPaymentNativeSuccess => 'お支払いが完了しました。注文をご確認ください。';

  @override
  String get hotelPaymentAccountBalanceInsufficient => '待機資金の残高が支払い金額を下回っています。';

  @override
  String get hotelPaymentAddCreditCardAndPay => 'クレジットカードを追加して支払う';

  @override
  String get hotelPaymentExitTitle => 'お支払いはまだ完了していません';

  @override
  String get hotelPaymentExitMessage =>
      'この画面を閉じると、お支払い手続きが中断される可能性があります。終了しますか？';

  @override
  String get hotelPaymentExitConfirm => '終了する';

  @override
  String get hotelBookingResultAppBarTitle => '予約結果';

  @override
  String get hotelBookingResultTitle => 'ご予約はまだ完了していません';

  @override
  String get hotelBookingResultSuccessTitle => '予約が完了しました';

  @override
  String get hotelBookingResultOrderNumber => '予約番号';

  @override
  String get hotelBookingResultPaymentMethod => '支払方法';

  @override
  String get hotelBookingResultPaymentAmount => '支払金額';

  @override
  String get hotelBookingResultNoticeTitle => '15分以内にお支払いください';

  @override
  String get hotelBookingResultNotice =>
      '本画面は MR.T Travel から決済情報入力ページに誘導する画面です。下記ボタンを押すと決済情報入力画面に遷移します。15分以内に支払いがない場合、注文はキャンセルされます。';

  @override
  String get hotelBookingServiceProviderFooter =>
      '宿泊予約サービスは、MR.T Travel株式会社が提供しています。';

  @override
  String get hotelBookingResultBackToOrders => '注文履歴へ';

  @override
  String get hotelBookingResultPay => '支払いへ';

  @override
  String get hotelOrdersTitle => '注文履歴';

  @override
  String get hotelOrdersFilterAll => 'すべて';

  @override
  String get hotelOrdersFilterAwaitingPayment => '支払待ち';

  @override
  String get hotelOrdersFilterBooked => '予約済み';

  @override
  String get hotelOrdersFilterCancelled => 'キャンセル済み';

  @override
  String get hotelOrdersEmpty => '注文はありません';

  @override
  String get hotelOrdersLoadMore => 'さらに表示';

  @override
  String get hotelOrdersOrderNoPrefix => '注文番号 #';

  @override
  String get hotelOrdersAmountLabel => '注文金額';

  @override
  String get hotelOrdersCheckInLabel => '入室';

  @override
  String get hotelOrdersCheckOutLabel => '退室';

  @override
  String get hotelOrdersRebookAction => '再予約';

  @override
  String get hotelOrdersCancelAction => 'キャンセル';

  @override
  String get hotelOrdersDetailAction => '詳細を見る';

  @override
  String get hotelOrdersRebookComingSoon => '再予約フローは後で接続します';

  @override
  String get hotelOrdersCancelComingSoon => 'キャンセル機能は後で接続します';

  @override
  String get hotelOrdersCancelSuccess => 'キャンセルしました';

  @override
  String get hotelOrdersCancelFailed => 'キャンセル処理に失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get hotelOrdersDetailComingSoon => '注文詳細は後で接続します';

  @override
  String get hotelOrderDetailTitle => '注文詳細';

  @override
  String get hotelOrderDetailBookingTypeRoom => '部屋ごと予約';

  @override
  String get hotelOrderDetailGuestCountLabel => '宿泊人数';

  @override
  String get hotelOrderDetailTotalAmount => '合計金額';

  @override
  String get hotelOrderDetailCheckInGuide => 'チェックインガイド';

  @override
  String get hotelOrderDetailNoGuide => 'チェックインガイドはありません';

  @override
  String get hotelOrderDetailGatePassword => 'ゲートパスワード';

  @override
  String get hotelOrderDetailCopy => 'コピー';

  @override
  String get hotelOrderDetailCopied => 'コピーしました';

  @override
  String get hotelOrderDetailBookerInfo => '予約者情報';

  @override
  String get hotelOrderDetailGuestInfo => '宿泊者情報';

  @override
  String hotelOrderDetailGuestBadge(Object count) {
    return '$count名';
  }

  @override
  String get hotelOrderDetailCustomerName => '顧客名';

  @override
  String get hotelOrderDetailNationality => '国/地域';

  @override
  String get hotelOrderDetailEmail => 'メール';

  @override
  String get hotelOrderDetailPhone => '電話番号';

  @override
  String get hotelOrderDetailCreatedAt => '作成日時';

  @override
  String get hotelOrderDetailAdult => '大人';

  @override
  String get hotelOrderDetailRoomNumber => '部屋番号';

  @override
  String get hotelOrderDetailLocation => '位置';

  @override
  String get hotelOrderDetailCancelPolicy => 'キャンセルポリシー';

  @override
  String get hotelOrderDetailPayNow => '今払う';

  @override
  String get hotelOrderDetailRefundRequest => '払い戻しをリクエストする';

  @override
  String get hotelOrderDetailNotCheckedIn => '未入居';

  @override
  String get hotelOrderDetailCheckedIn => '入居済み';

  @override
  String get hotelOrderDetailMoreComingSoon => 'その他の操作は後で接続します';

  @override
  String get hotelOrderDetailMoreMenuTitle => 'その他の操作';

  @override
  String get hotelOrderDetailPaymentComingSoon => '支払いフローは後で接続します';

  @override
  String get hotelOrderDetailRefundComingSoon => '払い戻しフローは後で接続します';

  @override
  String get hotelOrderDetailPaymentInfo => '注文支払情報';

  @override
  String get hotelOrderDetailOrderTime => '注文日時';

  @override
  String get hotelOrderDetailOrderStatus => '注文状態';

  @override
  String get hotelOrderDetailCouponDiscount => '割引額';

  @override
  String get hotelOrderDetailCouponUnused => 'クーポン未使用';

  @override
  String hotelOrderDetailStayBenefitDiscount(Object amount, Object ticketNo) {
    return '宿泊特典・$amount（$ticketNo）';
  }

  @override
  String get hotelOrderDetailPaidAmount => '支払金額';

  @override
  String get hotelOrderDetailPaymentStatus => '支払状態';

  @override
  String get hotelOrderDetailReceiptTitle => '領収書';

  @override
  String get hotelOrderInvoiceReceiptTitleLabel => '領収書・宛名';

  @override
  String get hotelOrderInvoiceEmailLabel => 'メールアドレスを入力してください';

  @override
  String get hotelOrderInvoiceDownloadAction => 'ダウンロード';

  @override
  String get hotelOrderInvoiceValidationMessage => '領収書の宛名とメールアドレスを入力してください。';

  @override
  String get hotelOrderInvoiceRequested => '領収書の発行依頼を送信しました。';

  @override
  String get hotelOrderInvoiceFailed =>
      '領収書のダウンロードに失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get hotelOrderDetailBookingComment => '予約メッセージ';

  @override
  String get hotelOrderDetailRoomGuestCount => '部屋宿泊人数';

  @override
  String get hotelPaymentStatusNotPaid => '支払い待ち';

  @override
  String get hotelPaymentStatusInvalidPaid => '無効支払済み';

  @override
  String get hotelPaymentStatusPartialPay => '一部有料';

  @override
  String get hotelPaymentStatusPaid => '支払い完了';

  @override
  String get hotelPaymentStatusOverpaid => '過払い';

  @override
  String get hotelPaymentStatusNotRefunded => '返金されない';

  @override
  String get hotelPaymentStatusRefunding => '返金処理中';

  @override
  String get hotelPaymentStatusPartialRefunded => '一部返金中';

  @override
  String get hotelPaymentStatusRefunded => '返金完了';

  @override
  String get hotelDetailNoRooms => '予約可能な客室はありません';

  @override
  String get hotelDetailFacilities => '設備';

  @override
  String get hotelFeatureDetailsLink => '詳細';

  @override
  String get hotelDetailDescription => '宿泊施設の詳細';

  @override
  String get hotelDetailSurrounding => '周辺環境';

  @override
  String get hotelDetailTravel => 'アクセス';

  @override
  String get hotelDetailCheckInGuide => 'チェックイン案内';

  @override
  String get hotelDetailPolicy => 'ハウスルール';

  @override
  String get hotelDetailRefundPolicy => 'キャンセルポリシー';

  @override
  String get hotelDetailCheckInTime => 'チェックイン/アウト時間';

  @override
  String hotelDetailCheckInAfter(Object time) {
    return '$time以降チェックイン';
  }

  @override
  String hotelDetailCheckOutBefore(Object time) {
    return '$timeまでにチェックアウト';
  }

  @override
  String get hotelDetailContact => '電話番号';

  @override
  String get hotelDetailShowMoreAction => 'もっと見る';

  @override
  String get hotelDetailAddress => '所在地';

  @override
  String get hotelMapAppPickerTitle => '選択してください';

  @override
  String get hotelMapAppNotInstalled => 'このアプリはインストールされていません。';

  @override
  String hotelDetailPerStay(int nights) {
    return ' / $nights泊';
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
  String get hotelDiscountDetailTitle => '割引の詳細';

  @override
  String get hotelDiscountDetailOriginalPrice => '元の価格';

  @override
  String get hotelDiscountDetailDiscount => '割引';

  @override
  String get hotelDiscountDetailFinalPrice => '割引後の価格';

  @override
  String get hotelDiscountDetailBookAction => '予約する';

  @override
  String get hotelDiscountDetailLoadFailed => '割引詳細を読み込めませんでした。';

  @override
  String hotelResultsCount(int count) {
    return '$count件の宿泊施設';
  }

  @override
  String get hotelUnnamedProperty => 'ホテル';

  @override
  String get hotelUnavailable => '予約不可';

  @override
  String get hotelPriceAsk => '料金確認';

  @override
  String get hotelPricePerNight => ' 〜 / 泊';

  @override
  String hotelCardMeta(Object location, int count) {
    return '$location · 最大 $count 名';
  }

  @override
  String hotelRemainingRooms(int count) {
    return '残り $count 室';
  }

  @override
  String hotelRemainingRoomsFew(int count) {
    return '残りわずか：$count室';
  }

  @override
  String get hotelRemainingRoomsMany => '残り4部屋以上';

  @override
  String hotelRemainingBuildingsFew(int count) {
    return '残り$count棟';
  }

  @override
  String get hotelRemainingBuildingsMany => '残り4棟以上';

  @override
  String get hotelBuildingTypeApartment => 'アパートメント';

  @override
  String get hotelBuildingTypeMachiya => '町屋';

  @override
  String get hotelBuildingTypeTownhouse => 'タウンハウス';

  @override
  String get hotelNoRooms => '空室なし';

  @override
  String get hotelRefreshFailed => '更新できませんでした。前回の結果を表示しています。';

  @override
  String get hotelLoadFailed => 'ホテル情報を読み込めませんでした。';

  @override
  String get hotelEmptyResults => '条件に一致するホテルがありません。';

  @override
  String get discussionTabHeadline => '投資ディスカッション掲示板（枠組み）';

  @override
  String get discussionTabSubtitle => '返信・いいね・固定表示・審査に対応する掲示板型UIを今後実装します。';

  @override
  String get discussionTabReplyAction => '返信';

  @override
  String get kizunarkSubtitle => '投資家コミュニティ';

  @override
  String get kizunarkInvestorOnlyNotice => '投資家のみ投稿・コメントできます';

  @override
  String get kizunarkComposePlaceholder => '投資の話題を共有しよう...';

  @override
  String get kizunarkAssociateFundAction => '関連ファンド';

  @override
  String get kizunarkAssociateFundSheetTitle => '関連するファンドを選択';

  @override
  String get kizunarkAssociateFundEmpty => '関連できる運用中のファンドがありません。';

  @override
  String get kizunarkPostAction => '投稿';

  @override
  String get kizunarkReplyPlaceholder => 'コメントを入力...';

  @override
  String get kizunarkReplySendAction => '送信';

  @override
  String get kizunarkJustNow => 'たった今';

  @override
  String kizunarkTimeMinutesAgo(int count) {
    return '$count分前';
  }

  @override
  String kizunarkTimeHoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String get kizunarkFallbackDisplayName => '投資家**';

  @override
  String get kizunarkFallbackHandle => 'user***@';

  @override
  String get kizunarkInvestorBadge => '投資家';

  @override
  String get kizunarkPostSuccessNotice => '投稿しました！';

  @override
  String get kizunarkReplySuccessNotice => 'コメントを投稿しました！';

  @override
  String get kizunarkSendFailedDialogTitle => '送信に失敗しました';

  @override
  String get kizunarkSendFailedDraftSavedMessage => '送信に失敗しました。下書きに保存しました。';

  @override
  String get kizunarkSendFailedRetryAction => 'もう一度送信';

  @override
  String kizunarkSendingQueueTitle(int count) {
    return '$count件の投稿を送信中...';
  }

  @override
  String get kizunarkDeleteAction => '削除';

  @override
  String get kizunarkDeleteConfirmTitle => 'このコメントを削除しますか？';

  @override
  String get kizunarkDeleteConfirmBody => '削除したコメントは元に戻せません。';

  @override
  String get kizunarkDeleteCancelAction => 'キャンセル';

  @override
  String get kizunarkDeleteConfirmAction => '削除する';

  @override
  String get kizunarkDeleteSuccessNotice => 'コメントを削除しました。';

  @override
  String get kizunarkDeleteFailedNotice => 'コメントの削除に失敗しました。';

  @override
  String get kizunarkCopyAction => 'コピー';

  @override
  String get kizunarkCopySuccessNotice => 'メッセージをコピーしました。';

  @override
  String get kizunarkMenuCancelAction => 'キャンセル';

  @override
  String get kizunarkLoginRequiredToPost => '投稿・コメントにはログインが必要です';

  @override
  String get kizunarkGuestLoginPrompt => 'コメントするには、ログインまたは新規登録してください。';

  @override
  String get kizunarkEmptyState => 'まだ投稿がありません。最初の話題を投稿しましょう。';

  @override
  String get kizunarkEntryTitle => '投資の話題を共有しよう';

  @override
  String get kizunarkEntrySubtitle => '関連ファンドや画像も添付できます';

  @override
  String get kizunarkComposeSheetTitle => '投稿を作成';

  @override
  String get kizunarkComposeCloseAction => 'キャンセル';

  @override
  String get kizunarkComposeAuthorLabel => 'あなたの投資トピック';

  @override
  String get kizunarkComposeDraftAction => '下書き';

  @override
  String get kizunarkComposeDeleteDraftAction => '削除';

  @override
  String get kizunarkComposeSaveDraftAction => '下書きを保存';

  @override
  String get kizunarkDraftListTitle => '下書き';

  @override
  String get kizunarkDraftEmptyState => '下書きはありません。';

  @override
  String get kizunarkDraftLoadError => '下書きの読み込みに失敗しました。';

  @override
  String get kizunarkDraftDeleteAction => '削除';

  @override
  String get kizunarkDraftDeleteConfirmTitle => '下書きを削除しますか？';

  @override
  String get kizunarkDraftDeleteConfirmBody => '削除すると元に戻せません。';

  @override
  String get kizunarkDraftImageOnlyLabel => '画像の下書き';

  @override
  String get kizunarkDraftPostTypeLabel => '投稿';

  @override
  String get kizunarkDraftReplyTypeLabel => '返信';

  @override
  String get kizunarkDraftThreadUnavailableNotice =>
      '元のメッセージを現在開けません。更新してから再度お試しください。';

  @override
  String get kizunarkComposeAudienceEveryone => '全員';

  @override
  String get kizunarkComposeReplyPermissionEveryone => '全員が返信できます';

  @override
  String get kizunarkAddImageAction => '画像を追加';

  @override
  String kizunarkImageCounter(int count) {
    return '$count / 4';
  }

  @override
  String get kizunarkReplySheetTitle => '返信を作成';

  @override
  String kizunarkReplyAuthorLabel(String name) {
    return '$nameさまへ返信';
  }

  @override
  String get kizunarkReplyTargetLabel => '返信先';

  @override
  String kizunarkRepliesTitle(int count) {
    return '返信 $count件';
  }

  @override
  String get kizunarkRepliesSectionTitle => '返信';

  @override
  String get kizunarkWriteReplyAction => '返信を書く';

  @override
  String get investmentTabHeadline => '投資関連モジュール（枠組み）';

  @override
  String get investmentTabSubtitle => '商品一覧、保有、申込/解約、明細などを今後実装します。';

  @override
  String get investmentTabPortfolioLabel => '保有案件';

  @override
  String get investmentTabWatchlistLabel => 'ウォッチ';

  @override
  String get profileTabHeadline => '個人センター（枠組み）';

  @override
  String get profileTabSubtitle => 'アカウント情報、詳細情報入力、設定、会員状態を管理します。';

  @override
  String get settingsTabHeadline => '設定';

  @override
  String get settingsTabSubtitle => 'アカウント・セキュリティ・法定書面・各種設定をここに統合します。';

  @override
  String get homeMenuNews => 'NEWS / JOURNAL';

  @override
  String get homeMenuAbout => '私たちについて';

  @override
  String get homeMenuRegister => '宿主登録';

  @override
  String get homeMenuJapanese => 'JP';

  @override
  String get homeMenuEnglish => 'EN';

  @override
  String get menuTitle => 'メニュー';

  @override
  String get menuSectionAccount => 'アカウント';

  @override
  String get menuSectionSecurity => 'セキュリティ';

  @override
  String get menuSectionDocsTax => '書類・税務';

  @override
  String get menuSectionPreferences => '設定';

  @override
  String get menuSectionSupport => 'サポート';

  @override
  String get menuItemTheme => 'テーマ';

  @override
  String get menuItemEditProfile => '会員情報';

  @override
  String get memberProfileBankAccounts => '出金口座';

  @override
  String get memberProfileOverviewTitle => '会員基本情報';

  @override
  String get memberProfileOverviewStatusEmailUnbound => 'メール未連携';

  @override
  String get memberProfileOverviewStatusIncomplete => '未完了';

  @override
  String get memberProfileOverviewStatusUnverified => '未認証';

  @override
  String get memberProfileOverviewStatusPending => '審査中';

  @override
  String get memberProfileOverviewStatusFailed => '認証失敗';

  @override
  String get memberProfileOverviewStatusVerified => '認証済み';

  @override
  String get memberProfileOverviewUnverifiedTitle => '本人確認を今すぐ完了（約3分）';

  @override
  String get memberProfileOverviewUnverifiedMessage =>
      '本人確認が完了すると、3,000円分の投資金で投資を始められます。';

  @override
  String get memberProfileOverviewFailedTitle => '認証に失敗しました';

  @override
  String get memberProfileOverviewFailedMessage => '会員情報を再度入力して認証をやり直してください。';

  @override
  String get memberProfileOverviewStartIntakeAction => '資料入力へ';

  @override
  String get commonEditText => '編集';

  @override
  String get commonReplaceText => '変更';

  @override
  String get menuItemBankSettings => '出金口座管理';

  @override
  String get menuItemCreditCardSettings => 'クレジットカード管理';

  @override
  String get creditCardListTitle => 'クレジットカード管理';

  @override
  String get creditCardManagementSubtitle => '宿泊予約決済用クレジットカードの管理';

  @override
  String get creditCardSettingsTitle => 'クレジットカードを追加';

  @override
  String get creditCardAddAction => 'クレジットカードを追加';

  @override
  String get creditCardRegisteredSectionTitle => '登録済みカード';

  @override
  String get creditCardAddSectionTitle => 'カード情報';

  @override
  String get creditCardNoRegistered => '登録済みのクレジットカードはありません。';

  @override
  String get creditCardMaskedCardFallback => 'カード情報';

  @override
  String get creditCardDefaultChip => 'デフォルト';

  @override
  String get creditCardNumberLabel => 'カード番号';

  @override
  String get creditCardHolderLabel => 'カード保持者';

  @override
  String get creditCardExpiryLabel => '有効期限';

  @override
  String get creditCardMonthHint => 'Month';

  @override
  String get creditCardYearHint => 'Year';

  @override
  String get creditCardCvvLabel => 'CVV';

  @override
  String get creditCardBankContactHint => '銀行登録メールアドレスまたは電話番号を入力してください';

  @override
  String get creditCardBankEmailLabel => '銀行登録メールアドレス';

  @override
  String get creditCardIntlCodeLabel => '国際市外局番';

  @override
  String get creditCardMobileLabel => '銀行登録携帯電話';

  @override
  String get creditCardDefaultPaymentLabel => 'デフォルトの支払い、将来の注文支払いに使用されます。';

  @override
  String get creditCardBackAction => '戻る';

  @override
  String get creditCardSaveAction => 'カード情報の保存';

  @override
  String get creditCardSaved => 'カード情報を保存しました。';

  @override
  String get creditCardDeleteAction => '削除';

  @override
  String get creditCardDeleteConfirmTitle => 'クレジットカードを削除しますか？';

  @override
  String get creditCardDeleteConfirmBody => 'このカードを保存済みのお支払い方法から削除します。';

  @override
  String get creditCardDeleted => 'カード情報を削除しました。';

  @override
  String get creditCardDeleteFailed => 'カード情報の削除に失敗しました。';

  @override
  String get creditCardValidationRequired => 'カード情報と連絡先を入力してください。';

  @override
  String get creditCardTokenKeyMissing => 'カード認証キーが未設定です。';

  @override
  String get creditCardTokenFailed => 'カード情報を確認できませんでした。';

  @override
  String get creditCardPreviewCardHolder => 'Card Holder';

  @override
  String get creditCardPreviewFullName => 'FULL NAME';

  @override
  String get creditCardPreviewExpires => 'Expires';

  @override
  String get creditCardPreviewUnknown => 'Unknown';

  @override
  String get menuItemChangePassword => 'パスワード変更';

  @override
  String get menuItemTwoFactor => '二段階認証';

  @override
  String get settingsTwoFactorDescription => 'メールアドレスと電話番号の認証状況を確認・管理できます。';

  @override
  String get settingsEmailVerificationTitle => 'メール認証';

  @override
  String get settingsPhoneVerificationTitle => '電話番号認証';

  @override
  String get settingsFaceVerificationTitle => '本人確認';

  @override
  String get settingsVerificationStatusVerified => '認証済み';

  @override
  String get settingsVerificationStatusUnverified => '未認証';

  @override
  String get settingsVerificationEmailLabel => '認証済みメール';

  @override
  String get settingsVerificationPhoneLabel => '認証済み番号';

  @override
  String get settingsVerificationLastUpdatedLabel => '最終認証';

  @override
  String get settingsEmailVerificationDescription =>
      '現在のメールアドレスに認証コードを送信して、メール認証状態を更新します。';

  @override
  String get settingsCurrentEmailLabel => '現在のメールアドレス';

  @override
  String get settingsEmailUnavailable => 'メールアドレスが未登録です。';

  @override
  String get settingsEmailVerificationInputDescription =>
      '認証に使用するメールアドレスを入力して、認証コードを送信してください。';

  @override
  String get settingsEmailAutoFillHint => 'メールに届いた認証コードを入力して認証を完了してください。';

  @override
  String get settingsEmailVerifyAction => 'メールアドレスを認証';

  @override
  String get settingsEmailCodeRequired => '認証コードを入力してください。';

  @override
  String get settingsEmailCodeSent => '認証コードを送信しました。';

  @override
  String get settingsEmailVerificationSuccess => 'メール認証が完了しました。';

  @override
  String get settingsEmailVerifiedReadonlyDescription =>
      '認証済みのメールアドレスは、この画面から変更できません。';

  @override
  String get settingsPhoneVerificationDescription =>
      '登録済みの電話番号にワンタイムコードを送信して、この端末での認証状態を更新します。';

  @override
  String get settingsCurrentPhoneLabel => '現在の電話番号';

  @override
  String get settingsPhoneUnavailable => '電話番号が未登録です。';

  @override
  String get settingsPhoneVerificationPhoneMissing => '先に会員情報から電話番号を登録してください。';

  @override
  String get settingsPhoneVerificationInputDescription =>
      '認証に使用する電話番号を入力して、ワンタイムコードを送信してください。';

  @override
  String get settingsPhoneAutoFillHint =>
      'SMSに含まれる認証コードは、対応端末では自動入力候補として表示されます。';

  @override
  String get settingsPhoneVerifyAction => '電話番号を認証';

  @override
  String get settingsPhoneCodeRequired => '認証コードを入力してください。';

  @override
  String get settingsPhoneCodeSent => '認証コードを送信しました。';

  @override
  String get settingsPhoneVerificationSuccess => '電話番号認証が完了しました。';

  @override
  String get settingsFaceVerificationDescription =>
      'セキュリティ設定として、この端末で顔認証を有効にします。登録後は重要操作時の本人確認に利用されます。';

  @override
  String get settingsFaceVerificationUploadTitle => '自撮り写真のアップロード';

  @override
  String get settingsFaceVerificationUploadDescription =>
      '本人確認用の自撮り写真をアップロードすると、自動で顔認証を開始します。必要に応じて再実行もできます。';

  @override
  String get settingsFaceVerificationSelfieTitle => '本人確認用の自撮り写真';

  @override
  String get settingsFaceVerificationSelfieDescription =>
      '正面を向いて、顔全体がはっきり写るように撮影してください。';

  @override
  String get settingsFaceVerificationReverifyAction => '再認証';

  @override
  String get menuItemAnnualReport => '年間取引報告書';

  @override
  String get menuItemContractList => '契約書面一覧';

  @override
  String get menuItemMyNumber => 'マイナンバー管理';

  @override
  String get menuItemLanguage => '言語';

  @override
  String get settingsFontSizeTitle => '文字サイズ';

  @override
  String get settingsFontSizeNormal => '標準';

  @override
  String get settingsFontSizeLarge => '大';

  @override
  String get menuThemeSystem => 'システム設定に従う';

  @override
  String get menuThemeLight => 'ライト';

  @override
  String get menuThemeDark => 'ダーク';

  @override
  String get menuItemFaqHelp => 'FAQ・ヘルプ';

  @override
  String get menuItemChatSupport => 'チャットサポート';

  @override
  String get menuItemContactUs => 'お問い合わせ';

  @override
  String get menuItemOperatingCompany => '運営会社について';

  @override
  String get settingsContactTitle => 'お問い合わせ';

  @override
  String get settingsContactDescription =>
      'ご質問・ご意見がございましたら、以下のフォームよりお気軽にお問い合わせください。';

  @override
  String get settingsContactNameLabel => '氏名（姓名）';

  @override
  String get settingsContactKanaLabel => 'フリガナ';

  @override
  String get settingsContactKanaFamilySegment => 'セイ';

  @override
  String get settingsContactKanaGivenSegment => 'メイ';

  @override
  String get settingsContactEmailLabel => 'メールアドレス';

  @override
  String get settingsContactEmailHint => 'example@mail.com';

  @override
  String get settingsContactCategoryLabel => 'お問い合わせカテゴリ';

  @override
  String get settingsContactCategoryPlaceholder => '選択してください';

  @override
  String get settingsContactCategoryInvestment => '出資・投資について';

  @override
  String get settingsContactCategoryAccount => 'アカウント・ログインについて';

  @override
  String get settingsContactCategoryWallet => '分配金・入出金について';

  @override
  String get settingsContactCategoryEkyc => '本人確認（eKYC）について';

  @override
  String get settingsContactCategoryOther => 'その他';

  @override
  String get settingsContactMessageLabel => 'お問い合わせ内容';

  @override
  String get settingsContactMessageHint => 'お問い合わせ内容をご記入ください';

  @override
  String get settingsContactConfirmAction => '確認';

  @override
  String get settingsContactConfirmTitle => '送信内容の確認';

  @override
  String get settingsContactSubmitAction => '送信';

  @override
  String get settingsContactSubmitSuccess => 'お問い合わせを受け付けました。';

  @override
  String get settingsContactSuccessTitle => 'お問い合わせを受け付け\nました';

  @override
  String get settingsContactSuccessBody =>
      'ご連絡いただきありがとうございます。\n確認メールをお送りしましたので、ご確認ください。\n内容を確認のうえ、原則3営業日以内にご返信いたします。';

  @override
  String get settingsContactSuccessBackAction => 'トップページへ戻る';

  @override
  String get settingsContactPhoneSectionTitle => 'お電話でのお問い合わせ';

  @override
  String get settingsContactPhoneHours => '受付時間：平日 10:00〜18:00（土日祝除く）';

  @override
  String get settingsContactCallFailed => '電話アプリを起動できませんでした。';

  @override
  String get settingsCompanyMailFailed => 'メールアプリを起動できませんでした。';

  @override
  String get settingsContactValidationName => '姓と名を入力してください。';

  @override
  String get settingsContactValidationKana => 'フリガナを入力してください。';

  @override
  String get settingsContactValidationEmail => '有効なメールアドレスを入力してください。';

  @override
  String get settingsContactValidationCategory => 'お問い合わせカテゴリを選択してください。';

  @override
  String get settingsContactValidationMessage => 'お問い合わせ内容を入力してください。';

  @override
  String get settingsOperatingCompanyTitle => '運営会社';

  @override
  String get settingsContractListDescription => '出資済みプロジェクトごとの契約書面と報告書を確認できます。';

  @override
  String get settingsContractListEmptyState => '表示できる契約書面はありません。';

  @override
  String settingsContractListPdfCount(Object count) {
    return 'PDF $count件';
  }

  @override
  String settingsContractListDocumentTypeCount(Object count) {
    return '書面 $count種';
  }

  @override
  String get settingsContractListLatestUpdatedLabel => '最終更新';

  @override
  String get settingsContractListPendingLabel => 'PDF準備中';

  @override
  String get settingsContractDetailTitle => '契約書面';

  @override
  String get settingsContractDetailRelatedFilesTitle => '関連PDF';

  @override
  String get settingsContractDetailMissingProject => '契約書面情報が見つかりません。';

  @override
  String get settingsContractProjectFilesTitle => 'プロジェクト共通書面';

  @override
  String get settingsContractApplicationFilesTitle => '申込ごとの書面';

  @override
  String settingsContractApplicationStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      's0': '申込済み',
      's1': '購入不可',
      's2': '承認済み・入金確認待ち',
      's3': '入金確認済み',
      's4': '失効',
      's5': '申込者による取消',
      'other': '状態不明',
    });
    return '$_temp0';
  }

  @override
  String get settingsContractDetailNoPdfAvailable => '閲覧できるPDFはまだありません。';

  @override
  String get settingsCompanyTradeNameLabel => '商号';

  @override
  String get settingsCompanyLicenseNumberLabel => '許可番号';

  @override
  String get settingsCompanyLicenseTypeLabel => '許可種別';

  @override
  String get settingsCompanyRepresentativeLabel => '代表者';

  @override
  String get settingsCompanyHeadOfficeLabel => '本社';

  @override
  String get settingsCompanyTelLabel => 'TEL';

  @override
  String get settingsCompanyEmailLabel => 'メール';

  @override
  String get settingsCompanyEstablishedLabel => '設立';

  @override
  String get settingsCompanyBusinessLabel => '主な事業';

  @override
  String get settingsCompanyManagerLabel => '業務管理者';

  @override
  String get settingsCompanyRelatedLinksTitle => '関連リンク';

  @override
  String get settingsCompanyLinkMileageTerms => '宿主優待・宿主マイルサービス利用規約';

  @override
  String get settingsCompanyLinkTerms => '利用規約';

  @override
  String get settingsCompanyLinkPrivacy => 'プライバシーポリシー';

  @override
  String get settingsCompanyLinkSolicitation => '勧誘方針';

  @override
  String get settingsCompanyLinkAntiSocial => '反社会勢力への対応';

  @override
  String get menuVersionFootnote => 'StellaVia v1.0.0 ・ 不動産特定共同事業 第XXX号';

  @override
  String get menuDeleteAccountAction => 'アカウントを削除（退会）';

  @override
  String get settingsDeleteAccountSupportTitle => '退会をご希望の場合';

  @override
  String get settingsDeleteAccountSupportMessage =>
      '退会をご希望の方は、お問い合わせフォームから退会希望の旨をお送りください。';

  @override
  String get menuDeleteAccountConfirmTitle => '退会しますか？';

  @override
  String get menuDeleteAccountConfirmBody => 'この操作は取り消せません。退会申請機能は後続で接続します。';

  @override
  String get menuDeleteAccountComingSoon => '退会申請機能は次の実装で接続します。';

  @override
  String menuFeatureComingSoon(Object feature) {
    return '$feature は次の実装で接続します。';
  }

  @override
  String get settingsLogoutConfirmTitle => 'ログアウトしますか？';

  @override
  String get settingsLogoutConfirmBody => 'ログアウトすると、このアカウントを利用するには再度ログインが必要です。';

  @override
  String get notificationsTitle => 'お知らせ';

  @override
  String get notificationsLotteryTitle => '抽選結果';

  @override
  String get notificationsLotterySubtitle => 'API連携後、抽選結果と入金案内の通知をここに表示します。';

  @override
  String get notificationsSystemTitle => 'システム通知';

  @override
  String get notificationsSystemSubtitle => 'メンテナンス、報告書、法令関連のお知らせ。';

  @override
  String get notificationsTabImportant => '重要';

  @override
  String get notificationsTabGeneral => 'お知らせ';

  @override
  String get notificationsMarkAllRead => '全て既読';

  @override
  String get notificationsNewsPushLabel => 'ニュースを通知で受け取る';

  @override
  String notificationsMarkAllReadDone(int count) {
    return '$count件を既読にしました。';
  }

  @override
  String get notificationsAllReadAlreadyDone => '未読のお知らせはありません。';

  @override
  String get notificationsEmptyImportant => '重要なお知らせはありません。';

  @override
  String get notificationsEmptyGeneral => 'お知らせはありません。';

  @override
  String get notificationsEmptyGuest => 'ログインするとお知らせを確認できます。';

  @override
  String get notificationsLoginRequired => 'ログインが必要です。';

  @override
  String get notificationsDetailNoContent => '詳細はありません。';

  @override
  String get notificationsDetailClose => '閉じる';

  @override
  String get homeLogout => 'ログアウト';

  @override
  String get uiErrorRequestFailed => 'リクエストに失敗しました。後でもう一度お試しください。';

  @override
  String get uiErrorNetworkUnavailable => 'ネットワーク接続に問題があります。後でもう一度お試しください。';

  @override
  String get uiErrorNetworkAccessDenied =>
      'ネットワークにアクセスできません。接続状況またはシステム設定をご確認ください。';

  @override
  String get uiErrorAuthExpired => 'セッションの有効期限が切れました。再度ログインしてください。';

  @override
  String get uiErrorForbidden => 'このリソースにアクセスする権限がありません。';

  @override
  String get uiErrorServerUnavailable => 'サービスは一時的に利用できません。後でもう一度お試しください。';

  @override
  String get languageFollowSystem => 'システムに従う';

  @override
  String get languageChinese => '簡体中文';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get languageEnglish => '英語';

  @override
  String get languageJapanese => '日本語';

  @override
  String get fundDetailEstimatedYieldAnnualLabel => '想定利回り（年率）';

  @override
  String get fundDetailYieldDisclaimer => '※ 想定であり、保証するものではありません';

  @override
  String get fundDetailKeyFactsTitle => '基本情報';

  @override
  String get fundDetailScheduleTitle => '募集・運用スケジュール';

  @override
  String get fundDetailTargetAmountLabel => '目標金額';

  @override
  String get fundDetailInvestmentUnitLabel => '投資単位';

  @override
  String get fundDetailMaximumInvestmentPerPersonLabel => '一人当たり\n投資可能上限金額';

  @override
  String get fundDetailFundTotalLabel => '募集金額';

  @override
  String get fundDetailOfferCategoryLabel => '募集種別';

  @override
  String get fundDetailRemainingDaysLabel => '残り日数';

  @override
  String get fundDetailMinimumInvestmentLabel => '最低投資額';

  @override
  String get fundDetailDividendLabel => '配当';

  @override
  String get fundDetailDistributionDateLabel => '配当日';

  @override
  String get fundDetailLotteryDateLabel => '抽選日';

  @override
  String get fundDetailOfferingTargetsLabel => '募集対象';

  @override
  String get fundDetailPreferredStructureTitle => '優先劣後構造';

  @override
  String get fundDetailSeniorInvestmentLabel => '優先出資';

  @override
  String get fundDetailJuniorInvestmentLabel => '劣後出資';

  @override
  String get fundDetailPropertyInfoTitle => '物件情報';

  @override
  String get fundDetailLocationLabel => '所在地';

  @override
  String get fundDetailPropertyTypeLabel => '種別';

  @override
  String get fundDetailStructureLabel => '構造';

  @override
  String get fundDetailBuiltYearLabel => '竣工';

  @override
  String get fundDetailCoolingOffLabel => 'クーリングオフ';

  @override
  String get fundDetailCoolingOffDefault => '書面交付日翌日から8日間';

  @override
  String get fundDetailMapClose => '閉じる';

  @override
  String get fundDetailMapDestination => '目的地';

  @override
  String get fundDetailMapCurrentLocation => '現在地';

  @override
  String get fundDetailMapDirections => '行き方';

  @override
  String get fundDetailMapOpenMapApp => 'マップアプリを開く';

  @override
  String get fundDetailMapCancel => 'キャンセル';

  @override
  String get fundDetailMapPermissionDenied => '位置情報の利用が許可されていません。';

  @override
  String get fundDetailMapUnavailable => '地図情報を取得できませんでした。';

  @override
  String get fundDetailContractOverviewTitle => '契約概要（法定記載事項）';

  @override
  String get fundDetailContractTypeLabel => '契約形態';

  @override
  String get fundDetailContractTypeValue => '匿名組合型';

  @override
  String get fundDetailTargetPropertyTypeLabel => '対象不動産の種類';

  @override
  String get fundDetailAppraisalValueLabel => '不動産鑑定評価額';

  @override
  String get fundDetailAcquisitionPriceLabel => '取得予定価格';

  @override
  String get fundDetailOfferPeriodLabel => '募集期間';

  @override
  String get fundDetailOperationStartLabel => '運用開始予定日';

  @override
  String get fundDetailOperationEndLabel => '運用終了予定日';

  @override
  String get fundDetailOperatorInfoTitle => '事業者情報';

  @override
  String get fundDetailOperatorCompanyLabel => '運営会社';

  @override
  String get fundDetailPermitNumberLabel => '許可番号';

  @override
  String get fundDetailRepresentativeLabel => '代表者';

  @override
  String get fundDetailCompanyAddressLabel => '所在地';

  @override
  String get fundDetailOperatorCapitalLabel => '資本金';

  @override
  String get fundDetailOperatorEstablishedLabel => '設立';

  @override
  String get fundDetailOperatorBusinessStartLabel => '事業開始届出';

  @override
  String get fundDetailDocumentsTitle => '関連書面';

  @override
  String get fundDetailDocumentReady => 'タップして確認';

  @override
  String fundDetailDocumentMultipleReady(int count) {
    return '$count件のPDF';
  }

  @override
  String get fundDetailDocumentSelectTitle => '書面を選択';

  @override
  String fundDetailDocumentPickerItem(int index) {
    return '書面 $index';
  }

  @override
  String get fundDetailDocumentUnavailable => '書面URL未設定';

  @override
  String get fundDetailPropertyPreviewBadge => '物件プレビュー';

  @override
  String get fundDetailCommentsTitle => '投資家の声（KIZUNARK）';

  @override
  String get fundDetailCommentsPlaceholder => 'コメント機能は今回未実装です。UIのみ後続で接続します。';

  @override
  String get fundDetailCommentsPreviewAvatar => '佐';

  @override
  String get fundDetailCommentsPreviewUser => '佐藤**';

  @override
  String get fundDetailCommentsPreviewTime => '2時間前';

  @override
  String get fundDetailCommentsPreviewBody =>
      '白馬PJの案件、リゾート需要が堅調ですね。予定分配率1.5%～14.6%のレンジは幅があるが、売却益次第で大きいリターン。';

  @override
  String get fundDetailCommentsPreviewReplyCount => '3';

  @override
  String get fundDetailCommentsMoreAction => 'KIZUNARKでもっと見る';

  @override
  String get fundDetailFinancialStatusAction => '事業者の財務状況を確認する →';

  @override
  String get fundDetailFinancialStatusToast => '財務状況ページは次の実装で接続します。';

  @override
  String get fundDetailInvestAction => '投資する';

  @override
  String get fundDetailDemoAction => 'デモ投資';

  @override
  String get fundDetailWaitNotice => '募集開始までお待ちください。';

  @override
  String fundDetailWaitUntil(String start) {
    return '募集開始までお待ちください。\n募集開始日時：$start';
  }

  @override
  String get fundDetailUnavailableAction => '現在申込できません';

  @override
  String get fundDetailApplyComingSoonToast => '申込フローは次の実装で接続します。';

  @override
  String get fundApplyPreviewHint => 'プレビュー用のサンプルです。実際の投資申込は送信されません。';

  @override
  String get fundApplyTitle => '投資申込';

  @override
  String get fundApplyDocs => '書面確認';

  @override
  String get fundApplyUnits => '口数';

  @override
  String get fundApplyReview => '確認';

  @override
  String get fundApplyDone => '完了';

  @override
  String get fundApplyReadTitle => '書面をご確認ください';

  @override
  String get fundApplyReadBody => 'お申込みの前に、以下の書面を必ずお読みください。すべて確認すると同意できます。';

  @override
  String get fundApplyRead => '確認済み';

  @override
  String get fundApplyUnread => '未確認';

  @override
  String get fundApplyReviewed => '内容を確認しました';

  @override
  String get fundApplyRisk => '主なリスク';

  @override
  String get fundApplyRiskBody =>
      '元本割れが生じるおそれがあります。不動産市況などの要因で損益が変動します。途中売却は買い手が見つかった場合のみ可能です。';

  @override
  String get fundApplyRiskConsent => '上記のリスクを理解し、同意します';

  @override
  String get fundApplyAgree => '上記書面の内容を理解し、同意します';

  @override
  String get fundApplyToUnits => '次へ（口数の入力）';

  @override
  String get fundApplyToReview => '申込内容の確認へ';

  @override
  String fundApplyEstimate(String period) {
    return '$period運用した場合の目安';
  }

  @override
  String get fundApplyEstimateNote =>
      '※ 概算です。将来の運用成果を保証するものではなく、元本割れが生じるおそれがあります。宿主マイルは換金できず、1マイル＝1円ではありません。';

  @override
  String get fundApplyReviewTitle => '申込内容の確認';

  @override
  String get fundApplyAmount => '申込金額';

  @override
  String get fundApplyFirstCome => '先着順';

  @override
  String get fundApplyDue => '当選通知後、所定の期日まで';

  @override
  String get fundApplyFirstDue => 'ご案内の期日まで';

  @override
  String get fundApplyNote => '※ 結果はメールとアプリの通知でお知らせします。元本割れが生じるおそれがあります。';

  @override
  String get fundApplySubmit => 'この内容で申し込む';

  @override
  String get fundApplySuccess => '応募が完了しました';

  @override
  String get fundApplySuccessBody =>
      'ご登録のメールをご確認ください。当選後、振込先口座情報をご確認のうえ、ご入金ください。';

  @override
  String get fundApplyFirstSuccess => 'ご登録のメールと宿主ファンド管理で、入金方法と期日をご確認ください。';

  @override
  String get fundApplyReward => '運用開始後、運用残高に応じて宿主マイルが毎月貯まります';

  @override
  String get fundApplyManage => '宿主ファンド管理へ';

  @override
  String get fundApplyDocsTag => 'DOCUMENTS';

  @override
  String get fundApplyReviewTag => 'INVEST';

  @override
  String get lotteryApplyFlowTitle => '抽選申込';

  @override
  String get lotteryApplyStep1Title => '① 申込口数を入力';

  @override
  String get lotteryApplyStep1BalanceLabel => '待機資金残高';

  @override
  String get lotteryApplyStep1DepositAction => '入金する';

  @override
  String get lotteryApplyStep1AmountLabel => '申込口数（1口 = 10万円）';

  @override
  String lotteryApplyStep1AmountLabelWithRules(
    Object unitAmount,
    Object maxAmount,
  ) {
    return '申込口数（1口 = $unitAmount / 上限 $maxAmount）';
  }

  @override
  String get lotteryApplyStep1UnitPriceLabel => '1口あたり';

  @override
  String get lotteryApplyStep1UnitCountLabel => '申込口数';

  @override
  String get lotteryApplyStep1UnitSuffix => '口';

  @override
  String get lotteryApplyStep1TotalAmountLabel => '申込総額';

  @override
  String lotteryApplyStep1MaximumUnitsNotice(Object maxUnits) {
    return '最大 $maxUnits口まで申込できます。';
  }

  @override
  String lotteryApplyStep1MinimumUnitsNotice(Object minUnits) {
    return '最小申込口数は $minUnits口です。';
  }

  @override
  String get lotteryApplyStep1BalanceWarningTitle => '待機資金が不足しています';

  @override
  String get lotteryApplyStep1BalanceWarningBody =>
      '申込金額に対して残高が不足しています。先にご入金のうえ、お申込みください。';

  @override
  String get lotteryApplyStep1BalanceWarningAction => '入金ページへ';

  @override
  String get lotteryApplyStep1MaximumWarningTitle => '上限を超えています';

  @override
  String get lotteryApplyStep1MaximumWarningBody =>
      '申込金額が1人あたりの上限を超えています。口数を減らして再入力してください。';

  @override
  String get lotteryApplyStep1EstimatedDistributionLabel => '想定分配金（税引前）';

  @override
  String get lotteryApplyStep1EstimatedDistributionSuffix => '/年';

  @override
  String get lotteryApplyStep1NextAction => '次へ：書面確認';

  @override
  String get lotteryApplyStep2Title => '② 契約書面の確認';

  @override
  String get lotteryApplyStep2Description =>
      '投資判断に必要な書面です。すべてご確認のうえ、チェックしてください。';

  @override
  String get lotteryApplyStep2OpenDocumentFirstNotice => '先に書面を開いてご確認ください。';

  @override
  String get lotteryApplyDocumentPreContractTitle => '契約締結前交付書面';

  @override
  String get lotteryApplyDocumentPreContractSubtitle =>
      'PDF 12ページ ｜ 重要事項・リスク説明を含む';

  @override
  String get lotteryApplyDocumentAgreementTitle => '匿名組合契約約款';

  @override
  String get lotteryApplyDocumentAgreementSubtitle => 'PDF 8ページ ｜ 契約条件・分配方法の詳細';

  @override
  String get lotteryApplyStep2InfoBody =>
      '書面の電子交付に関する同意は、会員登録時に取得済みです。設定画面からいつでも撤回・変更できます。';

  @override
  String get lotteryApplyStep2NextAction => 'すべて確認してから次へ';

  @override
  String get lotteryApplyStep3Title => '③ 申込内容の確認';

  @override
  String get lotteryApplyFundNameLabel => 'ファンド名';

  @override
  String get lotteryApplyInvestmentAmountLabel => '出資金額';

  @override
  String get lotteryApplyAnnualYieldPrefix => '年率';

  @override
  String get lotteryApplyNoticeTitle => 'ご注意';

  @override
  String get lotteryApplyNoticeBody =>
      '本投資は元本保証ではありません。抽選に当選した場合、指定期限内にご入金が必要です。';

  @override
  String get lotteryApplyAgreementLabel => '上記内容を確認し、抽選申込に同意します';

  @override
  String get lotteryApplySubmitAction => '抽選に申し込む';

  @override
  String get lotteryApplySubmitFailedFallback =>
      '抽選申込に失敗しました。しばらくしてから再度お試しください。';

  @override
  String get lotteryApplyStep4Headline => '抽選申込が完了しました！';

  @override
  String lotteryApplyStep4Body(Object projectName) {
    return '「$projectName」の抽選に申し込みました。結果はアプリの通知でお知らせいたします。';
  }

  @override
  String get lotteryApplyResultAnnouncementDateLabel => '抽選結果発表日';

  @override
  String get lotteryApplyApplicationNumberLabel => '申込番号';

  @override
  String get lotteryApplyStep4HintBody =>
      '当選した場合、8日以内にご入金ください（クーリングオフ期間を含みます）。落選の場合はお手続き不要です。※ 募集人数未達の場合も先着順に審査し、抽選を実施します。';

  @override
  String get lotteryApplyBackHomeAction => 'ホームに戻る';

  @override
  String get lotteryApplyDemoCheckResultAction => '抽選結果を確認する →';

  @override
  String get lotteryApplyStep5Headline => '当選のお知らせ';

  @override
  String lotteryApplyStep5Body(Object projectName) {
    return '「$projectName」の抽選に当選しました。下記の指定口座へお振込みください。';
  }

  @override
  String get lotteryApplyDeadlineLabel => '入金期限（クーリングオフ8日間含む）';

  @override
  String get lotteryApplyCoolingOffTitle => 'クーリングオフについて';

  @override
  String get lotteryApplyCoolingOffBody =>
      '契約書面交付日の翌日から8日間は無条件解除が可能です。入金後もクーリングオフ期間中は解約可能です。';

  @override
  String get lotteryApplyDepositAmountLabel => '入金金額';

  @override
  String get lotteryApplyBankNameLabel => '振込先';

  @override
  String get lotteryApplyBankBranchLabel => '支店';

  @override
  String get lotteryApplyBankAccountLabel => '口座番号';

  @override
  String get lotteryApplyBankHolderLabel => '名義';

  @override
  String get lotteryApplyMockBankName => 'GMOあおぞらネット銀行';

  @override
  String get lotteryApplyMockBankBranch => '法人第一支店（101）';

  @override
  String get lotteryApplyMockBankAccount => '普通 1234567';

  @override
  String get lotteryApplyMockBankHolder => 'ファンデックス（カ';

  @override
  String get lotteryApplyReportDepositAction => '入金完了を報告';

  @override
  String get lotteryApplyReportDepositSuccess => '入金完了報告を送信しました。';

  @override
  String get lotteryApplyReportDepositFailure =>
      '入金完了報告の送信に失敗しました。しばらくしてから再度お試しください。';

  @override
  String get lotteryApplyStandbyBalanceLabel => '待機資金残高';

  @override
  String get lotteryApplyStandbyPurchaseAction => '待機資金で購入';

  @override
  String get lotteryApplyStandbyPurchaseConfirmTitle => '待機資金で購入しますか？';

  @override
  String lotteryApplyStandbyPurchaseConfirmBody(
    Object projectName,
    Object amount,
  ) {
    return 'プロジェクト：$projectName\n取引金額：$amount';
  }

  @override
  String get lotteryApplyStandbyPurchaseConfirmAction => '購入する';

  @override
  String get lotteryApplyStandbyPurchaseMissingProcess =>
      '購入情報を確認できません。画面を更新してから再度お試しください。';

  @override
  String get lotteryApplyStandbyShortageLabel => '不足額';

  @override
  String get lotteryApplyStandbyPurchaseSuccess => '待機資金で購入しました。';

  @override
  String get lotteryApplyStandbyPurchaseFailure => '待機資金での購入に失敗しました。';

  @override
  String get lotteryApplyDepositReportConfirmedTitle => '入金完了の通知を確認いたしました。';

  @override
  String get lotteryApplyDepositReportConfirmedBody =>
      'ご対応いただき、誠にありがとうございます。\n内容を確認のうえ、速やかに処理を進めさせていただきます。';

  @override
  String get lotteryApplyDepositReportBackAction => '戻る';

  @override
  String get lotteryApplyLaterDepositAction => 'あとで入金する';

  @override
  String get lotteryApplyCopyAction => 'コピー';

  @override
  String get lotteryApplyCopyAccountInfoAction => '口座情報をコピー';

  @override
  String get lotteryApplyCopyDoneToast => 'コピーしました';

  @override
  String get walletDepositTransferNameCopyAction => '振込名義 コピー';

  @override
  String get lotteryApplyStep6Headline => '出資手続きが完了しました';

  @override
  String get lotteryApplyStep6Body => '入金を確認しました。\n分配スケジュールは通知でお知らせします。';

  @override
  String get lotteryApplyReceiptLabel => '受付商品：';

  @override
  String get corporateInvestmentVerificationRequired =>
      '法人のお客様は法人認証が完了すると、ファンドの申込み・購入ができます。会員情報で申請状況をご確認ください。';

  @override
  String get fundApplySoldOut => '現在、本ファンドの申込枠は満了しております。';

  @override
  String get fundApplyVerificationRequiredTitle => '未認証';

  @override
  String get fundApplyVerificationRequiredMessage =>
      'ファンド申込は認証済み会員のみご利用いただけます。先に認証を完了してください。';

  @override
  String get fundDetailUnknownValue => '--';

  @override
  String get fundDetailProductSummaryTitle => '商品概要';

  @override
  String get fundDetailFeaturesTitle => '特徴';

  @override
  String get fundDetailReferenceVideoTitle => '参考動画';

  @override
  String get fundDetailReferenceVideoLoadError => '動画を読み込めませんでした。';

  @override
  String get fundDetailReferenceVideoOpenInBrowser => 'ブラウザで再生';

  @override
  String get fundDetailReferenceVideoExternalHint => '外部ページで動画を開きます。';

  @override
  String get fundDetailReferenceVideoOpenFailed => '動画ページを開けませんでした。';

  @override
  String get fundDetailReferenceVideoPlayAction => '再生';

  @override
  String fundDetailInvestmentUnitValue(Object amount) {
    return '$amount円／1口';
  }

  @override
  String fundDetailMaximumInvestmentPerPersonValue(
    Object amount,
    Object units,
  ) {
    return '$amount円／$units口';
  }

  @override
  String get fundDetailOneUnitSuffix => '（1口）';

  @override
  String get fundDetailMonthlyDistribution => '毎月';

  @override
  String get fundDetailQuarterlyDistribution => '四半期毎';

  @override
  String get fundDetailSemiAnnualDistribution => '半年毎';

  @override
  String get fundDetailAnnualDistribution => '年1回';

  @override
  String get fundDetailPlannedDistributionRateLabel => '想定利回り（税引前）';

  @override
  String get fundDetailAchievementRateLabel => '募集達成率';

  @override
  String get fundDetailGainTypeTitle => '収益の種類';

  @override
  String get fundDetailSubordinatedRatioLabel => '劣後出資比率';

  @override
  String get fundDetailDistributionInfoTitle => '分配関連';

  @override
  String get fundDetailDistributionCalculationPeriodLabel => '分配計算期間';

  @override
  String get fundDetailDistributionCalculationPeriodMonth =>
      '毎月計算します。毎月とは、毎月1日から月末日までの期間を指します。';

  @override
  String get fundDetailDistributionCalculationPeriodSeason =>
      '自然四半期ごとに計算するものとし、自然四半期とは、毎年１月１日から３月３１日まで、４月１日から６月３０日まで、７月１日から９月３０日まで、１０月１日から１２月３１日までの各期間をいう。';

  @override
  String get fundDetailDistributionCalculationPeriodYear =>
      '自然年ごとに計算するものとし、自然年とは、毎年１月１日から１２月３１日までの期間をいう。';

  @override
  String get fundDetailDistributionScheduleLabel => '分配予定';

  @override
  String get fundDetailDistributionScheduleDefault => '各計算期間の2ヶ月後、応当月の最終営業日まで';

  @override
  String get fundDetailGainTypeDescriptionTitle => '収益の種類の説明';

  @override
  String get fundDetailGainTypeIncomeGainTitle => '1. インカムゲイン（Income Gain）';

  @override
  String get fundDetailGainTypeIncomeGainBody =>
      '意味：保有資産から得られる定期的な収入\n\n特徴：毎月や四半期ごとに安定して入るお金\n\n例：不動産の賃料収入、民泊・ホテル運営收益';

  @override
  String get fundDetailGainTypeCapitalGainTitle => '2. キャピタルゲイン（Capital Gain）';

  @override
  String get fundDetailGainTypeCapitalGainBody =>
      '意味：資産価格の値上がりによる売却益\n\n特徴：資産を売ったときに得られる一時的な利益\n\n例：不動産の売却益';

  @override
  String get fundDetailGainTypeMixedTitle => '3. 混合型（インカム＋キャピタル）';

  @override
  String get fundDetailGainTypeMixedBody =>
      '意味：インカムゲインとキャピタルゲインの両方を狙う運用\n\n特徴：配当・利息などの安定収入と値上がり益の両方を期待できる\n\n例：賃料収入＋物件売却益';

  @override
  String get fundDetailTabPropertyOverview => '物件概要';

  @override
  String get fundDetailTabIncomeScheme => '想定収支スキーム';

  @override
  String fundDetailPropertyCountHint(int count) {
    return '本ファンドは$count棟の物件で構成されています。';
  }

  @override
  String fundDetailPropertyItemPrefix(int index) {
    return '物件$index';
  }

  @override
  String get fundDetailPropertyNameLabel => '物件名称';

  @override
  String get fundDetailTransportationLabel => '交通';

  @override
  String get fundDetailLandSectionTitle => '土地';

  @override
  String get fundDetailLandCategoryLabel => '地目';

  @override
  String get fundDetailAreaLabel => '面積';

  @override
  String get fundDetailRightsLabel => '権利';

  @override
  String get fundDetailBuildingSectionTitle => '建物';

  @override
  String get fundDetailFloorAreaLabel => '床面積';

  @override
  String get fundDetailBuiltYearMonthLabel => '築年月';

  @override
  String get fundDetailRegulationSectionTitle => '法令';

  @override
  String get fundDetailLandUseZoneLabel => '用途地域';

  @override
  String get fundDetailBuildingCoverageRatioLabel => '建ぺい率';

  @override
  String get fundDetailFloorAreaRatioLabel => '容積率';

  @override
  String get fundDetailOperationContractSectionTitle => '運営委託契約の概要';

  @override
  String get fundDetailOperationTypeLabel => '運営種類';

  @override
  String get fundDetailLandlordLabel => '貸主/委託者';

  @override
  String get fundDetailTenantLabel => '借主/受託者';

  @override
  String get fundDetailContractPeriodLabel => '契約期間';

  @override
  String get fundDetailMonthlyRentLabel => '運営収益年額';

  @override
  String get fundDetailContractAmendmentMethodLabel => '契約更改の方法';

  @override
  String get fundDetailOtherImportantMattersLabel => 'その他重要な事項';

  @override
  String get fundDetailOperationTypeLeaseValue => '賃貸借契約';

  @override
  String get fundDetailOperationTypeHotelValue => 'ホテル・民泊運営';

  @override
  String get fundDetailSchemeMarketEstimateNote => '※ 市場の想定数値となります。';

  @override
  String get fundDetailSchemeBreakdownTitle => '出資金の内訳';

  @override
  String get fundDetailSchemeIncomeTitle => '収入';

  @override
  String get fundDetailSchemeExpenseTitle => '支出';

  @override
  String get fundDetailSchemePropertyPriceLabel => '物件価格';

  @override
  String get fundDetailSchemeTotalInvestmentLabel => '出資総額';

  @override
  String get fundDetailSchemeEstimatedAmountLabel => '売却収益';

  @override
  String get fundDetailSchemeRentalIncomeLabel => '運営収益';

  @override
  String get fundDetailSchemeIncomeTotalLabel => '収入合計 ①';

  @override
  String get fundDetailSchemeLandMiscLabel => '土地原価+諸費用';

  @override
  String get fundDetailSchemeDesignCostLabel => '設計費用と建築費用';

  @override
  String get fundDetailSchemeBuildingCostLabel => '建物原価';

  @override
  String get fundDetailSchemeMaintenanceFeeLabel => '維持管理費';

  @override
  String get fundDetailSchemePublicUtilitiesTaxesLabel => '公租公課';

  @override
  String get fundDetailSchemeFireInsurancePremiumLabel => '火災保険料';

  @override
  String get fundDetailSchemeBrokerageFeeLabel => '仲介手数料';

  @override
  String get fundDetailSchemeAmFeeLabel => 'AMフィー';

  @override
  String get fundDetailSchemeAmFeeYear1Label => 'AMフィー（1年目）';

  @override
  String get fundDetailSchemeAmFeeYear2Label => 'AMフィー（2年目）';

  @override
  String get fundDetailSchemeAmCommissionLabel => 'AM手数料';

  @override
  String get fundDetailSchemePublicOfferingFeeLabel => '公募募集手数料など';

  @override
  String get fundDetailSchemeMarketingCostsLabel => 'マーケティング費用';

  @override
  String get fundDetailSchemeAccountantFeeLabel => '税理士報酬';

  @override
  String get fundDetailSchemeConsignmentFeeLabel => '委託管理費';

  @override
  String get fundDetailSchemeNormalConsignmentFeeLabel => '専属委託管理費';

  @override
  String get fundDetailSchemeFundAdministratorFeeLabel => 'ファンド管理人FEE';

  @override
  String get fundDetailSchemeMiscExpensesLabel => '諸経費';

  @override
  String get fundDetailSchemeSellExpensesLabel => '売却費用';

  @override
  String get fundDetailSchemeOtherLabel => 'その他';

  @override
  String get fundDetailSchemeExpenseTotalLabel => '支出合計 ②';

  @override
  String get fundDetailSchemeDistributedCapitalFormula => '収入① − 支出②';

  @override
  String get fundDetailSchemeDistributedCapitalTitle => '分配原資';

  @override
  String get fundDetailSchemeCurrencyUnit => '円';

  @override
  String get myPageTitle => 'マイページ';

  @override
  String get myPageTotalAssetsLabel => '総資産額';

  @override
  String get myPageWelcomeBack => 'おかえりなさい';

  @override
  String get myPageShareCardTitle => '私の投資ジャーニー';

  @override
  String get myPageShareCardSubtitle => '一つひとつの投資が、未来につながる';

  @override
  String get myPageShareInvestedLabel => '累計投資額';

  @override
  String get myPageShareProfitLabel => '累計利益';

  @override
  String get myPageShareProfitRateLabel => '利益率';

  @override
  String get myPageShareSendToAction => '送信先';

  @override
  String get myPageShareText => 'STE//AVIAでの投資状況をシェアします';

  @override
  String get myPageShareFailedNotice => '画像を共有できませんでした。';

  @override
  String get myPageTotalAssetsCaption => '運用中 + 待機資金';

  @override
  String get myPageMetricOperating => '運用中';

  @override
  String get myPageMetricStandby => '待機資金';

  @override
  String get myPageMetricAccumulatedDistribution => '累計分配';

  @override
  String get myPageMetricLoanType => '貸付型';

  @override
  String get myPageAssetTrendTitle => '資産推移';

  @override
  String get myPageDepositAction => '入金';

  @override
  String get myPageWithdrawAction => '出金';

  @override
  String get myPagePendingApplicationsTitle => '申込中・抽選待ち';

  @override
  String get myPageApplyHistoryTitle => 'お申込み履歴';

  @override
  String get myPageCoolingOffTitle => 'クーリングオフ期間中（契約成立）';

  @override
  String get myPageOrderInquirySectionTitle => '売却注文照会';

  @override
  String get myPageOrderInquiryListTitle => '注文照会';

  @override
  String get myPageOperatingFundsTitle => '運用中ファンド';

  @override
  String get myPageInvestmentStatusTitle => '運用状況';

  @override
  String get myPageLicenseNotice => '大阪府知事許可 第22号（本許可）\n 第1号・第2号・電子取引業務';

  @override
  String get myPageActiveFundHeroEyebrow => '保有ファンド';

  @override
  String get myPageTransactionHistoryAction => '取引履歴を見る';

  @override
  String get myPageApplyAmountLabel => '応募金額';

  @override
  String get myPageApplyUnitsAmountLabel => '応募口数/金額';

  @override
  String get myPageResultAnnouncementLabel => '結果発表';

  @override
  String get myPageResultAnnouncementTbd => '未定';

  @override
  String get myPageApplySubmittedAtLabel => '申込日時';

  @override
  String get myPageApplyReviewedAtLabel => '審査日時';

  @override
  String get myPageApplyPaymentNoticeLabel => '入金案内';

  @override
  String get myPageApplyPaidAtLabel => '入金日時';

  @override
  String get myPageApplyCancellationRequestedAtLabel => 'キャンセル申請';

  @override
  String get myPageApplyCancelledAtLabel => 'キャンセル完了';

  @override
  String get myPageInvestmentAmountLabel => '投資額';

  @override
  String get myPageOrderTimeLabel => '注文時間';

  @override
  String get myPageOrderInvestorTypeLabel => '出資者種別';

  @override
  String get myPageOrderUnitsLabel => '注文数量 / 約定数量';

  @override
  String get myPageOrderUnitPriceLabel => '注文単価';

  @override
  String get myPageOrderInquiryStatusExecuting => '実行中';

  @override
  String get myPageOrderInquiryStatusPending => '確認待ち';

  @override
  String get myPageAccumulatedDistributionLabel => '累計分配金';

  @override
  String get myPageDocumentDeliveryDateLabel => '書面交付日';

  @override
  String get myPageCancelDeadlineLabel => '取消期限';

  @override
  String get myPageCoolingOffFootnote =>
      '※ 契約締結時交付書面を受領した日の翌日から8日間はクーリングオフ（無条件解除）が可能です。';

  @override
  String get myPageCancelRequestAction => 'キャンセル';

  @override
  String get myPageCancelOrderAction => '取消注文';

  @override
  String get myPageCancelRequestComingSoon => 'キャンセル申請機能は次の実装で接続します。';

  @override
  String get myPageWithdrawConfirmTitle => '撤回しますか？';

  @override
  String get myPageWithdrawApplyConfirmBody => 'この申込を撤回します。よろしいですか？';

  @override
  String get myPageWithdrawOrderConfirmBody => 'この売却注文を撤回します。よろしいですか？';

  @override
  String get myPageWithdrawConfirmAction => '撤回する';

  @override
  String get myPageWithdrawSuccess => '撤回を受け付けました。';

  @override
  String get myPageWithdrawFailure => '撤回に失敗しました。時間をおいて再度お試しください。';

  @override
  String get myPageDepositComingSoon => '入金画面は次の実装で接続します。';

  @override
  String get myPageWithdrawComingSoon => '出金画面は次の実装で接続します。';

  @override
  String get myPageHistoryComingSoon => '取引履歴画面は次の実装で接続します。';

  @override
  String get walletDepositTitle => '入金';

  @override
  String get walletDepositDetailTitle => '入金詳細';

  @override
  String get walletHistoryTitle => '入金履歴';

  @override
  String get walletTransactionHistoryTitle => '取引履歴';

  @override
  String get walletHistoryFilterAll => 'すべて';

  @override
  String get walletHistoryFilterDeposit => '入金';

  @override
  String get walletHistoryFilterWithdraw => '出金';

  @override
  String get walletDedicatedAccountTitle => 'お客様専用の入金口座';

  @override
  String get walletProjectDepositAccountTitle => '日本国内の入金口座';

  @override
  String get walletProjectOverseasDepositAccountTitle => '海外からの入金口座';

  @override
  String get walletProjectDomesticDepositSegment => '日本国内入金';

  @override
  String get walletProjectOverseasDepositSegment => '海外入金';

  @override
  String get walletProjectDepositBankInfoSection => '銀行情報';

  @override
  String get walletProjectDepositRecipientInfoSection => '受取人情報';

  @override
  String get walletProjectDepositSwiftCodeLabel => 'SWIFTコード';

  @override
  String get walletProjectDepositBranchAddressLabel => '銀行所在地';

  @override
  String get walletProjectDepositAccountHolderAddressLabel => '住所';

  @override
  String get walletPaymentConfirmationSentNotice =>
      '入金処理中です。ご入金報告は受け付けております。担当者が着金確認を順次行っておりますので、しばらくお待ちください。';

  @override
  String get walletPaymentConfirmationSentAtLabel => '通知日時';

  @override
  String get walletDedicatedAccountDescription =>
      'この口座はお客様専用の入金口座です。入金は自動的に口座に反映されます。（最低入金額：¥10,000）\n3ヶ月間利用がない場合、入金口座が変更される場合があります。';

  @override
  String walletDepositTransferNotice(Object accountId) {
    return '出資金のご入金にあたっての振込手数料はお客様のご負担になります。ご本人様以外の振込名義での入金は受付できません。\n※お振込みの際、振込人名義または備考に\n【$accountId】とご記入ください。';
  }

  @override
  String get walletBankNameLabel => '銀行名';

  @override
  String get walletBranchNameLabel => '支店名';

  @override
  String get walletAccountTypeLabel => '口座種別';

  @override
  String get walletAccountNumberLabel => '口座番号';

  @override
  String get walletAccountHolderLabel => '口座名義';

  @override
  String get walletStandbyBalanceLabel => '待機資金残高';

  @override
  String get walletStandbyBalanceHistoryTitle => '待機資金取引履歴';

  @override
  String get walletHistorySectionTitle => '最新履歴';

  @override
  String get walletHistoryMoreAction => 'すべて見る';

  @override
  String get walletHistoryEmpty => '履歴はまだありません。';

  @override
  String get walletHistoryUnknownType => '取引';

  @override
  String get walletHistoryBalanceLabel => '残高';

  @override
  String get walletBankAccountMissingDescription =>
      'お客様専用の入金口座がまだありません。口座を申請してからご入金ください。';

  @override
  String get walletBankAccountApplyAction => '口座を申請する';

  @override
  String get walletBankAccountApplySuccess => '入金口座を申請しました。情報を更新します。';

  @override
  String get walletBankAccountApplyFailure => '口座申請に失敗しました。時間をおいて再度お試しください。';

  @override
  String get walletBankSettingsRegisteredTitle => '登録済み口座';

  @override
  String get walletBankSettingsSubtitle => '出金先銀行口座の管理';

  @override
  String get walletBankSettingsEmptyMessage =>
      '登録済みの銀行口座がありません。下のボタンから口座を追加してください。';

  @override
  String get walletBankSettingsAddAction => '口座を追加';

  @override
  String get walletBankSettingsAddSheetTitle => '銀行口座を追加';

  @override
  String get walletBankSettingsAddSheetDescription =>
      '振込先として利用する銀行口座情報を入力してください。';

  @override
  String get walletBankSettingsAddEntrySheetTitle => '追加する口座を選択';

  @override
  String get walletBankSettingsAddDomesticOption => '日本国内銀行';

  @override
  String get walletBankSettingsAddOverseasOption => '日本以外の銀行';

  @override
  String get walletBankSettingsOverseasAddTitle => '海外銀行口座を追加';

  @override
  String get walletBankSettingsOverseasAddDescription =>
      '日本以外の銀行口座情報を入力してください。';

  @override
  String get walletBankSettingsCancelAction => 'キャンセル';

  @override
  String get walletBankSettingsAddSuccess => '銀行口座を追加しました。';

  @override
  String get walletBankSettingsAddFailure => '銀行口座の追加に失敗しました。時間をおいて再度お試しください。';

  @override
  String get walletBankSettingsRequiredError => 'すべての項目を入力してください。';

  @override
  String get walletBankSettingsAccountHolderMismatchError =>
      '口座名義が本人確認情報の氏名と一致しません。';

  @override
  String get walletBankSettingsOverseasBankNameHint => 'Example National Bank';

  @override
  String get walletBankSettingsOverseasBranchNameHint => 'New York Main Branch';

  @override
  String get walletBankSettingsBranchNumberLabel => '支店番号';

  @override
  String get walletBankSettingsBranchNumberHint => '001';

  @override
  String get walletBankSettingsOverseasBranchNumberHint => '102';

  @override
  String get walletBankSettingsOverseasAccountNumberHint => '1234567890';

  @override
  String get walletBankSettingsOverseasAccountHolderLabel => '口座名義';

  @override
  String get walletBankSettingsOverseasAccountHolderHint => 'JOHN SMITH';

  @override
  String get walletBankSettingsOwnerAddressLabel => '口座名義人住所';

  @override
  String get walletBankSettingsOwnerAddressHint =>
      '123 Example Avenue, New York, NY 10001, USA';

  @override
  String get walletBankSettingsOwnerNationalityLabel => '口座名義人国籍';

  @override
  String get walletBankSettingsOwnerNationalityHint => 'United States';

  @override
  String get walletBankSettingsSwiftCodeLabel => 'SWIFT / BIC';

  @override
  String get walletBankSettingsSwiftCodeHint => 'EXNBUS33XXX';

  @override
  String get walletBankSettingsBankCountryLabel => '銀行所在国';

  @override
  String get walletBankSettingsBankCountryHint => 'United States';

  @override
  String get walletBankSettingsBranchAddressLabel => '支店住所';

  @override
  String get walletBankSettingsBranchAddressHint =>
      '456 Sample Street, New York, NY 10005, USA';

  @override
  String get walletBankSettingsDomesticChipLabel => '日本国内';

  @override
  String get walletBankSettingsOverseasChipLabel => '海外';

  @override
  String get walletBankSettingsDeleteAction => '削除';

  @override
  String get walletBankSettingsDeleteConfirmTitle => '口座の削除';

  @override
  String get walletBankSettingsDeleteConfirmBody =>
      'この出金口座を削除しますか？この操作は取り消せません。';

  @override
  String get walletBankSettingsDeleteSuccess => '出金口座を削除しました。';

  @override
  String get walletBankSettingsDeleteFailure => '出金口座の削除に失敗しました。';

  @override
  String walletBankAccountExpireNotice(Object date) {
    return '$date まで、期限内にお振込みください';
  }

  @override
  String get walletHistoryPendingStatus => '未完了';

  @override
  String get walletHistoryInflowLabel => '入金';

  @override
  String get walletHistoryOutflowLabel => '出金';

  @override
  String get walletAutoReflectedSuffix => '（自動反映）';

  @override
  String get walletDataLoadError => '入金情報の取得に失敗しました。';

  @override
  String get walletPendingDepositEmptyMessage =>
      '現在、申請中で入金待ちのファンドはございません。当社では、お申込み前の出資金のお預かりは一切受け付けておりません。必ず、投資商品へのお申込みが完了し、中選されてからご入金をお願いいたします。';

  @override
  String get walletPendingDepositEmptyAction => 'ファンド一覧を見る';

  @override
  String get walletPendingDepositUnavailableMessage => '入金対象の申込情報が見つかりません。';

  @override
  String get walletProjectDepositAccountUnavailableMessage =>
      'この案件の入金口座情報を取得できませんでした。';

  @override
  String get walletWithdrawTitle => '出金申請';

  @override
  String get walletWithdrawAvailableAmountLabel => '出金可能額';

  @override
  String get walletWithdrawLockedAmountTitle => '出金不可額';

  @override
  String get walletWithdrawLockedBreakdownTitle => '出金不可の内訳';

  @override
  String get walletWithdrawLockedReasonPrefix => '各注：';

  @override
  String get walletWithdrawLockedStartLabel => 'ロック開始';

  @override
  String get walletWithdrawLockedReleaseLabel => 'ロック解除予定';

  @override
  String get walletWithdrawAmountLabel => '出金金額';

  @override
  String get walletWithdrawAmountHint => '¥100,000';

  @override
  String get walletWithdrawDestinationLabel => '振込先';

  @override
  String get walletWithdrawFeeLabel => '手数料';

  @override
  String walletWithdrawMaxAfterFee(String amount) {
    return '手数料を差し引いた今回の出金上限は $amount です。';
  }

  @override
  String get walletWithdrawSelectDestination => '振込先を選択';

  @override
  String get walletWithdrawNeedAccountMessage => '出金先口座が未登録です。先に口座を追加してください。';

  @override
  String get walletWithdrawNeedAccountAction => '出金口座を追加';

  @override
  String get walletWithdrawProfileVerificationRequiredTitle => '本人確認が必要です';

  @override
  String get walletWithdrawProfileVerificationRequiredMessage =>
      '出金申請を行うには、先に本人確認を完了してください。';

  @override
  String get walletWithdrawProfileVerificationRequiredAction => '本人確認へ進む';

  @override
  String get walletWithdrawProfileVerificationPendingTitle => '本人確認の審査中です';

  @override
  String get walletWithdrawProfileVerificationPendingMessage =>
      '審査完了後に出金申請を行ってください。';

  @override
  String get walletWithdrawPhoneVerificationRequiredMessage =>
      '出金するには、先に電話認証を完了してください。';

  @override
  String get walletWithdrawPhoneVerificationRequiredAction => '電話認証へ進む';

  @override
  String get walletWithdrawSelectSheetTitle => '振込先を選択';

  @override
  String get walletWithdrawSubmitAction => '出金申請';

  @override
  String get walletWithdrawConfirmTitle => '出金内容を確認';

  @override
  String get walletWithdrawEstimatedArrivalLabel => '着金予定日';

  @override
  String get walletWithdrawEstimatedArrivalValue => '1-3営業日';

  @override
  String get walletWithdrawNetAmountLabel => '実際の着金額';

  @override
  String get walletWithdrawCodeSentTargetLabel => '認証コードの送信先';

  @override
  String get walletWithdrawConfirmHint =>
      '確認すると、ご登録の電話番号へ認証コードを送信します。本人確認を完了してください。';

  @override
  String get walletWithdrawConfirmSendCodeAction => '確認してコードを送信';

  @override
  String get walletWithdrawBackEditAction => '戻って修正';

  @override
  String get walletWithdrawVerificationHint => 'コード認証が完了すると、この内容で出金申請を送信します。';

  @override
  String get walletWithdrawCodeSent => '認証コードを送信しました。';

  @override
  String get walletWithdrawCodeRequired => '6桁の認証コードを入力してください。';

  @override
  String get walletWithdrawVerifyTitle => '本人確認';

  @override
  String walletWithdrawCountdownLabel(Object seconds) {
    return '$seconds秒後に再送できます';
  }

  @override
  String get walletWithdrawResendReady => '認証コードを再送できます';

  @override
  String walletWithdrawVerifyAmountHint(Object amount) {
    return '認証が完了すると、$amount の出金申請を送信します。';
  }

  @override
  String get walletWithdrawVerifySubmitAction => '認証して送信';

  @override
  String get walletWithdrawSubmitPending => '出金機能は次の実装で接続します。';

  @override
  String get walletWithdrawAmountInvalid => '有効な出金金額を入力してください。';

  @override
  String get walletWithdrawAmountExceedsAvailable => '出金金額が可出金額を超えています。';

  @override
  String get walletWithdrawInsufficientBalance => '出金金額と手数料を含めた残高が不足しています。';

  @override
  String get walletWithdrawSelectAccountFirst => '出金先口座を選択してください。';

  @override
  String get walletWithdrawSubmitSuccess => '出金申請を送信しました。';

  @override
  String get walletWithdrawSubmitFailure => '出金申請の送信に失敗しました。時間をおいて再度お試しください。';

  @override
  String get walletWithdrawCancelAction => 'キャンセル';

  @override
  String get walletWithdrawCancelConfirmTitle => '出金申請を取消しますか？';

  @override
  String get walletWithdrawCancelConfirmBody => '未送金の出金申請を取消します。よろしいですか？';

  @override
  String get walletWithdrawCancelConfirmAction => '取消する';

  @override
  String get walletWithdrawCancelSuccess => '出金申請を取消しました。';

  @override
  String get walletWithdrawCancelFailure => '出金申請の取消に失敗しました。時間をおいて再度お試しください。';

  @override
  String get walletWithdrawingAction => '出金中';

  @override
  String get walletWithdrawHistoryAction => '出金履歴';

  @override
  String get walletWithdrawingPageTitle => '出金中一覧';

  @override
  String get walletWithdrawHistoryPageTitle => '出金履歴';

  @override
  String get walletWithdrawHistoryFilterAll => 'すべて';

  @override
  String get walletWithdrawRecordEmpty => '表示できる出金記録がありません。';

  @override
  String get walletWithdrawRecordFeeLabel => '手数料';

  @override
  String get walletWithdrawRecordApplyTimeLabel => '申請日時';

  @override
  String get walletWithdrawRecordPaidTimeLabel => '反映日時';

  @override
  String get walletWithdrawRecordBookedTimeLabel => '予約日時';

  @override
  String get walletWithdrawRecordBankNumberLabel => '振込先口座';

  @override
  String get walletWithdrawRecordTypeBankTransfer => '銀行振込';

  @override
  String get walletWithdrawRecordTypeCash => '現金引き出し';

  @override
  String get walletWithdrawRecordTypeGentlePay => 'GentlePay へ出金';

  @override
  String get walletWithdrawRecordStatusPending => '処理中';

  @override
  String get walletWithdrawRecordStatusDone => '完了';

  @override
  String get walletWithdrawRecordStatusUnpaid => '送金中';

  @override
  String get walletWithdrawRecordStatusPaid => '送金済み';

  @override
  String get walletWithdrawRecordStatusFailedUnconfirmed => '送金失敗・未確認';

  @override
  String get walletWithdrawRecordStatusFailedConfirmed => '送金失敗・確認済み';

  @override
  String get walletWithdrawRecordStatusRevoked => 'キャンセル';

  @override
  String get walletWithdrawRecordStatusUnknown => '状態不明';

  @override
  String get myPagePendingEmptyState => '申込中または抽選待ちの案件はありません。';

  @override
  String get myPageOrderInquiryEmptyState => '注文照会はありません。';

  @override
  String get myPageApplyHistoryEmptyState => 'お申込み履歴はありません。';

  @override
  String get myPageCoolingOffEmptyState => 'クーリングオフ期間中の案件はありません。';

  @override
  String get myPageInvestmentStatusEmptyState => '運用状況はありません。';

  @override
  String get myPageOperatingFundsEmptyState => '運用中のファンドはありません。';

  @override
  String get myPageOperatingEndedFundsEmptyState => '運用終了のファンドはありません。';

  @override
  String get myPageOperatingFundsEmptyAction => 'ファンド一覧へ';

  @override
  String get myPageSectionLoadError => 'このセクションの取得に失敗しました。再度お試しください。';

  @override
  String get myPageApplyHistoryListTitle => 'お申込み履歴一覧';

  @override
  String get myPageApplyFilterAll => 'すべて';

  @override
  String get myPageApplyFilterApplying => '申込中';

  @override
  String get myPageApplyFilterPendingConfirmation => '確認待ち';

  @override
  String get myPageApplyFilterCompleted => '購入成功';

  @override
  String get myPageApplyFilterInvalid => '失効';

  @override
  String get myPageApplyStatusApplying => '申込中';

  @override
  String get myPageApplyStatusPendingConfirmation => '確認待ち';

  @override
  String get myPageApplyStatusCompleted => '購入成功';

  @override
  String get myPageApplyStatusInvalid => '失効';

  @override
  String get myPageApplyInvalidToast => 'この申込は失効しました。';

  @override
  String get myPageApplyConfirmationPendingAtLabel => '確認待ち';

  @override
  String get myPageApplyCompletedAtLabel => '完了日';

  @override
  String get myPageApplyInvalidAtLabel => '失効日';

  @override
  String get myPageApplyStatusUnderReview => '審査中';

  @override
  String get myPageApplyStatusReviewed => '審査済み';

  @override
  String get myPageApplyStatusAwaitingPayment => '入金待ち';

  @override
  String get myPageApplyStatusPaid => '入金済み';

  @override
  String get myPageApplyStatusCancellationReview => 'キャンセル審査中';

  @override
  String get myPageApplyStatusCancelled => 'キャンセル済み';

  @override
  String myPageApplyWinningUnitsDetail(String count) {
    return '当選口数: $count';
  }

  @override
  String myPageApplyInvestmentUnitsDetail(String count) {
    return '投資口数: $count';
  }

  @override
  String myPageApplyInvestmentAmountDetail(String amount) {
    return '投資金額: $amount';
  }

  @override
  String myPageApplyPurchaseSucceededAtDetail(String dateTime) {
    return '購入成功日時: $dateTime';
  }

  @override
  String myPageCoolingOffDeadlineRemaining(Object date, int days) {
    return '$dateまで（残り$days日）';
  }

  @override
  String myPageCoolingOffDeadlineExpired(Object date) {
    return '$dateで期限終了';
  }

  @override
  String get myPageActiveFundDetailTitle => '運用中ファンド詳細';

  @override
  String get myPageHiwariPreOpExplain =>
      '運用開始日前に購入・入金が完了した場合、運用開始日の前日までの間も、当ファンドの想定利回りに基づき日割りで収益が発生します。';

  @override
  String get myPageHiwariTransfer => '譲渡による日割り';

  @override
  String get myPageHiwariDeposit => '入金による日割り';

  @override
  String get myPageHiwariContract => '成約による日割り';

  @override
  String get myPageHiwariCalculationPeriod => '計算期間';

  @override
  String get myPageHiwariDistributionPeriod => 'まとめて支払う分配期間';

  @override
  String get myPageHiwariPaymentExplanation =>
      '日割り計算期間の収益は、対応する分配期間の収益とまとめてお支払いします。';

  @override
  String get myPageHiwariContractDate => '成約日';

  @override
  String get myPageHiwariInfoTitle => '日割り収益情報';

  @override
  String get myPageHiwariRevenueBaseDate => '収益基準日';

  @override
  String get myPageHiwariContractUnits => '約定口数';

  @override
  String get myPageHiwariPreOpProRataBadge => '運用開始前の日割り収益';

  @override
  String get myPageHiwariReturnPeriod => '収益期間';

  @override
  String get myPageHiwariEligibleUnits => '対象口数';

  @override
  String get myPageHiwariMissingValue => '—';

  @override
  String myPageHiwariPeriodRange(Object start, Object end) {
    return '$start～$end';
  }

  @override
  String get myPageActiveFundMetaTitle => '契約情報';

  @override
  String get myPageActiveFundValidInvestmentAmountLabel => '有効投資額';

  @override
  String get myPageActiveFundInvestUnitsLabel => '投資口数';

  @override
  String get myPageActiveFundValidUnitsLabel => '有効口数';

  @override
  String get myPageActiveFundSellingUnitsLabel => '売却執行中';

  @override
  String get myPageActiveFundRemainingUnitsLabel => '残口数';

  @override
  String get myPageActiveFundRedeemedStatus => '償還済';

  @override
  String get myPageActiveFundFloatingYieldLabel => '変動';

  @override
  String get myPageInvestorTypeInvestment => '投資';

  @override
  String get myPageInvestorTypeBorrowing => '貸付';

  @override
  String myPageInvestorReturnFixedYield(Object pct) {
    return '想定利回り $pct%';
  }

  @override
  String get myPageInvestorReturnFloating => '変動';

  @override
  String myPageInvestorReturnFixedFloating(Object pct) {
    return '固定$pct%＋変動';
  }

  @override
  String myPageInvestorReturnBorrowRate(Object pct) {
    return '利率 $pct%';
  }

  @override
  String get myPageActiveFundProcessIdLabel => 'プロセスID';

  @override
  String get myPageActiveFundInvestorCodeLabel => '投資者区分';

  @override
  String get myPageActiveFundAppliedAtLabel => '申込日時';

  @override
  String get myPageActiveFundWithdrawnAtLabel => '出金日時';

  @override
  String get myPageActiveFundTotalBenefitLabel => '総収益';

  @override
  String get myPageActiveFundBenefitHistoryTitle => '収益履歴';

  @override
  String get myPageActiveFundBenefitAmountLabel => '分配金';

  @override
  String get myPageActiveFundTaxLabel => '源泉税';

  @override
  String get myPageActiveFundNetBenefitLabel => '税引後';

  @override
  String get myPageActiveFundReportAction => 'レポート';

  @override
  String get myPageActiveFundReportTitle => '運用レポート';

  @override
  String get myPageActiveFundReportUnavailableNotice => '関連書類はまだありません。';

  @override
  String get myPageActiveFundWithdrawAction => '出金依頼';

  @override
  String get myPageActiveFundWithdrawDone => '出金済み';

  @override
  String get myPageActiveFundCoolingPeriod => '冷却期間';

  @override
  String get myPageActiveFundWithdrawConfirmTitle => '出金依頼を送信しますか？';

  @override
  String get myPageActiveFundWithdrawConfirmBody => 'この分配金の出金依頼を送信します。よろしいですか？';

  @override
  String get myPageActiveFundWithdrawConfirmAction => '送信する';

  @override
  String get myPageActiveFundWithdrawSuccess => '出金依頼を送信しました。';

  @override
  String get myPageActiveFundWithdrawFailure =>
      '出金依頼の送信に失敗しました。しばらくしてから再度お試しください。';

  @override
  String get myPageActiveFundResaleAction => '転売申請';

  @override
  String get myPageActiveFundResaleComingSoon => '転売申請機能は次の実装で接続します。';

  @override
  String get myPageActiveFundBenefitEmptyState => '収益履歴はまだありません。';

  @override
  String get myPageActiveFundBenefitLoadError => '収益履歴の取得に失敗しました。';

  @override
  String myPageActiveFundBenefitSeq(int seq) {
    return '第$seq回分配';
  }

  @override
  String myPageActiveFundBenefitPeriodRange(Object start, Object end) {
    return '$start 〜 $end';
  }

  @override
  String get myPageResaleOrderTitle => '売却注文';

  @override
  String get myPageResaleTabOrder => '売却';

  @override
  String get myPageResaleTabConfirm => 'ご注文内容';

  @override
  String get myPageResaleFundNameLabel => 'ファンド名';

  @override
  String get myPageResaleInvestorTypeLabel => '出資者種別';

  @override
  String get myPageResaleOrderMethodLabel => '注文方法';

  @override
  String get myPageResaleOrderMethodValue => '売却注文';

  @override
  String get myPageResaleAvailableUnitsLabel => '売却可能口数';

  @override
  String get myPageResaleSellUnitsLabel => '売却口数';

  @override
  String get myPageResaleUnitPriceLabel => '売却単価';

  @override
  String get myPageResaleFeeLabel => '売却手数料';

  @override
  String get myPageResaleFeeValue => '取引金額の1.65%';

  @override
  String get myPageResaleAgreementLabel => '書面確認';

  @override
  String get myPageResaleAgreementBody => '以下の書面に同意し、内容を承諾したので、通常注文を申込みます。';

  @override
  String get myPageResaleAgreementSampleLabel => '契約上の地位の譲渡契約書（サンプル）';

  @override
  String get myPageResaleTotalAmountLabel => '売却総額';

  @override
  String get myPageResaleFeeAmountLabel => '手数料';

  @override
  String get myPageResaleNetAmountLabel => '受取予定額';

  @override
  String get myPageResaleValidationMessage => '売却可能口数の範囲内で口数を入力してください。';

  @override
  String get myPageResalePriceUnavailable => '売却単価を取得できません。';

  @override
  String get myPageResaleConfirmButton => '確認';

  @override
  String get myPageResaleBackButton => '修正する';

  @override
  String get myPageResaleSubmitButton => '申込する';

  @override
  String get myPageResaleUnitsSuffix => '口';

  @override
  String get myPageResaleYenSuffix => '円';

  @override
  String get myPageResaleFlowOrderTitle => '売却内容を入力';

  @override
  String get myPageResaleFlowOrderSubtitle => '売却口数と単価をご確認ください。';

  @override
  String get myPageResaleFlowConfirmTitle => '売却内容を最終確認';

  @override
  String get myPageResaleFlowConfirmSubtitle => '内容に問題がなければ、このまま売却注文を送信してください。';

  @override
  String get myPageResaleQuantityHint => '売却したい口数と売却単価を入力してください。';

  @override
  String get myPageResaleQuickMax => 'MAX';

  @override
  String get myPageResaleLiveEstimateFormulaLabel => '現在の注文内容';

  @override
  String get myPageResaleAgreementSectionTitle => '書面と確認事項';

  @override
  String get myPageResaleReviewSectionTitle => 'ご注文内容';

  @override
  String get myPageResaleReviewHint =>
      '出品条件と受取予定額をご確認のうえ、問題がなければこのまま注文を確定してください。';

  @override
  String get myPageResaleSummarySectionTitle => '受取予定';

  @override
  String get myPageResaleFinalNoticeTitle => '最終確認後に売却注文を送信します';

  @override
  String get myPageResaleFinalNoticeBody =>
      '送信後は注文内容に基づいて出品処理が進みます。口数、単価、受取予定額をもう一度ご確認ください。';

  @override
  String myPageResaleFixedYieldLabel(Object ratio) {
    return '固定$ratio収益率';
  }

  @override
  String myPageResaleInvestorTypeFallback(Object ratio) {
    return '固定$ratio収益率';
  }

  @override
  String get myPageResaleHintTitle => 'ヒント';

  @override
  String myPageResaleFinalConfirmMessage(Object price, Object units) {
    return '単価$price円でこのプロジェクトの持分$units口を売却することを確認しますか？';
  }

  @override
  String get myPageResaleSubmitSuccess => '売却申込を送信しました。';

  @override
  String get myPageResaleSubmitFailure => '売却申込の送信に失敗しました。しばらくしてから再度お試しください。';

  @override
  String get secondaryMarketListLoadError => 'フリーマーケット一覧の読み込みに失敗しました。';

  @override
  String get secondaryMarketDetailLoadError => 'フリーマーケット詳細の読み込みに失敗しました。';

  @override
  String get secondaryMarketDetailUnavailable => '対象の出品情報が見つかりませんでした。';

  @override
  String get secondaryMarketDetailSoldOutMessage => 'この出品はすでに売り切れています。';

  @override
  String get secondaryMarketBuyAction => '購入';

  @override
  String get secondaryMarketOrderTimeLabel => '注文時間';

  @override
  String get secondaryMarketInvestorTypeLabel => '出資者種別';

  @override
  String get secondaryMarketSellUnitsLabel => '販売口数';

  @override
  String get secondaryMarketSoldUnitsLabel => '約定口数';

  @override
  String get secondaryMarketRemainingUnitsLabel => '残口数';

  @override
  String get secondaryMarketCompletionRateLabel => '成約率';

  @override
  String get secondaryMarketPricePerUnitCaption => '1口あたり';

  @override
  String get secondaryMarketOverviewTitle => '取引概要';

  @override
  String get secondaryMarketUpdateTimeLabel => '更新時間';

  @override
  String get secondaryMarketOrderIdLabel => '注文ID';

  @override
  String get secondaryMarketActivityTitle => 'マーケット動向';

  @override
  String get secondaryMarketApplicationsCountLabel => '申込件数';

  @override
  String get secondaryMarketDealsCountLabel => '成立件数';

  @override
  String get secondaryMarketLatestApplicationLabel => '最新申込';

  @override
  String get secondaryMarketLatestDealLabel => '最新成立';

  @override
  String get secondaryMarketDocumentsTitle => '関連書面';

  @override
  String get secondaryMarketDocumentPending => '資料準備中';

  @override
  String get secondaryMarketDocumentOpenAction => '閲覧する';

  @override
  String get secondaryMarketBuyOrderTitle => '購入注文';

  @override
  String get secondaryMarketTradeTabBuy => '購入';

  @override
  String get secondaryMarketTradeTabConfirm => '確認';

  @override
  String get secondaryMarketBuyOrderMethodLabel => '注文方法';

  @override
  String get secondaryMarketBuyOrderMethodValue => '購入注文';

  @override
  String get secondaryMarketBuyAvailableUnitsLabel => '購入可能口数';

  @override
  String get secondaryMarketBuyUnitsLabel => '購入口数';

  @override
  String get secondaryMarketBuyUnitPriceLabel => '購入単価';

  @override
  String get secondaryMarketBuyFeeLabel => '購入手数料';

  @override
  String get secondaryMarketBuyFeeValue => '取引金額の1.65%';

  @override
  String get secondaryMarketElectronicTradeDocument => '電子取引に係る重要事項説明書';

  @override
  String get secondaryMarketBuyAgreementLabel => '書面確認';

  @override
  String get secondaryMarketBuyAgreementBody =>
      '以下の書面に同意し、内容を承諾したうえで購入申込を行います。';

  @override
  String get secondaryMarketBuyAgreementSampleLabel => '関連書面を確認する';

  @override
  String get secondaryMarketBuyConfirmButton => '確認へ';

  @override
  String get secondaryMarketBuyBackButton => '戻る';

  @override
  String get secondaryMarketBuySubmitButton => '購入申込';

  @override
  String get secondaryMarketBuyValidationMessage => '購入口数を入力し、書面確認に同意してください。';

  @override
  String get secondaryMarketBuyFlowInputTitle => '購入内容を入力';

  @override
  String get secondaryMarketBuyFlowInputSubtitle =>
      '数量と書面確認を済ませて、次の確認ステップへ進みます。';

  @override
  String get secondaryMarketBuyFlowConfirmTitle => '購入内容を最終確認';

  @override
  String get secondaryMarketBuyFlowConfirmSubtitle =>
      '内容に問題がなければ、このまま購入申込を送信してください。';

  @override
  String get secondaryMarketBuyQuantityHint => '購入したい口数を選択してください。';

  @override
  String get secondaryMarketBuyQuickMax => 'MAX';

  @override
  String get secondaryMarketBuyLiveEstimateTitle => '金額シミュレーション';

  @override
  String get secondaryMarketBuyLiveEstimateFormulaLabel => '現在の注文内容';

  @override
  String get secondaryMarketBuySummarySectionTitle => 'お支払い予定';

  @override
  String get secondaryMarketBuyAgreementSectionTitle => '書面と確認事項';

  @override
  String get secondaryMarketBuyStickyAmountLabel => '予定支払額';

  @override
  String get secondaryMarketBuyReviewSectionTitle => 'ご注文内容';

  @override
  String get secondaryMarketBuyReviewHint =>
      '内容をご確認のうえ、問題がなければこのまま申込を確定してください。';

  @override
  String get secondaryMarketBuyFinalNoticeTitle => '最終確認後に購入申込を送信します';

  @override
  String get secondaryMarketBuyFinalNoticeBody =>
      '送信後は申込内容に基づいて購入処理が進みます。数量と支払予定額をもう一度ご確認ください。';

  @override
  String get secondaryMarketBuyTotalAmountLabel => '購入総額';

  @override
  String get secondaryMarketBuyFeeAmountLabel => '手数料';

  @override
  String get secondaryMarketBuyPaymentAmountLabel => 'お支払い金額';

  @override
  String get secondaryMarketBuyFinalConfirmTitle => 'ヒント';

  @override
  String secondaryMarketBuyFinalConfirmMessage(Object price, Object units) {
    return '単価$price円でこのプロジェクトの持分$units口を購入することを確認しますか？';
  }

  @override
  String get secondaryMarketBuySubmitSuccess => '購入申込を送信しました。';

  @override
  String get secondaryMarketBuySubmitFailure =>
      '購入申込の送信に失敗しました。しばらくしてから再度お試しください。';

  @override
  String get commonNext => '次へ';

  @override
  String get commonSkipChevron => 'スキップ ›';

  @override
  String get commonOther => 'その他';

  @override
  String get verificationPreviewLiveness => '生体検知を試す（実機SDK）';

  @override
  String get verificationPreviewNoSubmit => '顔写真は本人確認のためにサーバーへ送信しません。';

  @override
  String get verificationPreviewCaptured => '生体検知が完了しました';

  @override
  String get verificationPreviewSimulateSuccess => '成功を再現';

  @override
  String get verificationPreviewSimulateFailure => '失敗を再現';

  @override
  String get verificationPreviewTitle => '個人認証プレビュー';

  @override
  String get verificationPreviewHint =>
      'テスト用の情報を使用します。写真や申請内容は送信されません。実際の本人確認書類は使用しないでください。';

  @override
  String get verificationPreviewFailOnce => '初回の申請を失敗させる';

  @override
  String get documentCameraTitle => '本人確認書類の撮影';

  @override
  String get documentCameraFront => '表面';

  @override
  String get documentCameraBack => '裏面';

  @override
  String get documentCameraTilt => '厚み';

  @override
  String get documentCameraFace => '顔';

  @override
  String get documentCameraAlign => '書類全体が枠に入るように合わせてください。';

  @override
  String get documentCameraHint => '光の反射や影を避け、文字がはっきり見える状態でシャッターを押してください。';

  @override
  String get documentCameraReview => '書類全体が写り、文字が読み取れることをご確認ください。';

  @override
  String get documentCameraRetake => '撮り直す';

  @override
  String get documentCameraUse => 'この写真を使う';

  @override
  String get documentCameraFallback => '標準カメラを開く';

  @override
  String get personalBankEyebrow => 'BANK ACCOUNT';

  @override
  String get personalBankTitle => '出金口座の登録';

  @override
  String get personalBankBody => '配当金・償還金・売却代金のお受取口座です。ご本人名義の口座をご登録ください。';

  @override
  String get personalReviewNext => '入力内容の確認へ';

  @override
  String get personalReviewTitle => '入力内容の確認';

  @override
  String get personalReviewEdit => '修正する';

  @override
  String get personalReviewName => '氏名';

  @override
  String get personalReviewDocument => '書類';

  @override
  String get personalReviewPhotos => '撮影';

  @override
  String get personalReviewExperience => '投資経験';

  @override
  String get personalReviewAccount => '口座';

  @override
  String get personalReviewSkipped => '未登録';

  @override
  String get personalReviewSubmit => '本登録を申請する';

  @override
  String get personalAuditPendingTitle => 'ただいま審査中です';

  @override
  String get personalAuditPendingBody =>
      '本登録申請を受け付けました。審査結果はプッシュ通知とメールでお知らせします。';

  @override
  String get personalAuditRegistered => '宿主登録';

  @override
  String get personalAuditApplied => '本登録申請';

  @override
  String get personalAuditReviewing => '審査';

  @override
  String get personalAuditApproved => '本登録完了・投資スタート';

  @override
  String get personalAuditWaiting => '審査を待つあいだに';

  @override
  String get personalAuditFunds => '募集予定の宿主ファンドを見る';

  @override
  String get personalAuditSimulation => '配当と宿主マイルをシミュレーション';

  @override
  String get personalAuditHotels => '宿主マイルで泊まれるホテルを見る';

  @override
  String get personalAuditRetryTitle => '本登録の再申請を\nお願いします';

  @override
  String get personalAuditRetryBody =>
      'ご提出いただいた内容を確認できませんでした。お手数ですが、以下をご確認のうえ再申請してください。';

  @override
  String get personalAuditReasons => '確認できなかった理由';

  @override
  String get personalAuditReasonNotice => '審査結果の通知をご確認ください。詳細についてはお問い合わせください。';

  @override
  String get personalAuditRetryNote => '保存済みの入力内容をご確認のうえ、該当箇所を修正して再申請してください。';

  @override
  String get personalAuditRetryAction => '修正して再申請する';

  @override
  String get personalAuditSamplePhoto => '本人確認書類の画像が不鮮明でした';

  @override
  String get personalAuditSampleAddress => '入力された住所と書類の住所が一致しません';

  @override
  String get personalApprovedTitle => '本登録が完了しました';

  @override
  String get personalApprovedBody => '宿主ファンドへの投資ができるようになりました。';

  @override
  String get personalApprovedReward => '本登録特典';

  @override
  String get personalApprovedCredited => '宿主マイル残高に付与しました';

  @override
  String get personalApprovedNote =>
      '※宿主マイルは金銭の分配ではありません。利用価値は変動し、1マイル＝1円ではありません。';

  @override
  String get personalApprovedFunds => '宿主ファンドを見る';

  @override
  String get personalApprovedSampleCampaign =>
      '初回ファンドへの投資で最大40,000宿主マイル（キャンペーン期間：2026.12.14〜12.21）';

  @override
  String get personalReceivedTitle => '本登録の申請を\n受け付けました';

  @override
  String get personalReceivedBody =>
      '審査結果はプッシュ通知とメールでお知らせします。審査中もファンドやホテルをご覧いただけます。';

  @override
  String get personalReceivedStatus => '現在の会員ステータス';

  @override
  String get personalReceivedPending => '本登録申請（審査待ち）';

  @override
  String get personalReceivedCheck => '審査状況を見る';

  @override
  String get personalReceivedHome => 'ホームへ';

  @override
  String get personalIdentityEyebrow => 'IDENTITY';

  @override
  String get personalDocumentSelect => '本人確認書類を\n選んでください';

  @override
  String get personalDocumentFrame => '書類の表面を枠内に合わせて撮影';

  @override
  String get personalDocumentLighting => '明るい場所で、光が反射しないように撮影してください。';

  @override
  String get personalDocumentStart => '撮影をはじめる';

  @override
  String get personalSuitabilityEyebrow => 'SUITABILITY';

  @override
  String get personalExperienceHint => '投資経験を選択してください';

  @override
  String get personalContactEyebrow => 'CONTACT INFO';

  @override
  String get personalContactTitle => 'ご連絡先・住所';

  @override
  String get personalMobileLabel => '電話番号（携帯）';

  @override
  String get personalSmsAction => 'SMS認証';

  @override
  String get personalSmsVerified => 'SMS認証済みです';

  @override
  String get personalBuildingLabel => '建物名・部屋番号';

  @override
  String get personalBasicEyebrow => 'PROFILE';

  @override
  String get personalStageBasic => '基本情報';

  @override
  String get personalStageSuitability => '適合性確認';

  @override
  String get personalFacePhotoStage => '顔写真撮影';

  @override
  String get personalFaceVerifyStage => '顔認証';

  @override
  String get personalFaceReview => '顔写真をご確認ください';

  @override
  String get personalFaceReady => '顔写真の撮影が完了しました';

  @override
  String get personalFaceNext => '続いて、本人確認のために顔認証を行います。';

  @override
  String get personalFaceStart => '顔認証をはじめる';

  @override
  String get personalFaceRetake => '顔写真を撮り直す';

  @override
  String get personalFaceTurn => '枠の中にお顔を合わせ、ゆっくり左右に首を振ってください';

  @override
  String get personalFaceAccessories => '帽子・マスク・サングラスは外してください。';

  @override
  String get personalStageIdentity => '本人確認';

  @override
  String get personalStageBank => '出金口座';

  @override
  String get personalFamilyKana => 'セイ';

  @override
  String get personalGivenKana => 'メイ';

  @override
  String get personalGuideNav => '本登録のご案内';

  @override
  String get personalGuideEyebrow => 'REGISTRATION';

  @override
  String get personalGuideTitle => '本登録で、\n投資をはじめましょう';

  @override
  String get personalGuideBody => '宿主ファンドへの投資には、法令に基づく本人確認が必要です。所要時間は約5分です。';

  @override
  String get personalGuideBasicDetail => '氏名・生年月日・住所';

  @override
  String get personalGuideExperience => '職業・投資経験';

  @override
  String get personalGuideSuitability => '適合性の確認';

  @override
  String get personalGuidePhotos => '本人確認書類の撮影';

  @override
  String get personalGuideBank => '出金口座';

  @override
  String get personalGuideBankDetail => '配当・償還金の受取口座';

  @override
  String get personalGuideMinute => '約1分';

  @override
  String get personalGuideTwoMinutes => '約2分';

  @override
  String get personalGuideCamera => '撮影用のカメラ付きスマートフォン';

  @override
  String get personalGuideSave => '「一時保存」で入力内容を保存し、あとから再開できます。';

  @override
  String get memberProfileFlowTitle => '本人情報の入力';

  @override
  String get memberProfileStep1Title => 'Step 1：基本情報';

  @override
  String get memberProfileStep1Description => '姓・名、フリガナ、ローマ字氏名、連絡先を入力してください';

  @override
  String get memberProfileNameKanjiLabel => '氏名（漢字）';

  @override
  String get memberProfileNameKanjiHint => '田中 太郎';

  @override
  String get memberProfileNameKanaLabel => 'フリガナ';

  @override
  String get memberProfileNameKanaHint => 'タナカ タロウ';

  @override
  String get memberProfileFamilyNameLabel => '姓（漢字）';

  @override
  String get memberProfileFamilyNameHint => '田中';

  @override
  String get memberProfileGivenNameLabel => '名（漢字）';

  @override
  String get memberProfileGivenNameHint => '太郎';

  @override
  String get memberProfileFamilyNameKanaLabel => '姓（カナ）';

  @override
  String get memberProfileFamilyNameKanaHint => 'タナカ';

  @override
  String get memberProfileGivenNameKanaLabel => '名（カナ）';

  @override
  String get memberProfileGivenNameKanaHint => 'タロウ';

  @override
  String get memberProfileFullNameRomanLabel => '氏名（ローマ字/大文字）';

  @override
  String get memberProfileFamilyNameRomanLabel => '姓（ローマ字/大文字）';

  @override
  String get memberProfileFamilyNameRomanHint => 'TANAKA';

  @override
  String get memberProfileGivenNameRomanLabel => '名（ローマ字/大文字）';

  @override
  String get memberProfileGivenNameRomanHint => 'TARO';

  @override
  String get memberProfileBirthdayLabel => '生年月日';

  @override
  String get memberProfileBirthdayHint => '生年月日を選択';

  @override
  String get memberProfileSexLabel => '性別';

  @override
  String get memberProfileSexFemale => '女性';

  @override
  String get memberProfileSexMale => '男性';

  @override
  String get memberProfileSexOther => 'その他';

  @override
  String get memberCountryJapan => '日本';

  @override
  String get memberCountryUnitedStates => 'アメリカ';

  @override
  String get memberCountryCanada => 'カナダ';

  @override
  String get memberCountrySingapore => 'シンガポール';

  @override
  String get memberCountryUnitedKingdom => 'イギリス';

  @override
  String get memberCountryChina => '中国';

  @override
  String get memberCountryHongKong => '香港';

  @override
  String get memberCountryTaiwan => '台湾';

  @override
  String get memberCountrySouthKorea => '韓国';

  @override
  String get memberCountryTurkey => 'トルコ';

  @override
  String get memberCountryGermany => 'ドイツ';

  @override
  String get memberCountryFrance => 'フランス';

  @override
  String get memberCountryThailand => 'タイ';

  @override
  String get memberCountryMalaysia => 'マレーシア';

  @override
  String get memberCountryAustralia => 'オーストラリア';

  @override
  String get memberCountryRussia => 'ロシア';

  @override
  String get memberCountryPhilippines => 'フィリピン';

  @override
  String get memberCountryOther => 'その他';

  @override
  String get memberProfileNationalityLabel => '国籍';

  @override
  String get memberProfileDocumentExample => '撮影例';

  @override
  String get memberProfileTaxCountryLabel => '納税国';

  @override
  String get memberProfileTaxCountryHint => '日本';

  @override
  String get memberProfileUnderageTitle => '本サービスは18歳以上の方のみご利用いただけます。';

  @override
  String get memberProfileUnderageBody => '不動産特定共同事業法に基づき、未成年者の投資申込はお受けできません。';

  @override
  String get memberProfilePhoneLabel => '電話番号';

  @override
  String get memberProfilePhoneHint => '090-1234-5678';

  @override
  String get memberProfileStep2Title => 'Step 2：住所情報';

  @override
  String get memberProfileStep2Description => '本人確認に必要です';

  @override
  String get memberProfilePostalCodeLabel => '郵便番号';

  @override
  String get memberProfilePostalCodeHint => '1000001';

  @override
  String get memberProfileAddressSearch => '住所検索';

  @override
  String get memberProfileAddressSearchPending => '住所検索は次の実装で接続します。';

  @override
  String get memberProfileAddressSearchZipError => '郵便番号は7桁で入力してください。';

  @override
  String get memberProfileAddressSearchEmpty => '該当する住所が見つかりませんでした。';

  @override
  String get memberProfileAddressSearchSelectTitle => '候補から住所を選択';

  @override
  String get memberProfilePrefectureLabel => '都道府県';

  @override
  String get memberProfileCityAddressLabel => '市区町村・番地';

  @override
  String get memberProfileCityAddressHint => '千代田区丸の内1-1-1';

  @override
  String get memberProfileStep3Title => 'Step 3：投資者適合性確認';

  @override
  String get memberProfileStep3Description =>
      '不動産特定共同事業法第25条に基づき、お客様の投資経験等を確認いたします。';

  @override
  String get memberIndustryLabel => '業種';

  @override
  String get memberEmployerLabel => '勤務先';

  @override
  String get memberIndustryIt => 'IT・通信';

  @override
  String get memberIndustryFinance => '金融・保険';

  @override
  String get memberIndustryManufacturing => '製造';

  @override
  String get memberIndustryRetail => '小売・サービス';

  @override
  String get memberIndustryRealEstate => '不動産';

  @override
  String get memberIndustryMedical => '医療・福祉';

  @override
  String get memberIndustryPublic => '官公庁・団体';

  @override
  String get memberIndustryEducation => '教育';

  @override
  String get memberIndustryOther => 'その他';

  @override
  String get memberProfileOccupationLabel => 'ご職業';

  @override
  String get memberProfileAnnualIncomeLabel => '年収';

  @override
  String get memberProfileFinancialAssetsLabel => '金融資産';

  @override
  String get memberProfileInvestmentExperienceLabel => '投資経験（複数選択可）';

  @override
  String get memberProfileInvestmentPurposeLabel => '投資目的';

  @override
  String get memberProfileFundSourceLabel => '投資資金の性質';

  @override
  String get memberProfileFundSourceWarningTitle => 'ご注意ください';

  @override
  String get memberProfileFundSourceWarningStandard =>
      '本商品は元本保証ではなく、出資金の全額を失う可能性があります。余裕資金の範囲内でのご投資をお願いいたします。';

  @override
  String get memberProfileFundSourceWarningHighRisk =>
      '本商品は元本保証ではなく、出資金の全額を失う可能性があります。生活資金や借入金での投資は推奨しておりません。余裕資金の範囲内でのご投資をお願いいたします。';

  @override
  String get memberProfileRiskToleranceLabel => 'リスク許容度';

  @override
  String get memberProfileStep4Title => 'Step 4：本人確認（eKYC）';

  @override
  String get memberProfileStep4Description => '本人確認書類を撮影してください';

  @override
  String get memberProfileDocumentGuideTitle => 'アップロード書類の説明';

  @override
  String get memberProfileDocumentGuideBody =>
      '以下のいずれかの本人確認書類をご提出ください。\n\n① 居住者の方\n・個人番号カード（マイナンバーカード、表面のみ）\n・在留カード\n・特別永住者証明書\n・運転免許証\n\n② 非居住者の方\n・本国政府発行の顔写真付き本人確認書類\n・パスポート（顔写真ページおよび所持人情報ページ）';

  @override
  String get memberProfileDocumentTypeLabel => '書類を選択';

  @override
  String get memberProfilePhotoDocumentTitle => '書類を撮影（表・裏）';

  @override
  String get memberProfilePhotoDocumentDescription => 'タップしてカメラを起動';

  @override
  String get memberProfilePhotoDocumentFrontTitle => '書類を撮影（表面）';

  @override
  String get memberProfilePhotoDocumentFrontDescription => 'タップして表面をアップロード';

  @override
  String get memberProfilePhotoDocumentObliqueTitle => '書類を撮影（斜め）';

  @override
  String get memberProfilePhotoDocumentObliqueDescription =>
      '書類を傾けて、表面と厚みが一緒に写るように撮影してください。';

  @override
  String get memberProfilePhotoDocumentBackTitle => '書類を撮影（裏面）';

  @override
  String get memberProfilePhotoDocumentBackDescription => 'タップして裏面をアップロード';

  @override
  String get memberProfileSelfieTitle => '自撮り写真を撮影';

  @override
  String get memberProfileSelfieDescription => '正面を向いて撮影';

  @override
  String get memberProfileUploadDocumentPending => '書類撮影機能は次の実装で接続します。';

  @override
  String get memberProfileUploadSelfiePending => 'セルフィー撮影機能は次の実装で接続します。';

  @override
  String get memberProfileStep5RealPersonTitle => 'Step 5：実人確認（顔認証）';

  @override
  String get memberProfileStep5RealPersonDescription => 'カメラを使って顔のライブ認証を行います。';

  @override
  String get memberProfileStep5RealPersonSelfieRequired =>
      '先に自撮り写真のアップロードを完了してください。';

  @override
  String get memberProfileStep5Title => 'Step 5：銀行口座登録';

  @override
  String get memberProfileStep5Description => '分配金の振込先を登録してください';

  @override
  String get memberProfileBankRegionLabel => '銀行所在地域';

  @override
  String get memberProfileBankNameLabel => '金融機関名';

  @override
  String get jpBankSearch => '銀行名・金融機関コード・かなで検索';

  @override
  String get jpBranchSearch => '支店名・支店番号・かなで検索';

  @override
  String get jpBankNoMatch => '該当する金融機関がありません。';

  @override
  String get jpBranchManual => '該当する支店がありません。支店名と3桁の支店番号を入力してください。';

  @override
  String get jpSelectBankFirst => '先に金融機関を選択してください';

  @override
  String get memberProfileBankNameHint => '三菱UFJ銀行';

  @override
  String get memberProfileBranchLabel => '支店名';

  @override
  String get memberProfileBranchHint => '丸の内支店';

  @override
  String get memberProfileAccountTypeLabel => '口座種類';

  @override
  String get memberProfileAccountNumberLabel => '口座番号';

  @override
  String get memberProfileAccountNumberHint => '1234567';

  @override
  String get memberProfileAccountHolderLabel => '口座名義（カタカナ）';

  @override
  String get memberProfileAccountHolderHint => 'タナカ タロウ';

  @override
  String get memberProfileNextConsent => '次へ：同意事項の確認';

  @override
  String get memberProfileStep6Title => 'Step 6：同意事項の確認';

  @override
  String get memberProfileStep6Description => '以下の事項をご確認いただき、すべてに同意してください。';

  @override
  String get memberProfileElectronicDeliveryTitle => '書面の電子交付について';

  @override
  String get memberProfileElectronicDeliveryBody =>
      '当社は、不動産特定共同事業法に基づく以下の書面を、紙面ではなく電子的方法（PDFファイルによるアプリ内交付）により交付いたします。';

  @override
  String get memberProfileElectronicDeliveryItem1 => '契約締結前交付書面';

  @override
  String get memberProfileElectronicDeliveryItem2 => '契約締結時交付書面';

  @override
  String get memberProfileElectronicDeliveryItem3 => '財産の管理に関する報告書';

  @override
  String get memberProfileElectronicDeliveryItem4 => '業務及び財産の状況に関する書類';

  @override
  String get memberProfileElectronicDeliveryFootnote =>
      '※ 電子交付の同意は、設定画面からいつでも撤回できます。撤回後は紙面にて書面を郵送いたします。';

  @override
  String get memberProfileElectronicDeliveryConsent => '上記の電子交付方法に同意します';

  @override
  String get memberProfileAntiSocialTitle => '反社会的勢力でないことの確約';

  @override
  String get memberProfileAntiSocialBody =>
      '私は、現在および将来にわたり、暴力団、暴力団員、暴力団準構成員、暴力団関係企業、総会屋、社会運動等標ぼうゴロ、特殊知能暴力集団等の反社会的勢力に該当しないことを表明・確約いたします。';

  @override
  String get memberProfileAntiSocialConsent => '反社会的勢力に該当しないことを確約します';

  @override
  String get memberProfilePrivacyConsent => '個人情報の取扱い・プライバシーポリシーに同意します';

  @override
  String get memberProfileAgreeAndComplete => 'すべてに同意して登録を完了する';

  @override
  String get memberProfileCompletedToast => '本人情報の登録が完了しました。';

  @override
  String get memberProfileSavingProgressMessage => 'アップロード保存中...';

  @override
  String get memberProfilePhotoUploadSuccess => '画像をアップロードしました。';

  @override
  String get memberProfileSelfieUploadBypassedNotice =>
      'テスト環境では自撮り画像のアップロードが未対応のため、このまま次へ進めます。';

  @override
  String get occupationEmployee => '会社員';

  @override
  String get occupationSelfEmployed => '自営業';

  @override
  String get occupationPublicServant => '公務員';

  @override
  String get occupationHomemaker => '主婦/主夫';

  @override
  String get occupationStudent => '学生';

  @override
  String get occupationPensioner => '年金受給者';

  @override
  String get incomeUnder3m => '300万円未満';

  @override
  String get income3to5m => '300万円～500万円未満';

  @override
  String get income5to7m => '500万円～700万円未満';

  @override
  String get income7to10m => '700万円～1000万円未満';

  @override
  String get income5to10m => '500万円～1000万円未満';

  @override
  String get incomeOver10m => '1000万円以上';

  @override
  String get assetsUnder1m => '100万円未満';

  @override
  String get assets1to3m => '100万円～300万円未満';

  @override
  String get assets3to5m => '300万円～500万円未満';

  @override
  String get assets1to5m => '100万円～500万円未満';

  @override
  String get assets5to10m => '500万円～1000万円未満';

  @override
  String get assets10to30m => '1000万円～3000万円未満';

  @override
  String get assetsOver10m => '1000万円以上';

  @override
  String get assetsOver30m => '3000万円以上';

  @override
  String get purposeAssetGrowth => '資産形成（長期的な資産の増加）';

  @override
  String get purposeDividendIncome => '分配金による定期収入';

  @override
  String get purposeIdleFunds => '余裕資金の運用';

  @override
  String get purposeDiversification => 'ポートフォリオの分散';

  @override
  String get fundSourceSurplus => '余裕資金（生活に影響のない資金）';

  @override
  String get fundSourceLivingFunds => '生活資金の一部';

  @override
  String get fundSourceBorrowed => '借入金';

  @override
  String get riskToleranceAcceptLoss => '元本毀損リスクを理解し許容できる';

  @override
  String get riskToleranceLowRisk => '低リスクの投資のみ希望';

  @override
  String get riskToleranceHighRisk => '高リスク・高リターンも許容できる';

  @override
  String get documentTypeDriversLicense => '運転免許証';

  @override
  String get documentTypeMyNumber => 'マイナンバーカード';

  @override
  String get documentTypeResidenceCard => '在留カード';

  @override
  String get documentTypePassport => 'パスポート';

  @override
  String get documentTypeOther => 'その他（個人証明書）';

  @override
  String get accountTypeOrdinary => '普通';

  @override
  String get accountTypeChecking => '当座';

  @override
  String get prefectureTokyo => '東京都';

  @override
  String get prefectureOsaka => '大阪府';

  @override
  String get prefectureKanagawa => '神奈川県';

  @override
  String get prefectureAichi => '愛知県';

  @override
  String get prefectureFukuoka => '福岡県';

  @override
  String get memberProfileExperienceStocks => '株式・ETF';

  @override
  String get memberProfileExperienceMutualFunds => '投資信託';

  @override
  String get memberProfileExperienceRealEstate => '不動産投資';

  @override
  String get memberProfileExperienceRealEstateCrowdfunding => '不動産クラファン/FTK';

  @override
  String get memberProfileExperienceBonds => '債券';

  @override
  String get memberProfileExperienceFxCrypto => 'FX・暗号資産';

  @override
  String get memberProfileExperienceNone => '投資経験なし';

  @override
  String get identityAuthPageTitle => '本人確認';

  @override
  String get identityAuthPageDescription =>
      'セキュリティが必要な操作のために、顔認証で本人確認を完了してください。';

  @override
  String get identityAuthStartAction => '認証を開始';

  @override
  String get identityAuthAlreadyVerified => '本人確認はすでに完了しています。';

  @override
  String get identityAuthVerifySuccess => '本人確認が完了しました。';

  @override
  String get identityAuthVerifyFailed => '本人確認に失敗しました。再度お試しください。';

  @override
  String get identityAuthCollectFailed => '顔の撮影に失敗しました。再度お試しください。';

  @override
  String get identityAuthLivenessNotConfigured => '顔認証機能の設定が未完了です。';

  @override
  String get identityAuthBiometricNotConfigured => '生体認証機能の設定が未完了です。';

  @override
  String get identityAuthSensitiveBlocked => 'この重要な操作を続行できません。';

  @override
  String get identityAuthCameraPermissionRequired => '顔認証を行うにはカメラ権限を許可してください。';

  @override
  String get identityAuthCameraPermissionSettingsRequired =>
      '顔認証を続けるには、システム設定でカメラ権限を許可してください。';

  @override
  String get permissionSettingsTitle => '権限の設定が必要です';

  @override
  String get permissionSettingsCameraMessage =>
      'カメラへのアクセスが無効になっています。システム設定でカメラ権限を許可してください。';

  @override
  String get permissionSettingsPhotosMessage =>
      '写真ライブラリへのアクセスが無効になっています。システム設定で写真へのアクセスを許可してください。';

  @override
  String get permissionSettingsLocationMessage =>
      '位置情報へのアクセスが無効になっています。システム設定で位置情報の利用を許可してください。';

  @override
  String get identityAuthBaiduLicenseMissing => 'Baidu顔認証ライセンスが設定されていません。';

  @override
  String get xAccountServiceName => 'Xアカウント';

  @override
  String get xAccountSettingsTitle => 'Xアカウント連携';

  @override
  String get xAccountStatusDisconnected => '未連携';

  @override
  String get xAccountStatusConnecting => '認証待ち';

  @override
  String get xAccountStatusConnected => '連携済み';

  @override
  String get xAccountConnectAction => 'Xアカウントを連携';

  @override
  String get xAccountSecurityDescription =>
      '認証はX上で行われます。StellaViaがXのパスワードを取得することはなく、認証トークンはサーバーで安全に管理されます。';

  @override
  String get xAccountAuthorizationOpenFailed => 'Xの認証画面を開けませんでした。';

  @override
  String get xAccountConnectionFailed => 'Xアカウントの連携状態を更新できませんでした。';

  @override
  String get xAccountConnectedNotice => 'Xアカウントを連携しました。';

  @override
  String get xAccountDisconnectAction => '連携解除';

  @override
  String get xAccountDisconnectConfirmTitle => 'Xアカウントの連携を解除しますか？';

  @override
  String get xAccountDisconnectConfirmBody =>
      '解除すると、KIZUNARKで投稿した内容をXへ同期できなくなります。後から再連携できます。';

  @override
  String get xAccountDisconnectedNotice => 'Xアカウントの連携を解除しました。';

  @override
  String get xAccountDisconnectFailed => 'Xアカウントの連携を解除できませんでした。';

  @override
  String get kizunarkXConnectionPromptTitle => 'Xアカウントを連携しますか？';

  @override
  String get kizunarkXConnectionPromptBody =>
      'Xを連携すると、StellaViaアプリ内のKIZUNARKで投稿する内容を任意でXにも同期できます。投稿ごとに同期するかどうかを選択できます。';

  @override
  String get kizunarkXConnectionLaterAction => '今はしない';

  @override
  String get kizunarkXConnectionAction => 'Xを連携';

  @override
  String get kizunarkXSyncLabel => 'Xにも同期';

  @override
  String get kizunarkXSyncConnectedDescription => '今回の投稿を連携済みのXアカウントにも投稿します。';

  @override
  String get kizunarkXSyncDisconnectedDescription => 'Xアカウントを連携すると同期できます。';

  @override
  String get commonCopy => 'コピー';

  @override
  String get inviteFriendsTitle => '友達を招待';

  @override
  String get inviteFriendsHeroTitle => 'StellaViaに招待しよう';

  @override
  String get inviteFriendsHeroDescription => '友達を招待して、投資で素敵な旅を体験しましょう。';

  @override
  String get inviteFriendsCountLabel => 'これまでに招待した友達';

  @override
  String get inviteFriendsCodeLabel => '招待コード';

  @override
  String get inviteFriendsCodeDescription => '会員登録時に入力する招待コードです。';

  @override
  String get inviteFriendsLinkLabel => '招待リンク';

  @override
  String get inviteFriendsLinkDescription => 'こちらのURLから会員登録できます。';

  @override
  String get inviteFriendsCodeCopied => '招待コードをコピーしました。';

  @override
  String get inviteFriendsLinkCopied => '招待リンクをコピーしました。';

  @override
  String get inviteFriendsShareAction => '友達にシェア';

  @override
  String get inviteFriendsShareHint => '送信先のアプリを選んで、友達に招待を送りましょう。';

  @override
  String get inviteFriendsShareTitle => 'StellaViaへの招待';

  @override
  String inviteFriendsShareMessage(String inviteCode, String inviteLink) {
    return 'StellaViaで一緒に、新しい体験を楽しみませんか？\n\n招待コード：$inviteCode（StellaVia Appでの会員登録時に入力）\n登録はこちら：$inviteLink';
  }

  @override
  String get inviteFriendsShareUnavailable => 'この端末では共有機能を利用できません。';

  @override
  String get inviteFriendsLoadErrorTitle => '招待情報を読み込めませんでした';

  @override
  String get inviteFriendsLoadErrorDescription => '通信状況を確認して、もう一度お試しください。';

  @override
  String get inviteFriendsForbiddenTitle => '友達招待を利用できません';

  @override
  String get inviteFriendsForbiddenDescription =>
      'ご利用中のアカウントには、友達招待機能の利用権限がありません。';

  @override
  String get inviteFriendsReturnToSettings => '設定に戻る';

  @override
  String get inviteFriendsRequestErrorTitle => '招待情報を表示できません';

  @override
  String get inviteFriendsRequestErrorDescription =>
      '招待サービスを一時的に利用できません。時間をおいてもう一度お試しください。';

  @override
  String homeMemberGreeting(String name) {
    return '$name、こんにちは';
  }

  @override
  String get homeMemberIntro => '運用状況と宿主マイルを、ここから確認できます。';

  @override
  String get homeMemberHeroTitle => '投資が、旅になる。';

  @override
  String get homeMemberHeroBody => '宿主マイルで、次の旅をもっと身近に。';

  @override
  String get homeQuickActionsTitle => 'すぐにできること';

  @override
  String get homeFindFunds => 'ファンドを探す';

  @override
  String get homeFindHotels => 'ホテルを探す';

  @override
  String get homeHostMiles => '宿主マイル';

  @override
  String get homeMembershipExample => '以下の会員情報・数値は表示例';

  @override
  String get homeViewReservations => '予約を確認';

  @override
  String get homeViewHeldFunds => '保有ファンドを確認';

  @override
  String get homeBookWithMiles => '宿主マイルで予約';

  @override
  String get homeGuestBenefitsTitle => '宿主優待';

  @override
  String get homeGuestBenefitsBody => '未来のゆとりも、今の楽しみも。';

  @override
  String get bannerFeatures => 'サービス特徴';

  @override
  String get featuresInvestmentKicker => 'Why STELLAVIA — Investment';

  @override
  String get featuresStayKicker => 'Why STELLAVIA — Hotel Stay';

  @override
  String get featuresFaqEyebrow => 'FAQ';

  @override
  String get featuresDetailTitle => 'STELLAVIAのサービス特徴';

  @override
  String get featuresFuture1Title => '1口1万円から、\nホテルの宿主になる';

  @override
  String get featuresFuture1Body =>
      '1口1万円から宿主ファンドへ投資可能。まとまった資金がなくても、少額からホテルへの投資をはじめられます。';

  @override
  String get featuresFuture2Title => '日々の売買判断にとらわれず、\n未来の資産を育てる';

  @override
  String get featuresFuture2Body =>
      '想定利回りと運用期間を募集時に明確にしているため、日々の相場を見て売買を判断する必要がなく、中長期の資産形成を目指せます。';

  @override
  String get featuresFuture3Title => '手数料無料で、\n途中売却も可能';

  @override
  String get featuresFuture3Body =>
      '毎月配当を受け取りながら、手数料無料で途中売却も可能。ライフプランの変化にあわせて、柔軟に投資計画が立てられます。';

  @override
  String get featuresFutureNote =>
      '※ 利回りと運用期間は想定であり、将来の運用成果を保証するものではありません。\n※ 不動産市況などの要因で、損益が変動することがあります。\n※ 毎月配当は、インカムゲイン型の対象ファンドに限ります。分配は、ファンドに利益が生じた場合に行われます。\n※ 売却は買い手が見つかった場合にのみ可能となります。換金保証ではありません。\n※ 無料となるのは、当社が受領する譲渡手数料です。';

  @override
  String get featuresNow1Title => '持っているだけで、\n宿主マイルが毎月貯まる';

  @override
  String get featuresNow1Body =>
      '宿主ファンドの運用残高に応じて、宿泊に使える「宿主マイル」を毎月獲得。ランクによって、獲得率や予約可能期間が変わります。';

  @override
  String get featuresNow2Title => '宿主マイルで、\nホテルを予約する';

  @override
  String get featuresNow2Body =>
      '貯まった宿主マイルを使って、STELLAVIAのホテルを予約。運用によるリターンだけでなく、旅という体験で今も楽しめます。';

  @override
  String get featuresNow3Title => '予約したホテルに、\n泊まって体験する';

  @override
  String get featuresNow3Body =>
      '自分が投資したホテルや予約したホテルに実際に宿泊。数字や写真だけではわからないホテルの魅力を、自分自身でリアルに体験できます。';

  @override
  String get featuresNowNote =>
      '※ 宿主マイル制度の内容は、今後変更となる場合があります。\n※ 現在のランクやマイル獲得率は、マイページをご確認ください。';

  @override
  String get featuresFaqTitle => 'よくあるご質問';

  @override
  String get featuresFaqCta => 'FAQ一覧へ';

  @override
  String get featuresFaq1Q => 'STELLAVIAはどのようなサービスですか？';

  @override
  String get featuresFaq1A =>
      'ホテルを対象とした宿主ファンドに、1口1万円から投資できるサービスです。運用による配当に加えて、運用残高に応じて宿泊に使える「宿主マイル」が貯まる『宿主優待』が最大の特徴です。';

  @override
  String get featuresFaq2Q => '宿主登録（会員登録）に費用はかかりますか？';

  @override
  String get featuresFaq2A => '宿主登録は無料です。';

  @override
  String get featuresFaq3Q => 'いくらから投資できますか？';

  @override
  String get featuresFaq3A => '1口1万円から投資できます。';

  @override
  String get featuresFaq4Q => '宿主マイルはどのように貯まりますか？';

  @override
  String get featuresFaq4A =>
      '運用残高（すべてのファンドの合計）に、宿主ランクごとの獲得率（月0.5〜0.6％）をかけた宿主マイルが、毎月貯まります。';

  @override
  String get featuresFaq5Q => '宿主マイルでの予約方法を教えてください。';

  @override
  String get featuresFaq5A =>
      'マイページの「泊まれるホテル」から、空室がある日の中から日付・人数・客室を選んでご予約ください。宿主マイルを消費した時点で予約が確定し、予約確認のメールがすぐに届きます。';

  @override
  String get featuresReturnsFutureH => '運用によるリターンを狙う';

  @override
  String get featuresReturnsFutureBody =>
      '想定年利回り6〜10%の宿主ファンドへ投資。日々の相場を見て売買を判断する必要がなく、中長期の資産形成を目指せます。';

  @override
  String get featuresReturnsFutureNote =>
      '※想定年利回りは、募集する宿主ファンドごとに異なります。将来の運用成果を保証するものではありません。\n※不動産市況などの要因で、損益が変動することがあります。';

  @override
  String get featuresReturnsNowH => '宿主マイルで旅に出る';

  @override
  String get featuresReturnsNowBody =>
      '貯まった宿主マイルを使って、STELLAVIAのホテルを予約。旅という体験で今も楽しめます。';

  @override
  String get benefitsStoriesEn => 'EARNING MILEAGE';

  @override
  String get benefitsStory1Label => 'STORY 01';

  @override
  String get benefitsStory1TagAmount => '投資額 10万円';

  @override
  String get benefitsStoryTerm => '運用期間 12ヶ月';

  @override
  String get benefitsStory1Step2Sub => '運用中';

  @override
  String get benefitsStory2Label => 'STORY 02';

  @override
  String get benefitsStory2TagAmount => '投資額 10万円＋100万円';

  @override
  String get benefitsStory2RankUp => 'RANK UP ↑';

  @override
  String get benefitsStepEndSub => '運用終了';

  @override
  String get benefitsResultRankLabel => 'ランク';

  @override
  String get benefitsAssetLabel => '運用資産';

  @override
  String get benefitsMilesUnit => 'マイル';

  @override
  String get benefitsFundA => 'ファンドA';

  @override
  String get benefitsFundB => 'ファンドB';

  @override
  String get benefitsSimEyebrow => 'SIMULATION';

  @override
  String get benefitsSimLead => '投資額を入力すると、もらえる配当と貯まる宿主マイルの目安がわかります。';

  @override
  String get benefitsStoriesJp => '宿主マイル獲得のイメージ';

  @override
  String get benefitsStoriesLead =>
      '投資の仕方によって、貯まる宿主マイルとランクがどう変わるのか。2つの例でご紹介します。';

  @override
  String get benefitsStoriesNote => '※ 獲得マイルは目安です。ランク・獲得率は運用残高により変わります。';

  @override
  String get benefitsTotalMilesLabel => '累計獲得マイル';

  @override
  String get benefitsMonth1Full => '1ヶ月目';

  @override
  String get benefitsMonth6Full => '6ヶ月目';

  @override
  String get benefitsMonth12Full => '12ヶ月目';

  @override
  String get benefitsMilesPerMonth => 'マイル／月';

  @override
  String get benefitsStory1Title => '10万円から、まずはじめてみる';

  @override
  String get benefitsStory2Title => '追加投資で、ランクアップ';

  @override
  String get benefitsStory1Step1Action => '10万円を投資';

  @override
  String get benefitsStory1Step2Action => '毎月マイルが貯まる';

  @override
  String get benefitsStory1Step3Action => '10万円＋運用益';

  @override
  String get benefitsStory2Step2Action => '100万円を追加投資';

  @override
  String get benefitsStory2Step3Action => '110万円＋運用益';

  @override
  String get benefitsAfter12Months => 'AFTER 12 MONTHS';

  @override
  String get homeLearnService => 'サービス詳細を見る';

  @override
  String get homeSimulationTitle => 'いくら投資すると、何泊できる？';

  @override
  String get homeRankTitle => '投資するほど、旅がひろがる。';

  @override
  String get homeRankDetails => 'ランク制度を詳しく見る';

  @override
  String get homeRegisterFree => '無料で会員登録';

  @override
  String get homeFeaturePreparing => 'ただいま準備中です。';

  @override
  String get homeMilesUnavailable => '宿主マイル残高を取得できません。';

  @override
  String get homeMemberEyebrow => 'YADONUSHI MEMBER';

  @override
  String get homeGuestEyebrow => 'やどぬし';

  @override
  String get homeSimulationEyebrow => 'MILE SIMULATION';

  @override
  String get homeRankEyebrow => 'RANK';

  @override
  String get homeServiceTitle => '宿主優待について';

  @override
  String get homeServiceAboutEyebrow => 'WHY STELLAVIA';

  @override
  String get homeServiceAboutTitle => '未来のゆとりも、今の楽しみも。';

  @override
  String get homeServiceVideoPending => '動画準備中';

  @override
  String get homeServiceAboutBody =>
      '将来のために今を我慢するのではなく、資産を育てながら、家族やパートナー、大切な人との“今”の時間も楽しむ。宿主ファンドへの投資で、運用によるリターンに加えて、ホテルの宿泊に使える「宿主マイル」が貯まる『宿主優待』。それが、STELLAVIAが提案する新しい投資のかたちです。';

  @override
  String get homeServiceBenefitsEyebrow => 'HOST BENEFITS';

  @override
  String get homeServiceBenefitsTitle => '宿主優待で、旅に出る';

  @override
  String get homeServiceBenefitsBody =>
      '『宿主優待』は、宿主ファンドの運用残高に応じて「宿主マイル」が毎月貯まる、宿主だけの特典。貯まった「宿主マイル」でSTELLAVIAのホテルを予約し、旅に出る。投資を続けるほど、旅の選択肢や自由度が増えていく。それが、STELLAVIAが提案する『宿主優待』です。';

  @override
  String get homeServiceReturnsEyebrow => 'TWO RETURNS';

  @override
  String get homeServiceReturnsTitle => '投資から、ふたつのリターンを。';

  @override
  String get homeServiceFutureEyebrow => 'FUTURE';

  @override
  String get homeServiceFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get homeServiceFinancialTitle => '投資が、未来を育てる';

  @override
  String get homeServiceFinancialBody =>
      '宿主ファンドには1口1万円から投資できます。ファンドごとの想定利回りと運用期間を確認してお選びください。将来の運用成果を保証するものではありません。';

  @override
  String get homeServiceNowEyebrow => 'NOW';

  @override
  String get homeServiceExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get homeServiceExperienceTitle => '旅が、今を豊かにする';

  @override
  String get homeServiceExperienceBody =>
      '貯まった宿主マイルを使って、STELLAVIAのホテルを予約。運用によるリターンだけでなく、旅という体験で今も楽しめます。';

  @override
  String get homeRankDetailTitle => '投資するほど、旅がひろがる。';

  @override
  String get homeRankDetailBody =>
      '運用残高に応じた5段階のランク。ランクが上がるほど、宿主マイルの獲得率だけでなく、宿泊の予約可能期間が広がり、宿主マイルの有効期限も延びます。続けるほど、旅がもっと自由になる設計です。';

  @override
  String get homeRankEligibilityNote =>
      '※表示の運用残高は保有ファンド全体の合計です。ランク判定と宿主マイル付与は、2026年12月1日以降に募集を開始したファンドへの投資額のみで算定します（2026年12月1日前に募集開始したファンドは対象外）。';

  @override
  String get homeRankDraftNotice =>
      '内部検討用・仮案｜獲得率は未公開です。制度・条項は法令等の確認後に確定し、数値・条件は変更となる場合があります。';

  @override
  String get homeRankProvisionalLabel => '宿主ランク（仮）';

  @override
  String get homeRankInvestmentLabel => '運用残高';

  @override
  String get homeRankRegularRange => '50万円未満';

  @override
  String get homeRankBronzeRange => '50万円以上〜200万円未満';

  @override
  String get homeRankSilverRange => '200万円以上〜500万円未満';

  @override
  String get homeRankGoldRange => '500万円以上〜1,000万円未満';

  @override
  String get homeRankMasterRange => '1,000万円以上';

  @override
  String get homeRankRateLabel => '宿主マイル獲得率（月次）';

  @override
  String get homeRankValidityLabel => '宿主マイル有効期限';

  @override
  String get homeRankBookingLabel => '宿泊予約';

  @override
  String get homeRankAdvanceLabel => '宿泊予約期間（チェックイン）';

  @override
  String get homeRankRoomsLabel => '同時予約保有数';

  @override
  String homeRankMonths(int count) {
    return '$countヶ月';
  }

  @override
  String homeRankAdvanceMonths(int count) {
    return '$countヶ月前から';
  }

  @override
  String homeRankRooms(int count) {
    return '$count室まで';
  }

  @override
  String get homeServiceStartEyebrow => 'HOW TO START';

  @override
  String get homeServiceStartTitle => 'STELLAVIAの始め方';

  @override
  String get homeServiceStep1Title => '無料で宿主登録';

  @override
  String get homeServiceStep1Body => 'スマホひとつで、いつでもどこでもかんたんに会員登録（宿主登録）できます。';

  @override
  String get homeServiceStep2Title => '宿主ファンドを選ぶ';

  @override
  String get homeServiceStep2Body => '想定利回りや運用期間などを確認し、投資する宿主ファンドを選びます。';

  @override
  String get homeServiceStep3Title => '宿主マイルを貯める';

  @override
  String get homeServiceStep3Body => '運用残高を基準として、各ランクに応じた宿主マイルが毎月貯まります。';

  @override
  String get homeServiceStep4Title => 'ホテルに泊まる';

  @override
  String get homeServiceStep4Body => '貯まった宿主マイルを使って、STELLAVIAのホテルを予約します。';

  @override
  String get homeServiceMemberNote => 'すでに本会員の方は、そのままファンドをお選びいただけます。';

  @override
  String get hotelHomeTitle => 'ホテル';

  @override
  String get hotelHomeDatesGuests => '宿泊日・人数';

  @override
  String get hotelHomeArea => 'エリア';

  @override
  String hotelHomeResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '空室のあるホテル　$countString件';
  }

  @override
  String get hotelMilesEntryDescription => 'ランク・残高に応じて対象ホテルを予約できます';

  @override
  String get hotelMilesTitle => '宿主マイルで泊まる';

  @override
  String get hotelMilesDescription => '会員ランクに応じた対象ホテル・日程をご案内します。';

  @override
  String get hotelMilesPreview => 'デザインプレビュー · 表示データはサンプルです。予約はまだできません。';

  @override
  String get hotelMilesRooms => 'あと予約できる室数';

  @override
  String hotelMilesRoomValue(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 室';
  }

  @override
  String get hotelMilesAdvanceNotice =>
      'BRONZEの方は、チェックイン日の3ヶ月前からご予約いただけます。期間外の日付は選択できません。';

  @override
  String get hotelMilesEligibleHotels => '対象ホテル';

  @override
  String hotelMilesEligibility(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '宿主マイルで対象 · 必要マイル $countString / 泊';
  }

  @override
  String get hotelMilesSelectHotel => 'このホテルを選ぶ';

  @override
  String hotelMilesPerNight(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString マイル/泊';
  }

  @override
  String get hotelMilesChoose => 'ホテルと日程を選ぶ';

  @override
  String get hotelMilesSampleName => '白馬 MIZUHO';

  @override
  String get hotelMilesSampleLocation => '白馬・長野';

  @override
  String get homeDataLoadError => 'データを更新できませんでした。';

  @override
  String homeMilesBalanceLabel(String balance) {
    return '利用可能な宿主マイル：$balance';
  }

  @override
  String homeRankRangeBetween(String minimum, String maximum) {
    return '$minimum ～ $maximum';
  }

  @override
  String homeRankRangeFrom(String minimum) {
    return '$minimum以上';
  }

  @override
  String get homeRankLabel => '宿主ランク';

  @override
  String get homeRankRulesEmpty => 'ランク情報を取得できませんでした。';

  @override
  String get simResultTitle => 'シミュレーション結果';

  @override
  String get simHotelPriceNote =>
      '※ 表示の必要マイル数は、今後1年以内にご予約可能な日程のうち最も低い目安です。宿泊日・客室等により実際の必要マイルは変動します。';

  @override
  String get simResultEyebrow => 'RESULT';

  @override
  String get simReadyToRun => '条件を入力して\n「シミュレーションする」を押すと、\n配当と宿主優待の目安が表示されます。';

  @override
  String get simConditionsChanged => '条件が変更されています。再度シミュレーションしてください。';

  @override
  String get simRunAction => 'シミュレーションする';

  @override
  String get simPointsHotelsTitle => '今のマイルで泊まれるホテル';

  @override
  String get simPointsHotelsEmpty => '今のマイルで泊まれるホテルはありません';

  @override
  String simPointsHotelStay(String points, int nights) {
    return '1泊 $points マイル〜 · 約$nights泊';
  }

  @override
  String get simFundTermsUnavailable => 'ファンドの試算条件を取得できませんでした。';

  @override
  String get simTitle => 'シミュレーション';

  @override
  String get simInvestment => '投資金額';

  @override
  String get simTenThousandYen => '万円';

  @override
  String get simAmountMinimum => '1万円（1口）';

  @override
  String get simAmountMaximum => '5,000万円';

  @override
  String get simAnnualRate => '想定利回り（年率）';

  @override
  String get simTerm => '運用期間';

  @override
  String get simMonthsUnit => 'ヶ月';

  @override
  String get simDividendType => '配当タイプ';

  @override
  String get simIncome => 'インカム型';

  @override
  String get simCapital => 'キャピタル型';

  @override
  String get simMonthlyPayment => '毎月配当';

  @override
  String get simMaturityPayment => '満期一括';

  @override
  String get simMonthlyDividend => '毎月の配当';

  @override
  String get simTermDividend => '配当（満期一括）';

  @override
  String get simTotalReceived => 'トータル受取額';

  @override
  String get simEarnedMiles => '累計獲得マイル';

  @override
  String simMiles(String value) {
    return '$value マイル';
  }

  @override
  String get simEstimateNote =>
      '※ 利回りと運用期間は想定であり、将来の運用成果を保証するものではありません。\n※ 宿主マイル制度の内容は、今後変更となる場合があります。\n※ 本シミュレーションは概算です。宿泊に必要なマイル数は、現在のレートによる目安であり、ホテル・時期により変動します。\n※ 表示されるランクと獲得できる宿主マイルは、初めて投資する場合の目安です。現在のランクやマイル獲得率は、マイページをご確認ください。';

  @override
  String get simRegister => '無料で会員登録して始める';

  @override
  String get simTotalDividend => '累計配当';

  @override
  String get simFinancialTitle => '配当';

  @override
  String get simExperienceTitle => '宿主優待';

  @override
  String get simRank => 'ランク';

  @override
  String get simMonthlyRateLabel => '月次';

  @override
  String get simMonthlyMiles => '毎月獲得マイル';

  @override
  String get simTiming => '受取タイミング';

  @override
  String simTimingIncome(int months) {
    return '毎月受取＋元本は$monthsヶ月後に償還';
  }

  @override
  String simTimingCapital(int months) {
    return '全額$monthsヶ月後（元本＋配当）';
  }

  @override
  String get simFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get simExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get hotelMilesLogin => 'ログインして宿主優待を確認';

  @override
  String get hotelMilesBookingPending => 'ホテル一覧を確認できます。宿主マイルでの予約手続きは準備中です。';

  @override
  String get hotelMilesDateIneligible => 'この日程は対象外';

  @override
  String get hotelMilesDateEligible => '選択した日程は宿主マイルの対象です';

  @override
  String get hotelMilesRequiredUnknown => '必要マイル：—';

  @override
  String hotelMilesAdvanceMonths(int months) {
    return 'チェックイン日の$monthsヶ月前から予約可能なランクです。';
  }

  @override
  String get hotelMilesLoadMore => 'さらに読み込む';

  @override
  String get myPageChartAssets => '資産';

  @override
  String get myPageChartAvailable => '利用可能残高';

  @override
  String get myPageChartCashHint => '入出金・投資に使える待機資金';

  @override
  String get hostManageDividendYenUnit => '(単位: 円)';

  @override
  String get myPageChartDividendUnit => '(単位: 千円)';

  @override
  String get myPageChartMilesBalance => '宿主マイル残高';

  @override
  String get myPageMilesHistoryUnit => 'mile';

  @override
  String get manageTierRoomsHint => '※同時に予約できる室数の上限です。チェックアウト後、予約できる室数が戻ります。';

  @override
  String manageMilesPrevMonth(String ym) {
    return '$ym（前月分）';
  }

  @override
  String manageMilesThisMonth(String ym) {
    return '$ym（今月分）';
  }

  @override
  String manageMilesNextMonth(String ym) {
    return '$ym（来月分）';
  }

  @override
  String get manageMilesEarnedDone => '宿主マイル（獲得済み）';

  @override
  String get manageMilesEarnedPlan => '宿主マイル（獲得予定）';

  @override
  String get manageMilesCumulative => '累計獲得宿主マイル';

  @override
  String get manageTierCumulativeMiles => '累計獲得マイル';

  @override
  String get myPageMilesHistoryLink => 'マイル履歴';

  @override
  String get myPageMilesHistoryTitle => '宿主マイル履歴';

  @override
  String myPageMilesHistoryCount(int count) {
    return '最新の$count件';
  }

  @override
  String get myPageMilesHistoryEmpty => 'マイル履歴がありません';

  @override
  String get myPageMilesHistoryError => 'マイル履歴の取得に失敗しました';

  @override
  String get myPageMilesHistoryFirstInvestEarn => '初回ファンドキャンペーン';

  @override
  String get myPageMilesHistoryFirstIdentifyEarn => '投資家登録キャンペーン';

  @override
  String get myPageMilesHistoryRefund => '返還';

  @override
  String get myPageMilesHistoryEarn => '獲得';

  @override
  String get myPageMilesHistoryUse => '利用';

  @override
  String get myPageMilesHistoryExpired => '失効';

  @override
  String get myPageMilesHistoryOther => 'その他';

  @override
  String get hostMilesNoExpiry => '無期限';

  @override
  String myPageMilesHistoryExpiryDate(String date) {
    return '有効期限：$date';
  }

  @override
  String get myPageMilesHistoryNext => '次へ';

  @override
  String get myPageMilesHistoryPrev => '前へ';

  @override
  String get hostManageFundExpectDisclaimer => '*将来の償還・配当を保証するものではありません。';

  @override
  String get hostManageFundExpectPrincipalUnit => '(単位: 万円)';

  @override
  String get hostManageResidencyUnknown => '居住区分を確認できないため、振込先口座を表示できません。';

  @override
  String get hostManageOverseasBankEmpty => 'このファンドには海外送金用の口座が登録されていません。';

  @override
  String get hostManageFundBankEmpty => '振込先口座情報がありません';

  @override
  String get hostManageBankFee =>
      '※振込手数料はお客様のご負担となります。手数料差引き後に入金額が不足しないよう、十分ご注意のうえお振込みください。';

  @override
  String get hostManageFundTabApplying => '応募中';

  @override
  String get hostManageFundTabPending => '入金前';

  @override
  String get hostManageFundTabBeforeOperation => '運用前';

  @override
  String get hostManageFundEmptyBeforeOperation => '運用前のファンドはありません';

  @override
  String get hostManageFundTabRunning => '運用中';

  @override
  String get hostManageFundTabRedeem => '償還・配当予定';

  @override
  String get hostManageFundTabDividend => '配当実績';

  @override
  String get hostManageFundEmptyHint => '宿主ファンド一覧から、気になるファンドに応募できます。';

  @override
  String get hostManageFundPendingHint => '応募後の入金待ち案件がここに表示されます。';

  @override
  String get hostManageFundWithdraw => '申込を撤回';

  @override
  String get hostManageFundOperatingUnits => '運用口数';

  @override
  String get hostManageFundDistribution => '分配明細';

  @override
  String get hostManageFundEmptyApplying => '応募中のファンドはありません';

  @override
  String get hostManageFundEmptyPending => '入金待ちのファンドはありません';

  @override
  String get hostManageFundEmptyRunning => '運用中のファンドはありません';

  @override
  String get hostManageFundEmptyDividend => '配当実績はありません';

  @override
  String get hostManageFundExpectTotal => '合計';

  @override
  String get hostManageFundExpectPrincipal => '償還予定額';

  @override
  String get hostManageFundExpectBenefit => '配当予定額';

  @override
  String get hostManageFundThisMonth => '今月';

  @override
  String get hostManageFundNextMonth => '来月';

  @override
  String get hostManageFundBankAccount => '振込先口座';

  @override
  String get hostManageFundBankConfirm => '振込先口座を確認';

  @override
  String get hostManageFundDepositDue => '入金期限';

  @override
  String get hostManageFundDividendDate => '日付';

  @override
  String get hostManageFundDividendAmount => '配当額';

  @override
  String get hostManageFundDividendReceived => '入金額';

  @override
  String get hostManageFundDividendReceivedHint => '配当額から源泉徴収税額を引いた金額です。';

  @override
  String get hostManageFundYieldFloating => '変動所得';

  @override
  String hostManageFundYieldFixedFloating(String pct) {
    return '$pct% ＋ 変動所得';
  }

  @override
  String get hostManageFundMonthUnit => 'ヶ月';

  @override
  String get hostManageFundApplyAmount => '応募額';

  @override
  String get hostManageFundApplyUnits => '応募口数';

  @override
  String get hostManageFundExpectRange1y => '未来1年間';

  @override
  String get hostManageFundExpectRange3y => '未来3年間';

  @override
  String get hostManageFundExpectRange5y => '未来5年間';

  @override
  String get hostManageFundName => 'ファンド名';

  @override
  String get hostManageFundYield => '想定利回り';

  @override
  String get hostManageFundPeriod => '運用期間';

  @override
  String get hostManageGoFundList => '宿主ファンド一覧へ';

  @override
  String get myPageChartOperating => '運用残高';

  @override
  String get myPageChartDividends => '累計配当額';

  @override
  String get myPageChartMiles => '宿主マイル';

  @override
  String get myPageChartMileUnit => 'マイル';

  @override
  String get myPageChartYenUnit => '円';

  @override
  String get myPageChartRange => '表示期間';

  @override
  String myPageChartYears(int years) {
    return '直近$years年間';
  }

  @override
  String get myPageChartLoadFailed => 'データを取得できませんでした';

  @override
  String get myPageChartEmpty => 'この期間のデータはありません';

  @override
  String get myPageRankAbout => 'ランクについて';

  @override
  String get myPageMembershipMonthlyRate => 'マイル獲得率（月間）';

  @override
  String get myPageRankAumNote => '（2026/11以前の出資分は除く）';

  @override
  String get myPageRankRate => 'マイル獲得率';

  @override
  String get myPageRankMax => '最高ランクに到達しています';

  @override
  String get myPageNextRankTitle => '次のランクアップまで';

  @override
  String get myPageNextRankBalance => '運用残高あと';

  @override
  String get myPageAssetMenu => '資産・投資の管理';

  @override
  String get myPageSupportMenu => '会員情報・サポート';

  @override
  String get myPageAccountSettings => '口座・カード・セキュリティ設定';

  @override
  String get myPageFaqContact => 'よくあるご質問・お問い合わせ';

  @override
  String get myPageIdentityDone => '本人確認済み';

  @override
  String get myPageIdentityIncomplete => '本人確認 未完了';

  @override
  String get myPageRankGap => '次のランクアップまで 運用残高あと';

  @override
  String get myPageRankRoomUnit => '室';

  @override
  String get myPageRankBooked => '予約中';

  @override
  String get myPageRankExpiring => 'まもなく失効';

  @override
  String get myPageRankExpiryTitle => '失効予定の宿主マイル';

  @override
  String get myPageRankExpiryEmpty => '失効予定の宿主マイルはありません。';

  @override
  String get mainTabBookings => '宿泊管理';

  @override
  String myPageAssetGreeting(String name) {
    return '$nameの資産状況';
  }

  @override
  String get myPageAssetHelper => '総資産と宿主マイルをまとめて確認できます。';

  @override
  String get myPageHideAmounts => '金額を非表示';

  @override
  String get myPageShowAmounts => '金額を表示';

  @override
  String get hotelManagementUnpaidOrders => 'お支払い待ちの予約';

  @override
  String get hotelManagementNoUnpaidOrders => 'お支払い待ちの予約はありません';

  @override
  String get hotelManagementConcurrent => 'マイルで同時予約';

  @override
  String hotelManagementRoomQuota(String used, String max) {
    return '$used / $max 室';
  }

  @override
  String get hotelManagementCapacity => '同時予約保有数';

  @override
  String get hotelManagementCapacityHint => '現在のランクで予約できる上限';

  @override
  String get hotelManagementNextTrip => '次の旅を予約する';

  @override
  String get hotelManagementNextTripHint => '宿主マイルが使えるホテルを探す';

  @override
  String get hotelManagementLoadFailed => '予約室数を取得できませんでした';

  @override
  String get hotelDetailMilesQuoteAfterSelection => '選択後に合計マイルを確認';

  @override
  String get hotelDetailDecreaseRoom => '客室を減らす';

  @override
  String get hotelDetailIncreaseRoom => '客室を追加';

  @override
  String get hotelDetailSelection => '選択中';

  @override
  String get hotelDetailRequiredMiles => '必要マイル合計';

  @override
  String get hotelDetailStayTotal => '宿泊料金合計';

  @override
  String get hotelDetailEstimatedMiles => '予約後の宿主マイル（見込み）';

  @override
  String get hotelDetailEstimatedRooms => '予約後の予約可能室数（見込み）';

  @override
  String hotelRoomExtraGuests(int count) {
    return '追加 $count 名';
  }

  @override
  String hotelRoomExtraGuestsMiles(int count, String miles) {
    return '追加 $count 名、+$miles マイル';
  }

  @override
  String get hotelDetailNoVacancy => '満室';

  @override
  String get hotelDetailRoomAllowanceUsed => '予約可能室数の残りは0室です';

  @override
  String hotelDetailMilesShortfall(String amount) {
    return 'あと $amount マイル必要です。';
  }

  @override
  String get hotelDetailEstimateNotice => '表示は見込みです。実際のマイル・室数は予約確定時に反映されます。';

  @override
  String get hotelBookWithoutMiles => 'マイルを使わずに予約する';

  @override
  String get hotelAcceptCancellationPolicy => 'キャンセルポリシーに同意する';

  @override
  String get hotelCancellationPolicyUnavailable => 'キャンセルポリシーを取得できませんでした。';

  @override
  String get hotelDetailMilesInsufficient => '宿主マイルが不足しています。';

  @override
  String get hotelDetailRoomsInsufficient => '予約可能室数を超えています。';

  @override
  String get hotelDetailMilesUnavailable => 'この条件のマイル見積もりは取得できません。';

  @override
  String get hotelDetailMilesPending => 'マイル予約手続きは準備中';

  @override
  String get hotelDetailProceed => '予約へ進む';

  @override
  String get hotelDetailRoomsHeading => 'ROOMS';

  @override
  String get hotelSortNone => '選択しない';

  @override
  String hotelMilesReferenceStayFrom(String count) {
    return '$count マイル〜';
  }

  @override
  String hotelMilesReferenceStay(String count) {
    return '$count マイル';
  }

  @override
  String get hotelQuoteAssigning => '宿泊人数を割り当てています…';

  @override
  String get hotelQuoteCalculating => '合計マイルを計算しています…';

  @override
  String get hotelQuoteFailed => 'マイル見積もりを取得できませんでした。再試行してください。';

  @override
  String get myPageShortcutSummary => 'サマリー';

  @override
  String get myPageShortcutFunds => '宿主ファンド管理';

  @override
  String get myPageShortcutMiles => '宿主マイル管理';

  @override
  String get myPageShortcutDocuments => '各種書類';

  @override
  String get secondaryMarketManage => '売買管理';

  @override
  String get secondaryMarketPurchases => '購入申込';

  @override
  String get secondaryMarketSales => '出品一覧';

  @override
  String get secondaryMarketApplicationDetail => '購入申込詳細';

  @override
  String get secondaryMarketApplications => '購入申込一覧';

  @override
  String get secondaryMarketNoApplications => '購入申込はありません';

  @override
  String get secondaryMarketLoadMore => 'もっと見る';

  @override
  String get secondaryMarketRefresh => '状態を更新';

  @override
  String get secondaryMarketStateSubmitted => '審査待ち';

  @override
  String get secondaryMarketStateRejected => '否認';

  @override
  String get secondaryMarketStatePayment => '入金確認待ち';

  @override
  String get secondaryMarketStateCompleted => '購入完了';

  @override
  String get secondaryMarketStateExpired => '失効';

  @override
  String get secondaryMarketStateWithdrawn => '申込取消済み';

  @override
  String get secondaryMarketStateUnknown => '状態確認中';

  @override
  String get secondaryMarketListingValid => '出品中';

  @override
  String get secondaryMarketListingInvalid => '出品終了';

  @override
  String get secondaryMarketContract => '電子契約';

  @override
  String get secondaryMarketContractUnsigned => '未署名';

  @override
  String get secondaryMarketContractSigned => '署名済み';

  @override
  String get secondaryMarketContractPending => '未発効';

  @override
  String get secondaryMarketContractEffective => '発効済み';

  @override
  String get secondaryContractCompleted => '完了';

  @override
  String get secondaryContractDeclined => '辞退済';

  @override
  String get secondaryContractTodoCount => '対応待ち';

  @override
  String get secondaryContractEmailMissing => '登録メールアドレスを確認してください。';

  @override
  String get secondaryContractEmailSent => '契約書のメール送信を受け付けました。';

  @override
  String get secondaryContractProcedure => '契約手続き';

  @override
  String get secondaryBuyerContractReview => '電子契約確認中';

  @override
  String get secondaryMarketContractTodo => '署名が必要です';

  @override
  String get secondaryMarketAwaitingSignature => '署名待ち';

  @override
  String get secondaryMarketViewContract => '電子契約を確認';

  @override
  String get secondaryMarketSign => '署名する';

  @override
  String get secondaryContractProgress => '手続進捗';

  @override
  String get secondaryMarketSignatureHint => '枠内に署名してください';

  @override
  String get secondaryMarketClearSignature => '書き直す';

  @override
  String get secondaryMarketConfirmSignature => '署名を確定';

  @override
  String get secondaryMarketSignatureFailed => '署名できませんでした。戻って更新してから再度お試しください。';

  @override
  String get secondaryMarketSignPending => '現在、署名手続きは利用できません。サポートへお問い合わせください。';

  @override
  String get secondaryMarketPaymentPending => '入金案内をお待ちください。入金状況は財務確認後に更新されます。';

  @override
  String get secondaryPurchaseBreakdown => '申込明細';

  @override
  String get secondaryApprovedUnits => '承認口数';

  @override
  String get secondaryApprovedAmount => '承認金額';

  @override
  String get secondaryApprovedAt => '承認日時';

  @override
  String get secondaryPaymentReceivedAt => '入金確認日時';

  @override
  String get secondaryListingDetail => '出品詳細';

  @override
  String get secondaryListedAt => '出品日時';

  @override
  String get secondaryListingNumber => '出品番号';

  @override
  String get secondaryMarketProcessId => '申込番号';

  @override
  String get secondaryMarketContractId => '契約番号';

  @override
  String get secondaryMarketCancelListing => '出品を取り消す';

  @override
  String get secondaryMarketCancelApplication => '申込を取り消す';

  @override
  String get secondaryMarketSubmittedNotice =>
      '購入申込を送信しました。売買管理で審査・契約・入金状況をご確認ください。';

  @override
  String get secondaryMarketSellUnavailable => 'この保有分は現在出品できません。更新してお試しください。';

  @override
  String myPageResaleMaxUnitsNotice(int count) {
    return '最大 $count 口まで売却できます';
  }

  @override
  String get secondaryMarketActiveSalesTitle => '売却中の注文';

  @override
  String get secondaryMarketActiveSalesEntry => '売却中の注文を確認';

  @override
  String get secondaryMarketActiveSalesEmpty => 'この購入記録に売却中の注文はありません';

  @override
  String get hotelExtraGuestMilesTitle => '追加宿泊人数分の参考マイル';

  @override
  String get hotelExtraGuestMilesNotice =>
      '客室タイプごとの全室・全宿泊期間の参考値です。合計マイルは見積もり結果をご確認ください。';

  @override
  String get tradeTabSell => 'ファンドを売る';

  @override
  String get tradeTabBuy => 'ファンドを買う';

  @override
  String get tradeTabHistory => '売買履歴';

  @override
  String get tradeSubSell => '売却';

  @override
  String get tradeSubBuy => '応募';

  @override
  String get tradeInvestAmount => '運用投資額';

  @override
  String get tradeSellApply => '売却申込';

  @override
  String get tradeEmptySell => '売却できるファンドはありません';

  @override
  String get tradeNewOfferings => '新規募集';

  @override
  String get tradeMemberTransfers => '会員間譲渡';

  @override
  String get tradeAvailableApplyUnits => '申込可能口数';

  @override
  String get tradeEmptyBuy => '購入できるファンドはありません';

  @override
  String get tradeEmptyHistorySell => '売却の申込はありません';

  @override
  String get tradeEmptyHistoryBuy => '応募の申込はありません';

  @override
  String get investorTypeTitle => '投資家タイプの選択';

  @override
  String get personalInvestor => '個人投資家';

  @override
  String get corporateInvestor => '法人投資家';

  @override
  String get personalInvestorNote => 'ご本人名義で申し込みます。';

  @override
  String get corporateInvestorNote => '法人名義で申し込みます。';

  @override
  String get corporateVerificationTitle => '法人認証';

  @override
  String get corporateStatusTitle => '現在の申請状況';

  @override
  String get corporatePrepareTitle => 'ご用意いただくもの';

  @override
  String get corporateProcessNote =>
      '法人情報と書類を提出した後、案内に従って原本を郵送します。当社からの郵送物を受け取り、最終確認が完了すると認証完了です。';

  @override
  String get corporatePrepareBody =>
      '登記事項証明書、代表者の本人確認書類、法人名義の国内銀行口座をご用意ください。受任者が手続きする場合は、委任状と受任者の本人確認書類も必要です。';

  @override
  String get corporateRefresh => '最新の状況を確認';

  @override
  String corporateStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'DRAFT': '未提出',
      'SUBMITTED': '申請済み',
      'CUSTOMER_MAILED': '原本発送済み',
      'APPROVED': '書類審査通過',
      'ADMIN_MAILED': '当社発送済み',
      'MAILED': '当社発送済み',
      'RECEIVED': '受取済み・最終確認待ち',
      'CONFIRMED': '認証完了',
      'REJECTED': '差戻し',
      'EXPIRED': '期限切れ',
      'other': '状況を確認できません',
    });
    return '$_temp0';
  }

  @override
  String get corpFormCompany => '法人情報';

  @override
  String get corpFormRep => '代表者情報';

  @override
  String get corpFormHandler => '取引担当者';

  @override
  String get corpFormStart => '入力を始める';

  @override
  String get corpFormResume => '入力を再開する';

  @override
  String get corpFormReview => '入力内容を確認する';

  @override
  String get corpFormReviewTitle => '入力内容の確認・申込';

  @override
  String get corpLoginEmail => 'ログイン用メールアドレス';

  @override
  String get corpFormBusinessName => '法人名';

  @override
  String get corpFormBusinessKana => '法人名カナ';

  @override
  String get corpFormForm => '法人形態';

  @override
  String get corpFormNumber => '法人番号';

  @override
  String get corpPostalReentryMessage => '郵便番号を確認して、もう一度入力してください。';

  @override
  String get corpPostalReenter => '再入力';

  @override
  String get corpFormPostal => '郵便番号';

  @override
  String get corpFormOffice => '本店所在地';

  @override
  String get corpFormFounded => '設立年月日';

  @override
  String get corpFormPhone => '電話番号';

  @override
  String get corpFormBusiness => '事業内容';

  @override
  String get corpFormPurpose => '取引目的';

  @override
  String get corpFormOtherPurpose => '具体的な取引目的';

  @override
  String get corpFormName => '氏名';

  @override
  String get corpFormKana => '氏名カナ';

  @override
  String get corpFormRole => '役職';

  @override
  String get corpFormAddress => '現住所';

  @override
  String get corpFormBirth => '生年月日';

  @override
  String get corpFormEmail => 'メールアドレス';

  @override
  String get corpFormDepartment => '部署・役職';

  @override
  String get corpFormSelf => '代表者本人';

  @override
  String get corpFormDelegate => '受任者';

  @override
  String get corpFormRequired => '必須';

  @override
  String get corpFormMissing => '入力または選択してください。';

  @override
  String get corpFormInvalidKana => '全角カタカナで入力してください。';

  @override
  String get corpFormInvalidNumber => '13桁の数字を入力してください。';

  @override
  String get corpFormInvalidPostal => '7桁の郵便番号を入力してください。';

  @override
  String get corpFormInvalidDate => '正しい日付を YYYY-MM-DD で入力してください。';

  @override
  String get corpFormInvalidEmail => '正しいメールアドレスを入力してください。';

  @override
  String get corpFormSurplus => '余剰資金の運用';

  @override
  String get corpFormAsset => '資産運用';

  @override
  String get corpFormOther => 'その他';

  @override
  String get corpFormMember => '会員登録';

  @override
  String get corpFormStep => 'ステップ';

  @override
  String get corpFormRepHint => '登記上の代表者をご入力ください。';

  @override
  String get corpFormCompanyHint => '法人について教えてください。';

  @override
  String get corpFormHandlerHint => 'お手続きを行う方を選択してください。';

  @override
  String get corpFormSelfHint => '代表者情報を使用します。';

  @override
  String get corpFormDelegateHint => '代表者から委任を受けて手続きを行います。';

  @override
  String get corpOwnerTitle => '実質的支配者';

  @override
  String get corpOwnerHint => '法人を実質的に支配する方についてご回答ください。';

  @override
  String get corpOwnerDefinition =>
      '出資・議決権の25%超を保有する方、またはその他の方法で実質的な支配力を持つ方が対象です。';

  @override
  String get corpOwnerYes => '該当する方がいる';

  @override
  String get corpOwnerNo => '該当する方はいない';

  @override
  String get corpOwnerUnknown => 'わからない';

  @override
  String get corpOwnerMinimum => '実質的支配者を1名以上登録してください。';

  @override
  String get corpOwnerList => '登録済みの方';

  @override
  String get corpOwnerAdd => '実質的支配者を追加';

  @override
  String get corpOwnerEdit => '実質的支配者を編集';

  @override
  String get corpOwnerDelete => '削除';

  @override
  String get corpOwnerDeletePrompt => 'この方を削除しますか？';

  @override
  String get corpOwnerCountry => '国籍・居住国';

  @override
  String get corpOwnerControl => '支配の形態';

  @override
  String get corpOwnerOwnership => '出資・議決権の25%超';

  @override
  String get corpOwnerInfluence => 'その他の実質的な支配力';

  @override
  String get corpOwnerPercentage => '保有割合';

  @override
  String get corpOwnerSave => '変更を保存';

  @override
  String get corpOwnerConfirmAdd => 'この内容で追加';

  @override
  String get corpBankTitle => '出金口座';

  @override
  String get corpBankHint => '初回申請時のみ登録します。';

  @override
  String get corpBankDomesticError => '日本国内の金融機関名を入力してください。';

  @override
  String get corpBankUnknownBranch => '金融機関の支店名と支店番号の組み合わせをご確認ください。';

  @override
  String get corpBankHolderMismatch => '口座名義（カナ）を法人名カナと一致させてください。';

  @override
  String get corpBankNoticeTitle => '法人名義の国内口座';

  @override
  String get corpBankNotice => '法人名義の口座情報を正確にご入力ください。';

  @override
  String get corpBankOtherHint => 'その他の銀行は銀行名を直接入力できます。';

  @override
  String get corpBankManual => 'その他の銀行名';

  @override
  String get corpBankSavings => '貯蓄';

  @override
  String get corpBankBranchError => '支店番号は半角数字3桁で入力してください。';

  @override
  String get corpBankNumberError => '口座番号は半角数字7桁で入力してください。';

  @override
  String get corpDocsTitle => '必要書類';

  @override
  String get corpDocsCompany => '法人の必要書類';

  @override
  String get corpDocsIdentity => '本人確認書類';

  @override
  String get corpDocsHint => '鮮明に読み取れる書類をご用意ください。各ファイル10MB以下。';

  @override
  String get corpDocsRegistry => '登記事項証明書';

  @override
  String get corpDocsSeal => '法人印鑑証明書';

  @override
  String get corpDocsDelegation => '委任状';

  @override
  String get corpDocsEvidence => '実質的支配者の確認資料';

  @override
  String get corpDocsFront => '表面';

  @override
  String get corpDocsBack => '裏面';

  @override
  String get corpDocsType => '証明書の種類';

  @override
  String get corpDocsPickFromFiles => 'ファイルから選択';

  @override
  String get corpDocsSelect => '＋ ファイルを選択';

  @override
  String get corpDocsReplace => '変更';

  @override
  String get corpDocsUploading => 'アップロード中…';

  @override
  String get corpDocsFailed => 'アップロードできませんでした。再試行するか、ファイルを変更してください。';

  @override
  String get corpDocsInvalid => '形式とサイズをご確認ください。空のファイルは使用できません。';

  @override
  String get corpDocsMail => '登記事項証明書は発行から6か月以内のものをご用意ください。アップロード後、原本の郵送が必要です。';

  @override
  String get corpDocsSides => '運転免許証・在留カードは両面、マイナンバーカードは表面のみ提出してください。';

  @override
  String get corpDocsDiscard => '選択を取り消す';

  @override
  String get corpReviewHint => '内容をご確認のうえ申請してください。';

  @override
  String get corpReviewTerms => '同意事項';

  @override
  String get corpReviewAnti => '反社会的勢力に該当しません';

  @override
  String get corpReviewAntiBody => '法人・関係者について確認し、申告します。';

  @override
  String get corpReviewMail => '郵送手続きについて確認しました';

  @override
  String get corpReviewMailBody => '必要な原本の郵送および郵送物の受取に対応します。';

  @override
  String get corpReviewSubmit => '同意して申請する';

  @override
  String get corpReviewEdit => '入力内容を修正';

  @override
  String get corpReviewMissing => '未添付';

  @override
  String get corpReviewFailed => '申請が受け付けられませんでした。入力内容をご確認ください。';

  @override
  String get corpCorrectionPending =>
      '今回の修正が受け付けられたか確認できていません。入力内容はこの画面に保持されています。少し時間をおいて、受付状況をもう一度ご確認ください。';

  @override
  String get corpReviewUnknown => '申請結果を確認できませんでした。再申請する前に受付状況をご確認ください。';

  @override
  String get corpReviewCheck => '受付状況を確認';

  @override
  String get corpReviewAccepted => '法人認証の申請を受け付けました。';

  @override
  String get corpReviewUnconfirmed => '受付済みの申請を確認できませんでした。入力内容と同意事項を再確認してください。';

  @override
  String get corpProgressSuccess => '申請を受け付けました';

  @override
  String get corpProgressSuccessBody => '法人認証の申請が完了しました。';

  @override
  String get corpProgressNext => '次の手順をご確認ください';

  @override
  String get corpMailDestinationTitle => '郵送先';

  @override
  String get corpMailRepresentativeOriginal => '登記事項証明書（謄本）の原本をご郵送ください。';

  @override
  String get corpMailDelegateOriginals =>
      '登記事項証明書（謄本）と、記入・押印済みの委任状の原本を同封してご郵送ください。';

  @override
  String get corpProgressMailHint =>
      '登記事項証明書（謄本）の原本をご郵送ください。受任者がお手続きの場合は、記入・押印済みの委任状の原本も同封してください。';

  @override
  String get corpMailDestination =>
      '〒543-0061\n大阪府大阪市天王寺区伶人町2-31\nStella Asset株式会社\n「StellaVia」事務局 宛';

  @override
  String get corpProgressApplicant => '申請した法人';

  @override
  String get corpProgressTrading => 'お取引の開始について';

  @override
  String get corpProgressTradingHint => '書類審査と郵送物の受取後、最終確認が完了するとお申込みいただけます。';

  @override
  String get corpProgressOpen => '申請状況を確認';

  @override
  String get corpBackHome => 'ホームに戻る';

  @override
  String get corpProgressMyPage => 'マイページに戻る';

  @override
  String get corpProgressTitle => '法人認証の申請状況';

  @override
  String get corpProgressCorrection => '申請内容の修正が必要です';

  @override
  String get corpProgressOriginal => '原本の郵送';

  @override
  String get corpProgressReview => '書類審査';

  @override
  String get corpProgressCompanyMail => '当社からの郵送';

  @override
  String get corpProgressReceipt => '書類の受取';

  @override
  String get corpProgressFinal => '最終確認完了';

  @override
  String get corpProgressSubmitted => '提出完了';

  @override
  String get corpProgressAction => 'あなたの対応が必要です';

  @override
  String get corpProgressReviewing => '書類を確認しています。審査が完了するまでお待ちください。';

  @override
  String get corpProgressReceiptHint => '当社からの郵送物を受け取った後、受取完了をご連絡ください。';

  @override
  String get corpProgressLatest => '最新のお知らせ';

  @override
  String get corpProgressSendOriginal => '原本を郵送してください';

  @override
  String get corpProgressCheckReceipt => '郵送物は届きましたか？';

  @override
  String get corpMailSent => '原本を郵送しました';

  @override
  String get corpMailReceived => '郵送物を受け取りました';

  @override
  String get corpMailDetails => '郵送した内容をお知らせください。';

  @override
  String get corpMailAfterSend => '発送後にご連絡ください';

  @override
  String get corpMailOriginals =>
      '登記事項証明書の原本を発送したことをご確認ください。委任状を提出した場合は、その原本も対象です。';

  @override
  String get corpMailMessage => '発送に関する備考';

  @override
  String get corpMailHint =>
      '発送日・配送方法・追跡番号などをご記入ください。追跡番号がない場合も、発送状況をご記入いただけます。';

  @override
  String get corpMailAfter => '送信後について';

  @override
  String get corpMailAfterBody => '申請状況に戻り、最新の進捗を表示します。';

  @override
  String get corpMailSubmit => '郵送済みとして連絡する';

  @override
  String get corpMailConfirmTitle => '郵送物の受取確認';

  @override
  String get corpMailQuestion => '当社からの郵送物を受け取りましたか？';

  @override
  String get corpMailConfirmAfter => '受取後に操作してください';

  @override
  String get corpMailConfirmBody => '郵送物を受け取ったことを確認し、下のボタンを押してください。';

  @override
  String get corpMailNote => '備考（任意）';

  @override
  String get corpMailNoteHint => '連絡事項があればご記入ください';

  @override
  String get corpMailFinalCheck => '受取のご連絡後、当社の最終確認を行います。受取連絡のみでは認証完了となりません。';

  @override
  String get corpMailConfirm => '受取完了を連絡する';

  @override
  String get corpMailNotYet => 'まだ受け取っていない';

  @override
  String get corpMailUnavailable => 'この操作は現在行えません。申請状況をご確認ください。';

  @override
  String get corpMailUnknown => '送信結果を確認できませんでした。最新の申請状況をご確認ください。';

  @override
  String get corpDetailView => '申請内容を見る';

  @override
  String get corpDetailTitle => '法人の会員情報';

  @override
  String get corpDetailInfo => '登録した情報をご確認いただけます。';

  @override
  String get corpDetailPeople => '代表者・取引担当者';

  @override
  String get corpDetailExpand => '詳しく見る';

  @override
  String get corpDetailFiles => '提出済み書類';

  @override
  String get corpDetailPreview => '提出書類をプレビュー';

  @override
  String get corpDetailEmpty => '登録情報がありません';

  @override
  String get corpExpiredResubmit =>
      '法人認証の申請期限が過ぎました。「内容を修正する」から前回の申請内容を確認し、再提出してください。';

  @override
  String get corpDetailCorrect => '内容を修正する';

  @override
  String get corpDetailEditTitle => '登録情報を修正する';

  @override
  String get corpDetailPrefill => '現在の申請内容を引き継ぎます。';

  @override
  String get corpDetailScopeTitle => '変更する内容をご確認ください';

  @override
  String get corpDetailScope => '法人情報・代表者・担当者・実質的支配者・提出書類を修正できます。';

  @override
  String get corpDetailBank => '登録済みの口座情報は、この手続きでは変更できません。';

  @override
  String get corpDetailResubmit => '内容を修正 → 書類を確認 → 同意して再提出';

  @override
  String get corpDetailChanges => '変更内容は、最後の確認画面から再提出するまで反映されません。';

  @override
  String get corpDetailStart => '修正を始める';

  @override
  String get corpDetailHide => '閉じる';

  @override
  String get corpVerifiedTitle => '法人認証が完了しました';

  @override
  String get corpVerifiedThanks => 'お手続きいただきありがとうございます。';

  @override
  String get corpVerifiedInvestorNote => '法人投資家としてご利用いただけます。';

  @override
  String get corpVerifiedNext => '次のステップ';

  @override
  String get corpVerifiedFundNote => '募集中のファンドをご覧いただき、お申込みに進めます。';

  @override
  String get corpVerifiedType => '登録種別';

  @override
  String get corpVerifiedStatus => '認証状況';

  @override
  String get corpEditDone => '完了';

  @override
  String get corpVerifiedDone => '完了';

  @override
  String get corpVerifiedView => '登録した法人情報を見る';

  @override
  String get corpVerifiedFunds => 'ファンドを見る';

  @override
  String get corpExitTitle => '認証手続きを閉じますか？';

  @override
  String get corpExitSaved => '法人認証はまだ完了していません。提出済みの申請内容は保存されています。';

  @override
  String get corpDraftExitSave =>
      '閉じると、入力した内容をこの端末に保存します。次回、同じアカウントで入力を再開できます。';

  @override
  String get corpDraftLoadFailed => '下書きを読み込めませんでした。もう一度お試しください。';

  @override
  String get corpDraftSaveFailed => '下書きを保存できませんでした。この画面でもう一度お試しください。';

  @override
  String get corpDraftClearFailed => '申請は受け付けられました。端末の下書きの削除をもう一度お試しください。';

  @override
  String get corpExitDraft => '法人認証はまだ完了していません。入力中の内容は保存されない場合があります。';

  @override
  String get corpExitStay => '手続きを続ける';

  @override
  String get corpMailPending => '原本の郵送待ち';

  @override
  String get corpMailOverview => '申請を受け付けました。必要書類の原本を郵送してください。';

  @override
  String get corpMailProgress => '郵送が済んだら、下のボタンから発送内容をお知らせください。';

  @override
  String get corpStatusLabel => '現在の状況';

  @override
  String get corpFlowLabel => '認証の流れ';

  @override
  String get corpApplicationLabel => '申請情報';

  @override
  String get corpProgressHeading => '申請状況';

  @override
  String get fundListComingSoonLabel => 'COMING SOON';

  @override
  String get fundListNoMatchLabel => 'NO MATCH';

  @override
  String get fundListPreparingTitle => '準備中です。しばらくお待ちください';

  @override
  String get fundListPreparingBody => '新しい宿主ファンドを準備しています。公開まで今しばらくお待ちください。';

  @override
  String get fundListNoMatchBody => '条件を変えるか、しばらくしてから再度お試しください。';

  @override
  String get guestWelcomeTitle => '未来のゆとりも、\n今の楽しみも。';

  @override
  String get guestWelcomeSubtitle => '1口1万円から始める宿主優待';

  @override
  String get guestWelcomeOfferIntro => '今なら本登録完了で';

  @override
  String get guestWelcomeOfferReward => '3,000 宿主マイル プレゼント';

  @override
  String get guestGuideLearn => '宿主優待のしくみを見る';

  @override
  String get guestGuideMechanism => '宿主優待のしくみ';

  @override
  String get guestGuideSummary => '対象ファンドへの投資で配当を目指し、貯めた宿主マイルでホテルに泊まれます。';

  @override
  String get guestGuideSimulation => '10万円で試算してみる';

  @override
  String get guestGuideEstimate => '配当と宿主マイルの目安を確認できます。';

  @override
  String get guestGuideTagline => 'Invest More, Travel More';

  @override
  String get guestGuideEmailIntro => 'メールで届く認証コードを使います。\n本人確認は登録後に行えます。';

  @override
  String get signupProgressDone => '完了';

  @override
  String get signupEmailTitle => 'メールアドレスを\n入力してください';

  @override
  String get signupEmailDescription =>
      '入力したメールアドレスに、6桁の認証コードをお送りします。ログインにもこのメールアドレスを使います。';

  @override
  String signupCodeInstructions(String email) {
    return '$email に送信した6桁の認証コードを入力してください。';
  }

  @override
  String get signupVerificationEyebrow => 'VERIFICATION';

  @override
  String get signupOfferNote => '※キャンペーンの期間・条件はキャンペーン概要をご確認ください。';

  @override
  String get signupPersonalNext => '現在は仮登録の状態です。オンラインで本人確認を行い、本登録を完了してください。';

  @override
  String get signupCorporateNext =>
      '現在は仮登録の状態です。法人の本登録には、法人情報と必要書類の提出、郵送による確認が必要です。';

  @override
  String get signupPersonalTimeline => '本人確認の流れ';

  @override
  String get signupPersonalIdentity => '本人確認書類の撮影';

  @override
  String get signupPersonalApply => '銀行口座の登録・本登録申請';

  @override
  String get signupPersonalContinue => '本人確認に進む';

  @override
  String get signupCorporateContinue => '法人認証に進む';

  @override
  String get signupTimelineTitle => '投資スタートまでの流れ';

  @override
  String get signupProvisional => '宿主登録（仮登録）';

  @override
  String get signupApply => '本登録申請';

  @override
  String get signupDuration => '約5分';

  @override
  String get signupReview => '審査・本登録完了';

  @override
  String get signupInvest => '宿主ファンドへ投資';

  @override
  String get signupMinimum => '1口1万円から';

  @override
  String get guestAccountEyebrow => 'SIGN UP';

  @override
  String get guestCreatedEyebrow => 'ACCOUNT CREATED';

  @override
  String get guestSendCode => '認証コードを送信';

  @override
  String get guestSpamHint => '迷惑メールフォルダもご確認ください。メールアドレスの変更は「戻る」から行えます。';

  @override
  String get guestExistingLogin => 'すでに会員の方はログイン';

  @override
  String guestSentTo(String email) {
    return '$email に認証コードを送りました。';
  }

  @override
  String get guestCodeHint => '認証コードを入力';

  @override
  String guestResendIn(int seconds) {
    return '再送信まで $seconds 秒';
  }

  @override
  String get guestInviteToggle => '招待コードをお持ちの方';

  @override
  String get guestAgreements => 'ご確認・同意事項';

  @override
  String get guestElectronic => '電磁的方法による情報提供';

  @override
  String get guestAntiSocial => '反社会的勢力の排除';

  @override
  String get guestPersonal => '個人情報の取扱い';

  @override
  String get guestSubmitHint => 'コード入力と全項目への同意で登録できます。';

  @override
  String get guestNextSteps => '現在は「仮登録」の状態です。宿主ファンドへの投資には、本人確認を含む「本登録」が必要です。';

  @override
  String get guestVerifyRequired => '投資のお申し込みには本人確認が必要です。';

  @override
  String get guestGuideCheckEmail => '認証コードを入力';

  @override
  String get guestGuideChangeEmail => 'メールアドレスを変更';

  @override
  String get guestGuideCreated => '宿主登録が完了しました';

  @override
  String get guestGuideVerify => '本登録に進む';

  @override
  String get guestGuideLater => 'あとで（ファンド一覧へ）';

  @override
  String get guestGuideVerifyIntro => '次の画面で個人・法人を選択できます。';

  @override
  String get tutorialSkip => 'スキップ';

  @override
  String get tutorialStart => 'はじめる';
}
