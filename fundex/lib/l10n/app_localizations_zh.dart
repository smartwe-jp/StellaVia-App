// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get loginTitle => '登录';

  @override
  String get loginSubtitle => '进入会员投资与订房权益中心。';

  @override
  String get loginAccountLabel => '手机号或邮箱';

  @override
  String get loginModeTitle => '请选择登录方式';

  @override
  String get loginCodeLabel => '验证码';

  @override
  String get loginSendCode => '发送验证码';

  @override
  String get loginEmailInstructions =>
      '输入注册时使用的邮箱地址，点击「发送验证码」，我们将向该邮箱发送 4 位验证码。';

  @override
  String get loginEmailExample => 'stellavia@example.com';

  @override
  String get loginRequestCode => '发送验证码';

  @override
  String loginCodeInstructions(String email) {
    return '请输入发送至 $email 的 4 位验证码。';
  }

  @override
  String get loginCodeMissing => '没有收到验证码？';

  @override
  String get loginResend => '重新发送';

  @override
  String loginResendCountdown(int seconds) {
    return '重新发送（$seconds秒）';
  }

  @override
  String get loginSendCodeSuccess => '验证码已发送。';

  @override
  String get loginSubmit => '登录';

  @override
  String get loginBrowseAsGuest => '不登录直接浏览（访客模式）';

  @override
  String get loginCreateAccount => '免费注册';

  @override
  String get commonClose => '关闭';

  @override
  String get commonCancel => '取消';

  @override
  String get commonApply => '应用';

  @override
  String get commonRetry => '重试';

  @override
  String get commonBack => '返回';

  @override
  String get pushDialogDefaultBlockTitle => '当前 App 无法使用';

  @override
  String get pushDialogDefaultBlockBody => '请使用指定的其他 App。';

  @override
  String get pushDialogDefaultUpdateTitle => '发现新版本';

  @override
  String get pushDialogDefaultUpdateBody => '请更新到最新版本。';

  @override
  String get pushDialogDefaultCampaignTitle => '活动通知';

  @override
  String get pushDialogOpenStore => '打开商店';

  @override
  String get pushDialogUpdateNow => '立即更新';

  @override
  String get pushDialogUpdateLater => '稍后';

  @override
  String get pushDialogClose => '确认';

  @override
  String get pushDialogOpenFailed => '无法打开链接。';

  @override
  String get discussionAvatarPageTitle => '头像';

  @override
  String get discussionAvatarPreviewHint => '请选择默认头像，或从相册上传图片。';

  @override
  String get discussionAvatarDefaultSectionTitle => '默认头像';

  @override
  String get discussionAvatarSaveAction => '保存头像';

  @override
  String get discussionAvatarSaveSuccess => '头像已更新。';

  @override
  String get discussionAvatarPickFailed => '选择图片失败，请重试。';

  @override
  String get profileImageSizeTooLarge => '图片过大，仅支持小于10MB的图片，请重新选择。';

  @override
  String get discussionAvatarPhotoLibraryPermissionRequired => '请允许访问相册。';

  @override
  String get discussionAvatarCropTitle => '调整头像';

  @override
  String get discussionAvatarCropHint => '请拖动图片，并双指缩放，使头像对齐圆形范围。';

  @override
  String get discussionAvatarCropApplyAction => '使用这张图片';

  @override
  String get commonOpenSettings => '前往设置';

  @override
  String get pdfViewerPageTitle => 'PDF';

  @override
  String get pdfViewerOpenExternalTooltip => '在外部应用中打开';

  @override
  String get pdfViewerOpenExternalLabel => '在外部应用中打开';

  @override
  String get pdfViewerShareTooltip => '分享';

  @override
  String get pdfViewerShareLabel => '分享';

  @override
  String get fundDetailShareTooltip => '分享基金';

  @override
  String get fundDetailShareFailedNotice => '无法分享基金。';

  @override
  String get pdfViewerLoadingLabel => '正在加载 PDF...';

  @override
  String get pdfViewerLoadFailedLabel => 'PDF 加载失败。';

  @override
  String get pdfViewerInvalidUrlNotice => 'PDF 链接无效。';

  @override
  String get pdfViewerOpenExternalFailedNotice => '无法打开 PDF。';

  @override
  String get pdfViewerShareFailedNotice => '无法分享 PDF。';

  @override
  String get imageViewerLoadingLabel => '正在加载图片...';

  @override
  String get imageViewerLoadFailedLabel => '图片加载失败。';

  @override
  String get imageViewerRetryLabel => '重试';

  @override
  String get imageViewerInvalidSourceNotice => '图片链接无效。';

  @override
  String get webViewerLoadingLabel => '正在加载页面...';

  @override
  String get webViewerLoadFailedLabel => '页面加载失败。';

  @override
  String get webViewerInvalidUrlNotice => '页面链接无效。';

  @override
  String get imageViewerCloseTooltip => '关闭';

  @override
  String get favoriteAddedToast => '已加入收藏';

  @override
  String get favoriteRemovedToast => '已取消收藏';

  @override
  String get networkOfflineBannerTitle => '当前无网络';

  @override
  String get networkOfflineBannerMessage => '网络恢复后将自动刷新最新数据。';

  @override
  String get networkAccessDeniedBannerTitle => '无法访问网络';

  @override
  String get networkAccessDeniedBannerMessage =>
      '请检查网络连接，或在 iPhone 系统设置中允许 StellaVia 使用网络。';

  @override
  String get loginForgotPassword => '找回密码';

  @override
  String get loginFootnote => '面向国际会员设计，兼顾日本市场体验与隐私规范。';

  @override
  String get loginErrorSendCodeFailed => '验证码发送失败，请稍后重试';

  @override
  String get loginErrorInvalidCode => '登录失败，请检查验证码';

  @override
  String get loginEmailAccountInvalid => '邮箱登录请填写有效邮箱地址。';

  @override
  String get loginMobileAccountInvalid => '手机登录请填写有效手机号。';

  @override
  String get registerTitle => '新会员注册';

  @override
  String get registerSubtitle => '开通安全账号，统一管理投资、订房与会员权益。';

  @override
  String get signupIntroStepOne => '每份1万日元起，成为宿主';

  @override
  String get signupIntroStepTwo => '投资回报与宿主里程';

  @override
  String get signupIntroStepThree => '使用宿主里程预订酒店';

  @override
  String get signupBeforeStart => 'BEFORE YOU START';

  @override
  String get signupPrepare => '注册前请准备';

  @override
  String get signupPersonalSummary => '可在线完成身份认证。';

  @override
  String get signupPersonalBank => '本人名下的银行账户';

  @override
  String get signupPersonalId => '身份证明文件（如驾驶证、个人编号卡）';

  @override
  String get signupPersonalPhone => '带摄像头的智能手机（无需读取 IC 芯片）';

  @override
  String get signupCorporateSummary => '提交法人信息和所需文件后，将通过邮寄方式进行确认。';

  @override
  String get signupCorporateInfo => '填写法人信息和交易目的';

  @override
  String get signupCorporateCertificate => '上传登记事项证明书';

  @override
  String get signupCorporateId => '提交法定代表人或交易负责人的身份证明文件';

  @override
  String get signupCorporateMail => '邮寄所需文件，由我司核实并审核';

  @override
  String get signupPrivacy => '我同意《个人信息处理事项》';

  @override
  String get signupStartEmail => '使用邮箱注册';

  @override
  String get corpGuideTitle => '法人认证流程';

  @override
  String get corpGuideIntro => '提交法人信息及所需文件后，将通过邮寄方式确认。完成确认可能需要数日。';

  @override
  String get corpGuideDetails => '填写法人信息';

  @override
  String get corpGuideUpload => '上传所需文件';

  @override
  String get corpGuideMail => '邮寄确认';

  @override
  String get corpGuideDone => '完成正式注册';

  @override
  String get corpGuideStart => '开始法人认证';

  @override
  String get registerQuickTitle => '创建账号';

  @override
  String get registerQuickSubtitle => '仅需邮箱和密码即可注册，出资所需信息可稍后随时填写。';

  @override
  String get registerModeTitle => '注册方式';

  @override
  String get authModeEmail => '邮箱';

  @override
  String get authModeMobile => '手机';

  @override
  String get splashCompanyName => 'STELLA ASSET CO., LTD.';

  @override
  String get splashBrandName => 'StellaVia';

  @override
  String get splashBrandSlogan => '投资将成为通往未来的道路，照亮明天。';

  @override
  String get splashTagline => '不动产众筹投资';

  @override
  String get authEntryHeadline => '投资与订房会员服务一站登录';

  @override
  String get authEntryDescription => '使用手机号或邮箱快速登录，统一管理投资、订房与会员权益。';

  @override
  String get authEntryPhoneLogin => '手机号登录';

  @override
  String get authEntryEmailLogin => '邮箱登录';

  @override
  String get authEntryNonMemberRegisterNow => '非会员？立即注册';

  @override
  String get authBeforeMemberDirectLogin => '已经是会员？直接登录';

  @override
  String get authBeforeNonMemberRegister => '不是会员？立即注册';

  @override
  String get authRegisterEntryHeadline => '请选择注册方式';

  @override
  String get authRegisterEntryDescription => '手机号或邮箱均可创建账号，注册后统一管理会员权益。';

  @override
  String get authEntryPhoneRegister => '手机号注册';

  @override
  String get authEntryEmailRegister => '邮箱注册';

  @override
  String get authBackToLoginEntry => '返回登录入口';

  @override
  String get authBackToRegisterEntry => '返回注册方式';

  @override
  String get authIntlCodeLabel => '手机区号';

  @override
  String get authIntlCodePickerTitle => '选择手机区号';

  @override
  String get authMethodFormSubtitle => '使用验证码完成安全验证。';

  @override
  String get profileOnboardingTitle => '完善详细资料';

  @override
  String get profileEditTitle => '编辑详细资料';

  @override
  String get profileOnboardingCardTitle => '交易与订房前资料确认';

  @override
  String get profileOnboardingCardSubtitle =>
      '为符合交易与订房实名要求，请补充详细资料。可先跳过，后续再填写。';

  @override
  String get profileEditCardTitle => '详细资料';

  @override
  String get profileEditCardSubtitle => '再次填写会保留你上次保存的内容。';

  @override
  String get profileLastSavedHint => '已加载本地保存内容，可继续补充或修改。';

  @override
  String get profileSkipButton => '稍后填写';

  @override
  String get profileStepName => '姓名';

  @override
  String get profileStepNameSubtitle => '按日式录入顺序填写姓与名。';

  @override
  String get profileStepContact => '联系方式';

  @override
  String get profileStepContactSubtitle => '填写地址、电话与邮箱（如有已自动填充）。';

  @override
  String get profileStepDocument => '证件照片';

  @override
  String get profileStepDocumentSubtitle => '上传证件照片用于后续交易与订房校验。';

  @override
  String get profileFamilyNameLabel => '姓';

  @override
  String get profileFamilyNameHint => '请输入姓';

  @override
  String get profileGivenNameLabel => '名';

  @override
  String get profileGivenNameHint => '请输入名';

  @override
  String get profileAddressLabel => '地址';

  @override
  String get profileAddressHint => '请输入完整地址（都道府县 / 市区町村 / 详细地址）';

  @override
  String get profilePhoneLabel => '电话';

  @override
  String get profilePhoneHint => '请输入联系电话';

  @override
  String get profileEmailLabel => '邮箱';

  @override
  String get profileEmailHint => '请输入邮箱地址';

  @override
  String get profileDocumentPhotoLabel => '证件照片';

  @override
  String get profileDocumentAddPhoto => '上传证件照片';

  @override
  String get profileDocumentChangePhoto => '更换证件照片';

  @override
  String get profileDocumentRemovePhoto => '移除证件照片';

  @override
  String get profileDocumentTakePhoto => '拍照上传';

  @override
  String get profileDocumentPickFromGallery => '从相册选择';

  @override
  String get profileDocumentHint => '建议上传清晰、无遮挡的证件照片，便于后续人工审核。';

  @override
  String get profileDocumentAttachedBadge => '已上传';

  @override
  String get profilePrevStep => '上一步';

  @override
  String get profileNextStep => '下一步';

  @override
  String get profileSaveButton => '保存资料';

  @override
  String get profileSavedTitle => '资料已保存';

  @override
  String get profileSavedAndContinueLoginMessage => '详细资料已保存在本地，你可以继续登录。';

  @override
  String get profileSavedSnackbar => '详细资料已保存到本地。';

  @override
  String get memberProfileAutoSavedToast => '已保存。';

  @override
  String get memberProfileTemporarySaveAction => '暂时保存';

  @override
  String get memberProfilePhotoPreviewAction => '预览';

  @override
  String get memberProfileDraftImportTitle => '检测到已保存的录入资料';

  @override
  String get memberProfileDraftImportMessage => '是否导入上次保存的录入内容？';

  @override
  String get memberProfileDraftImportAction => '导入';

  @override
  String get memberProfileDraftImportSkipAction => '暂不导入';

  @override
  String get profileIntakeValidationTitle => '资料未完成';

  @override
  String get profileFamilyNameRequired => '请填写姓。';

  @override
  String get profileGivenNameRequired => '请填写名。';

  @override
  String get profileAddressRequired => '请填写地址。';

  @override
  String get profilePhoneRequired => '请填写有效电话。';

  @override
  String get profileEmailRequired => '请填写有效邮箱。';

  @override
  String get profileDocumentPhotoRequired => '请上传证件照片。';

  @override
  String get profileDocumentPickFailed => '证件照片选择失败，请重试。';

  @override
  String get profileDocumentCameraPermissionRequired => '拍摄证件照片前，请先允许相机权限。';

  @override
  String get profileDocumentPhotoLibraryPermissionRequired =>
      '选择证件照片前，请先允许相册权限。';

  @override
  String get profileIncompleteBannerTitle => '资料未完成';

  @override
  String get profileIncompleteBannerSubtitle => '交易与订房前需要完整资料。';

  @override
  String get profileIncompleteBannerBody => '请补齐姓名、地址、电话、邮箱和证件照片后再进行交易或订房。';

  @override
  String get profileGuardTitle => '需要先完善详细资料';

  @override
  String get profileGuardMessage => '交易或订房前需要先完成详细资料录入。';

  @override
  String profileGuardMessageWithAction(Object actionLabel) {
    return '进行“$actionLabel”前需要先完成详细资料录入。';
  }

  @override
  String get profileGuardCancel => '取消';

  @override
  String get profileGuardGoFill => '去填写';

  @override
  String profileGuardPassMessage(Object actionLabel) {
    return '已通过资料校验，可继续$actionLabel。';
  }

  @override
  String get profileStatusCardTitle => '详细资料状态';

  @override
  String get profileStatusCompleted => '已完成，可进行交易与订房。';

  @override
  String get profileStatusIncomplete => '未完成，交易与订房前需先补充资料。';

  @override
  String get profileStatusLoadFailed => '资料状态读取失败，请稍后重试。';

  @override
  String get profileEditEntryButton => '填写/编辑资料';

  @override
  String get profileProtectedBookingAction => '订房';

  @override
  String get profileProtectedTradeAction => '交易';

  @override
  String get authMobileLoginTitle => '手机号登录';

  @override
  String get authEmailLoginTitle => '邮箱登录';

  @override
  String get authMobileRegisterTitle => '手机号注册';

  @override
  String get authEmailRegisterTitle => '邮箱注册';

  @override
  String get registerAccountLabel => '手机号或邮箱';

  @override
  String get registerEmailAccountLabel => '邮箱';

  @override
  String get registerMobileAccountLabel => '手机号';

  @override
  String get registerCodeLabel => '验证码';

  @override
  String get registerSendCode => '发送验证码';

  @override
  String get registerSendCodeSuccess => '注册验证码已发送。';

  @override
  String get registerContactLabel => '联系信息';

  @override
  String get registerContactHelperEmail => '邮箱注册时请填写手机号。';

  @override
  String get registerContactHelperMobile => '可选：填写邮箱用于账号绑定。';

  @override
  String get registerPasswordLabel => '密码';

  @override
  String get registerConfirmPasswordLabel => '确认密码';

  @override
  String get registerInviteCodeLabel => '邀请码（选填）';

  @override
  String get registerInviteCodeTitle => '邀请码';

  @override
  String get registerInviteCodeHolderOnly => '（仅持有者填写）';

  @override
  String get registerInviteCodeHint => '例：STLV-ABCD1234';

  @override
  String get registerInviteCodeHelper => '请输入从渠道方收到的邀请码';

  @override
  String get registerOptionalBadge => '选填';

  @override
  String get registerAcceptPolicy => '我已阅读并同意《服务条款》';

  @override
  String get registerElectronicDeliveryDocumentTitle => '关于以电子方式交付书面的同意书';

  @override
  String get registerAntiSocialDocumentTitle => '关于非反社会势力的声明与承诺同意书';

  @override
  String get registerPersonalInformationDocumentTitle => '关于个人信息处理的确认书';

  @override
  String get registerPolicyButton => '查看';

  @override
  String get registerPolicyTitle => '条款与隐私';

  @override
  String get registerPolicyDescription => '此处示例展示复用的底部弹框。后续可接入正式法务内容与版本记录。';

  @override
  String get registerSubmit => '注册';

  @override
  String get registerBackToLogin => '已有账号？去登录';

  @override
  String get registerPasswordMismatchTitle => '两次密码不一致';

  @override
  String get registerPasswordMismatchMessage => '请确认两次输入的密码完全一致。';

  @override
  String get registerUiReadyTitle => '注册页面已就绪';

  @override
  String get registerUiReadyMessage => 'UI 已完成，可继续接入注册接口。';

  @override
  String get registerEmailMobileRequired => '邮箱注册必须填写手机号。';

  @override
  String get registerEmailAccountInvalid => '邮箱注册请填写有效邮箱地址。';

  @override
  String get registerMobileAccountInvalid => '手机注册请填写有效手机号。';

  @override
  String get registerSubmitFailed => '注册失败，请稍后重试。';

  @override
  String get registerSuccessTitle => '注册成功';

  @override
  String get registerSuccessMessage => '账号已创建，请登录。';

  @override
  String get forgotPasswordTitle => '重置密码';

  @override
  String get forgotPasswordSubtitle => '通过安全验证恢复账号访问。';

  @override
  String get forgotPasswordAccountLabel => '手机号或邮箱';

  @override
  String get forgotPasswordCodeLabel => '验证码';

  @override
  String get forgotPasswordSendCode => '发送验证码';

  @override
  String get forgotPasswordSendCodeSuccess => '验证码已发送。';

  @override
  String get forgotPasswordNewPasswordLabel => '新密码';

  @override
  String get forgotPasswordConfirmPasswordLabel => '确认新密码';

  @override
  String get forgotPasswordSubmit => '更新密码';

  @override
  String get forgotPasswordMismatchTitle => '两次密码不一致';

  @override
  String get forgotPasswordMismatchMessage => '请检查新密码与确认密码是否一致。';

  @override
  String get forgotPasswordUiReadyTitle => '找回密码页面已就绪';

  @override
  String get forgotPasswordUiReadyMessage => 'UI 已完成，可继续接入找回密码接口。';

  @override
  String get forgotPasswordRecoverFailed => '恢复访问失败，请检查验证码。';

  @override
  String get commonOk => '知道了';

  @override
  String get commonConfirm => '确定';

  @override
  String get commonPleaseWait => '请等待';

  @override
  String get commonBackToLogin => '返回登录';

  @override
  String get homeTitle => '首页';

  @override
  String get mainTabHome => '首页';

  @override
  String get mainTabAssets => '我的资产';

  @override
  String get mainTabHotel => '酒店预订';

  @override
  String get mainTabDiscussion => '讨论板';

  @override
  String get mainTabInvestment => '基金';

  @override
  String get mainTabProfile => '我的';

  @override
  String get mainTabKizunark => 'KIZUNARK';

  @override
  String get mainTabSettings => '设置';

  @override
  String get homeHeroTitle => '投资概览';

  @override
  String get homeHeroSubtitle => '快速查看当前持仓、浮动收益与可用资金。';

  @override
  String get homeHeroAssetsLabel => '总资产';

  @override
  String get homeHeroPnlLabel => '浮动收益';

  @override
  String get homeHeroCashLabel => '可用资金';

  @override
  String homeWelcomeUser(Object name) {
    return '欢迎回来，$name';
  }

  @override
  String get homeHeroTotalAssetsAmountLabel => '总资产额';

  @override
  String get homeHeroMonthlyDelta => '+¥127,500（较上月 +3.4%）';

  @override
  String get homeHeroActiveInvestmentLabel => '运用中';

  @override
  String get homeHeroTotalDividendsLabel => '累计分配金';

  @override
  String get homeTopBannerTitle => '未来的资产，\n以值得信赖的不动产来守护。';

  @override
  String get homeTopBannerBody => '投资日本精选不动产，1万日元起即可轻松开始。';

  @override
  String get homeTopBannerRegisterAction => '免费注册';

  @override
  String get homeGuestBrowsingTitle => '当前未登录浏览';

  @override
  String get homeGuestBrowsingBody => '如需投资，请先注册或登录账号';

  @override
  String get homeGuestRegisterBonusTitle => '新会员免费注册';

  @override
  String get homeGuestRegisterBonusBar => '赠送 3,000 日元投资金';

  @override
  String get homeLotteryEntryTitle => '抽奖机会';

  @override
  String get homeLotteryEntryBody => '转动轮盘，赢取住宿优待券。';

  @override
  String get homeLotteryEntryAction => '参与抽奖';

  @override
  String get benefitLotteryDialogTitle => '转动幸运轮盘';

  @override
  String get benefitLotteryCenterLabel => '开始';

  @override
  String benefitLotteryMockPrizeTitle(Object grade) {
    return '$grade奖';
  }

  @override
  String get benefitLotteryNoWinTitle => '未中奖';

  @override
  String get benefitLotteryDisclaimer =>
      '※各奖项均为住宿优待券（赠送一晚住宿）。金额仅为参考价值，不可兑换现金或抵扣差价。';

  @override
  String get benefitLotterySpinAction => '转动轮盘';

  @override
  String get benefitLotteryRequestingAction => '正在准备抽奖…';

  @override
  String get benefitLotterySpinningAction => '抽奖中…';

  @override
  String get benefitLotteryDetailsAction => '查看详情';

  @override
  String get benefitLotteryDrawFailed => '抽奖未能完成，请重试。';

  @override
  String get benefitLotteryWinCongratulations => '恭喜中奖！';

  @override
  String benefitLotteryWinPrizeMessage(Object grade) {
    return '已获得 $grade 奖住宿优待券';
  }

  @override
  String benefitLotteryWinExpiration(Object date) {
    return '有效期至：$date';
  }

  @override
  String get benefitLotteryWinDateLabel => '中奖日期';

  @override
  String get benefitLotteryWinFundLabel => '对象基金';

  @override
  String get benefitLotteryWinCouponCodeLabel => '优惠券代码';

  @override
  String get benefitLotteryWinConfirmAction => '确认';

  @override
  String get benefitLotteryWinHistoryNote => '可随时在酒店优惠券列表查看中奖记录和优待券';

  @override
  String get benefitLotteryWinMockFundName => '第12号 长野白马';

  @override
  String get benefitLotteryStatusTitle => '优待状态';

  @override
  String get benefitLotteryStatusHeroEyebrow => 'OWNER\'S BENEFIT';

  @override
  String get benefitLotteryStatusHeroTitle => '业主优待';

  @override
  String get benefitLotteryStatusHeroCaption => '想抽时即可参与';

  @override
  String get benefitLotteryStatusFindFundsAction => '查看募集中基金 →';

  @override
  String get benefitLotteryStatusEvaluationTitle => '关于综合评价';

  @override
  String get benefitLotteryStatusPrizeListTitle => '奖品一览';

  @override
  String get benefitLotteryStatusPrizeExampleTitle => '奖品示例';

  @override
  String get benefitLotteryStatusPrizeSubtitle => '赠送一晚住宿';

  @override
  String get benefitLotteryStatusPrizeLockedSubtitle => '赠送一晚住宿 ・ 可在对象设施使用';

  @override
  String benefitLotteryStatusPrizeName(Object grade) {
    return '$grade奖 住宿优待券';
  }

  @override
  String benefitLotteryStatusApproxAmount(Object amount) {
    return '约 $amount';
  }

  @override
  String get benefitLotteryStatusHistoryTitle => '中奖历史';

  @override
  String get benefitLotteryStatusRulesTitle => '使用规则';

  @override
  String get homeAttractionSectionTitle => 'StellaVia 的魅力';

  @override
  String get homeAttractionAreaTitle => '专注于酒店、旅馆与';

  @override
  String get homeAttractionAreaBody => '度假物业。';

  @override
  String get homeAttractionStructureTitle => '投资过的住宿设施，';

  @override
  String get homeAttractionStructureBody => '真的可以入住。';

  @override
  String get homeAttractionFundsTitle => '用双重防护，';

  @override
  String get homeAttractionFundsBody => '守住资产。';

  @override
  String get homeAttractionAreaDetailBody => '这是一种将观光住宿需求直接转化为回报的投资。';

  @override
  String get homeAttractionStructureDetailBody => '旅行体验本身，也能成为回报的一部分。';

  @override
  String get homeAttractionShieldDetailBody => '这是由公司先承担风险的结构。';

  @override
  String get homeAttractionShieldFirstLabel => '第1道盾';

  @override
  String get homeAttractionShieldFirstBody => 'Stella Asset 株式会社的劣后出资';

  @override
  String get homeAttractionShieldSecondLabel => '第2道盾';

  @override
  String get homeAttractionShieldSecondBody => '运营公司的劣后出资';

  @override
  String get homeAttractionShieldFootnote => '每个项目的劣后出资金额不同。详情请查看项目概要栏。';

  @override
  String get homeInvestmentFlowTitle => '投资流程';

  @override
  String get homeInvestmentFlowStep1Title => '会员注册';

  @override
  String get homeInvestmentFlowStep1Body => '通过邮箱立即注册';

  @override
  String get homeInvestmentFlowStep2Title => '本人验证';

  @override
  String get homeInvestmentFlowStep2Body => '安全完成本人认证';

  @override
  String get homeInvestmentFlowStep3Title => '开始投资';

  @override
  String get homeInvestmentFlowStep3Body => '即可投资严选基金';

  @override
  String get homeCampaignRegistrationBonus => '＋ 注册宿主获 3,000 里程';

  @override
  String get homeCampaignTitle => '活动';

  @override
  String get homeFundCampaign => '基金活动';

  @override
  String get homeFirstInvestment => '首次投资基金';

  @override
  String get homeCampaignMaximum => '最高';

  @override
  String homeAccountName(String name) {
    return '$name';
  }

  @override
  String homeRegistrationStep(int step) {
    return '第 $step / 4 步';
  }

  @override
  String get homeRegistrationTitle => '完成正式注册，开始投资';

  @override
  String get homeRegistrationHint => '约需 5 分钟，请准备好身份证件';

  @override
  String get homeReviewTitle => '正在审核正式注册申请';

  @override
  String get homeReviewHint => '审核结果将通过推送通知和邮件发送。';

  @override
  String get homeTasksTitle => '当前待办';

  @override
  String homeTasksCount(int count) {
    return '$count 件';
  }

  @override
  String get homeTasksDepositPending => '待入金';

  @override
  String get homeTasksDepositConfirming => '到账待确认';

  @override
  String get homeTasksSignature => '签署电子合同';

  @override
  String get homeTasksViewAll => '查看全部待办';

  @override
  String get homeTasksViewContract => '查看合同详情';

  @override
  String get homeSummaryLabel => '账户概览';

  @override
  String get homeSummaryRate => '宿主里程获取率';

  @override
  String get homeSummaryMiles => '持有宿主里程';

  @override
  String get homeReminderProfileTitle => '请完成认证';

  @override
  String get homeReminderProfileBody => '请确认登记资料，继续办理认证。';

  @override
  String get homeReminderProfileBadge => '待处理';

  @override
  String get homeReminderVerifyAction => '认证';

  @override
  String get homeReminderEmailVerificationTitle => '邮箱认证';

  @override
  String get homeReminderEmailVerificationBody => '该账户尚未绑定邮箱，请输入邮箱地址并完成认证。';

  @override
  String get homeReminderPhoneVerificationTitle => '手机号认证';

  @override
  String get homeReminderPhoneVerificationBody => '该账户尚未完成手机号认证，请输入手机号并完成认证。';

  @override
  String get homeReminderRealPersonVerificationTitle => '本人认证';

  @override
  String get homeReminderRealPersonVerificationBody => '该账户尚未完成本人认证，请先完成人脸认证。';

  @override
  String get memberProfileEditRequiresFaceVerificationTitle => '需要先完成人脸认证';

  @override
  String get memberProfileEditRequiresFaceVerificationMessage =>
      '修改已提交的身份确认资料前，请先完成人脸认证。';

  @override
  String get walletWithdrawRequiresFaceVerificationTitle => '需要先完成人脸认证';

  @override
  String get walletWithdrawRequiresFaceVerificationMessage => '继续出金前，请先完成人脸认证。';

  @override
  String get homeReminderCoolingOffTitle => 'クーリングオフ期间中';

  @override
  String get homeReminderCoolingOffBody =>
      '「心斋桥商业楼」合同书面交付日 3/2 → 取消期限 3/10（8天）';

  @override
  String get homeReminderCoolingOffBadge => '剩余5天';

  @override
  String get homeReminderCoolingOffAction => '办理取消';

  @override
  String get homeMemberFundsTitle => '宿主基金列表';

  @override
  String get homeFundSubscriptionRate => '认购率';

  @override
  String get homeFeaturedFundsTitle => '最新基金';

  @override
  String get homeFeaturedHotelsTitle => '可用里程预订的酒店';

  @override
  String homeFeaturedFundRemainingDays(Object days) {
    return '剩余 $days 天';
  }

  @override
  String get homeFeaturedFundApplyAction => '申请此基金';

  @override
  String get homeFeaturedFundViewDetailAction => '查看详情';

  @override
  String get homeFeaturedFundsViewAll => '查看全部';

  @override
  String get homeFeaturedHotelsSearch => '找酒店';

  @override
  String get homeViewAllAction => '查看全部';

  @override
  String get homeOfficialSiteAction => 'StellaVia 官网';

  @override
  String get homeOfficialSiteOpenFailed => '无法打开官网。';

  @override
  String get homeEstimatedYieldLabel => '预计年化';

  @override
  String get homeFreeMarketTitle => '自由市场';

  @override
  String get homeFreeMarketStatusListed => '挂牌中';

  @override
  String get homeFreeMarketSoldUnitsLabel => '成交口数';

  @override
  String get homeFreeMarketUnitPriceLabel => '单价';

  @override
  String get homeFreeMarketEmptyState => '当前没有公开挂牌的自由市场项目。';

  @override
  String get homeTagOpen => '募集中';

  @override
  String get homeTagLottery => '抽选';

  @override
  String get homeTagUpcoming => '募集前';

  @override
  String get homeActiveFundsTitle => '运用中基金';

  @override
  String get homeInvestedAmountLabel => '投资金额';

  @override
  String get homeNextDividendLabel => '下次分配计划';

  @override
  String get homeShowMoreAction => '查看更多';

  @override
  String get homeShowLessAction => '收起';

  @override
  String get homeMockFeaturedFundA => '东京都港区 赤坂高端公寓';

  @override
  String get homeMockFeaturedFundB => '大阪市中央区 心斋桥商业楼';

  @override
  String get homeMockFeaturedFundC => '京都市东山区 町家改造酒店';

  @override
  String get homeMockFeaturedMetaA => '12个月 ・ 2亿日元';

  @override
  String get homeMockFeaturedMetaB => '18个月 ・ 1.5亿日元';

  @override
  String get homeMockFeaturedMetaC => '24个月 ・ 3亿日元';

  @override
  String get homeMockActiveFundA => '涩谷区 办公楼 #12';

  @override
  String get homeMockActiveFundB => '名古屋市 物流设施 #09';

  @override
  String get homeMockActiveFundC => '福冈市 住宅基金 #07';

  @override
  String get homeMockActiveFundD => '札幌市 复合设施基金 #03';

  @override
  String get fundListHeading => 'HOTEL FUNDS';

  @override
  String get fundListIntro => '这里列出了正在募集、运用中和过往的基金。可按状态筛选，点击感兴趣的基金查看详情。';

  @override
  String get fundListRiskNotice => '※ 预期收益率不保证未来的投资表现，投资可能发生本金损失。';

  @override
  String get fundListTitle => '基金列表';

  @override
  String get fundListFilterAll => '全部';

  @override
  String get fundListFilterOperating => '运用中';

  @override
  String get fundListFilterOperatingEnded => '运用结束';

  @override
  String get fundListFilterOpen => '募集中';

  @override
  String get fundListFilterUpcoming => '募集前';

  @override
  String get fundListFilterFavorites => '收藏';

  @override
  String get fundListFilterClosed => '募集结束';

  @override
  String get fundListFilterCompleted => '募集完成';

  @override
  String get fundListFilterFailed => '募集失败';

  @override
  String get fundListYieldLabel => '收益率';

  @override
  String get fundListPeriodLabel => '运用期间';

  @override
  String fundListMinimumInvestmentValue(Object amount) {
    return '$amount日元起';
  }

  @override
  String get fundListMethodLabel => '募集方式';

  @override
  String get fundListMethodLottery => '抽选';

  @override
  String get fundListGainTypeIncomeGain => '旅馆运营';

  @override
  String get fundListGainTypeCapitalGain => '不动产开发';

  @override
  String get fundListGainTypeMixed => '开发旅馆并运营';

  @override
  String get fundListMethodUnknown => '未设置';

  @override
  String fundListAppliedAmount(Object amount, Object progress) {
    return '申请金额 $amount（$progress）';
  }

  @override
  String homeFundOfferingStart(String start) {
    return '募集开始 $start';
  }

  @override
  String fundListOpenStartAt(Object start) {
    return '募集开始 $start';
  }

  @override
  String get fundListViewDetail => '详情→';

  @override
  String get fundListLoadError => '获取基金列表失败，请重试。';

  @override
  String get fundListRetry => '重试';

  @override
  String get fundListEmpty => '当前筛选条件下没有基金。';

  @override
  String get fundListStatusOperating => '运用中';

  @override
  String get fundListStatusOperatingEnded => '运用结束';

  @override
  String get fundListStatusOpen => '募集中';

  @override
  String get fundListStatusUpcoming => '募集前';

  @override
  String get fundListStatusClosed => '募集结束';

  @override
  String get fundListStatusCompleted => '募集完成';

  @override
  String get fundListStatusFailed => '募集失败';

  @override
  String get fundListStatusUnknown => '未设置';

  @override
  String fundListVolume(Object number) {
    return 'Vol. $number';
  }

  @override
  String get hotelBrandMark => 'STELLAVIA STAY';

  @override
  String get hotelHeroTitle => '让投资连接更真实的价值。';

  @override
  String get hotelHeroSubtitle => '可预订由 TJ BROTHERS 运营的旅宿。';

  @override
  String get hotelTabHeadline => '京都町家与精选民宿';

  @override
  String get hotelTabSubtitle => '从投资人的城市资产，到可预订的真实旅宿体验。';

  @override
  String get hotelDestinationLabel => '目的地';

  @override
  String get hotelDefaultDestination => '所有地区';

  @override
  String get hotelAreaOsaka => '大阪';

  @override
  String get hotelAreaKyoto => '京都';

  @override
  String get hotelAreaHakuba => '白马';

  @override
  String get hotelPropertyTypeLabel => '房源类型';

  @override
  String get hotelCheckInDateLabel => '入住日期';

  @override
  String get hotelGuestFieldLabel => '入住人数';

  @override
  String get hotelSearchKeywordHint => '酒店名、区域或车站';

  @override
  String get hotelSearchAction => '查询空房';

  @override
  String hotelSearchNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count晚',
      one: '1晚',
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
  String get hotelSearchConditionsTitle => '搜索条件';

  @override
  String get hotelSearchConditionsHint => '点击摘要条后弹出';

  @override
  String get hotelQuickActionUserInfo => '用户信息';

  @override
  String get hotelQuickActionStayBenefits => '宿泊特典';

  @override
  String get hotelQuickActionOrders => '我的订单';

  @override
  String get hotelQuickActionCheckIn => '入住';

  @override
  String get hotelQuickActionContacts => '常用住宿人';

  @override
  String get hotelQuickActionCoupons => '优惠券';

  @override
  String get hotelQuickActionContact => '联系我们';

  @override
  String get hotelTodayCheckInTitle => '入住';

  @override
  String get hotelTodayCheckInEmpty => '没有可办理入住的订单。';

  @override
  String get hotelTodayCheckInAction => '办理入住';

  @override
  String get hotelTodayCheckOutAction => 'Check out';

  @override
  String get hotelTodayCheckInDialogTitle => '办理入住';

  @override
  String get hotelTodayCheckInDialogMessage => '您已到达酒店并正在办理入住手续吗？';

  @override
  String get hotelTodayCheckOutDialogTitle => '退房';

  @override
  String get hotelTodayCheckOutDialogMessage => '要办理退房手续吗？';

  @override
  String get hotelTodayCheckInSuccess => '入住办理成功。';

  @override
  String get hotelTodayCheckInFailed => '入住办理失败。';

  @override
  String get hotelTodayCheckOutSuccess => '退房办理成功。';

  @override
  String get hotelTodayCheckOutFailed => '退房办理失败。';

  @override
  String get hotelTodayCheckInCompleted => '已入住';

  @override
  String get hotelTodayCheckInWaiting => '待办理入住';

  @override
  String get hotelTodayCheckInStaying => '住宿中';

  @override
  String get hotelTodayCheckOutCompleted => '已退房';

  @override
  String get hotelTodayCheckInTimeLabel => '入住时间：';

  @override
  String get hotelTodayCheckOutTimeLabel => '退房时间：';

  @override
  String get hotelTodayCheckInRoomTypeLabel => '房间类型：';

  @override
  String get hotelTodayCheckInRoomNoLabel => '房间号：';

  @override
  String get hotelTodayCheckInGuestLabel => '住宿人：';

  @override
  String get hotelTodayCheckInGuestCountLabel => '人数：';

  @override
  String get hotelTodayCheckInStatusLabel => '入住状态：';

  @override
  String get hotelTodayCheckInRoomPasswordLabel => '房间密码：';

  @override
  String get hotelTodayCheckInNoData => '无数据';

  @override
  String get hotelTodayCheckInWifiLabel => 'Wi-Fi：';

  @override
  String get hotelTodayCheckInWifiValue => 'ID: Tanimachikun\nPW: 12345678';

  @override
  String hotelTodayCheckInWifiPassword(Object password) {
    return '密码：$password';
  }

  @override
  String hotelTodayCheckInRoomNo(Object roomNo) {
    return '房间 $roomNo';
  }

  @override
  String get hotelMemberProfileTitle => '用户信息';

  @override
  String get hotelStayBenefitsTitle => '宿泊特典';

  @override
  String get hotelStayBenefitSingleNightOnly => '宿泊特典仅支持选择一天';

  @override
  String get hotelStayBenefitUnavailableForDate => '当前日期无宿泊特典';

  @override
  String get hotelMemberProfileNickname => '昵称';

  @override
  String get hotelMemberProfileEmail => '邮箱地址';

  @override
  String get hotelMemberProfilePhone => '电话号码';

  @override
  String get hotelMemberProfileGender => '性别';

  @override
  String get hotelMemberProfileBirthday => '生日';

  @override
  String get hotelMemberProfileMemberLevel => '会员等级';

  @override
  String get hotelMemberProfileAboutLevel => '会员说明';

  @override
  String get hotelMemberProfileEdit => '编辑';

  @override
  String get hotelMemberProfileUnset => '待完善';

  @override
  String get hotelMemberProfileGenderMale => '男';

  @override
  String get hotelMemberProfileGenderFemale => '女';

  @override
  String get hotelMemberProfileSave => '保存';

  @override
  String get hotelMemberProfilePhoneCountryCode => '区号';

  @override
  String get hotelMemberProfilePhoneNumber => '手机号';

  @override
  String get hotelMemberProfileSaveSuccess => '用户信息已更新。';

  @override
  String get hotelMemberProfileSaveFailed => '用户信息更新失败，请重试。';

  @override
  String hotelMemberProfileLevelWithDiscount(Object level, int discount) {
    return '$level · $discount% OFF';
  }

  @override
  String get hotelFilterAllTypes => '全部旅宿';

  @override
  String get hotelSortRecommended => '精选推荐';

  @override
  String get hotelSortPriceLow => '价格排序';

  @override
  String get hotelSortPriceHigh => '价格排序';

  @override
  String get hotelSortMiles => '里程';

  @override
  String get hotelSortMilesAscending => '里程从少到多';

  @override
  String get hotelSortMilesDescending => '里程从多到少';

  @override
  String get hotelSortPriceAscending => '价格从低到高';

  @override
  String get hotelSortPriceDescending => '价格从高到低';

  @override
  String get hotelToolbarSort => '排序';

  @override
  String get hotelToolbarFilter => '筛选';

  @override
  String get hotelToolbarMap => '地图';

  @override
  String get hotelMapListButton => '列表';

  @override
  String get hotelMapNearbyButton => '附近';

  @override
  String get hotelGuestAdults => '成人';

  @override
  String get hotelGuestChildren => '儿童';

  @override
  String get hotelGuestAdultAge => '13岁及以上';

  @override
  String get hotelGuestChildAge => '12岁及以下';

  @override
  String get hotelGuestRooms => '入住房间数';

  @override
  String get hotelNoRoomsCount => '搜索结果（有空房的酒店）　0家';

  @override
  String get hotelNoRoomsTitle => '没有符合条件的空房';

  @override
  String get hotelNoRoomsHint => '请调整日期、人数或房间数后重新搜索。';

  @override
  String get hotelChangeCriteria => '修改搜索条件';

  @override
  String get hotelQuotaTitle => '超出同时可预约房间数';

  @override
  String get hotelQuotaBody => '本次搜索超出同时预约上限，无法预订。请前往宿主里程管理页面查看。';

  @override
  String get hotelQuotaCriteria => '搜索条件';

  @override
  String hotelQuotaRequest(String nights, String rooms, int total) {
    return '$nights × $rooms（共 $total 间夜）';
  }

  @override
  String hotelQuotaMaximum(int count) {
    return '最多 $count 间';
  }

  @override
  String get hotelQuotaBooked => '已预约';

  @override
  String get hotelQuotaNote => '退房后将恢复同时可预约的房间额度。请修改入住日期、晚数或房间数后重新搜索。';

  @override
  String get hotelQuotaManagement => '前往宿主里程管理';

  @override
  String hotelGuestRoomQuota(int count) {
    return '还可同时预订 $count 间';
  }

  @override
  String hotelGuestSummary(int guests, int rooms) {
    return '$guests位成人 · $rooms间';
  }

  @override
  String hotelSummaryAdults(int count) {
    return '$count位成人';
  }

  @override
  String hotelSummaryChildren(int count) {
    return '$count名儿童';
  }

  @override
  String hotelSummaryRooms(int count) {
    return '$count间客房';
  }

  @override
  String hotelSearchGuestCounts(int adults, int children) {
    return '$adults位成人・$children名儿童';
  }

  @override
  String hotelGuestDetailedSummary(int adults, int children, int rooms) {
    return '$adults位成人・$children名儿童・$rooms间客房';
  }

  @override
  String get hotelDetailStayDateLabel => '入住日期 · 退房日期';

  @override
  String get hotelDetailGuestRoomLabel => '入住人数 · 客房';

  @override
  String get hotelDetailAvailableRooms => '可选房型';

  @override
  String hotelDetailRemainingRoomsShort(int count) {
    return '剩余 $count 间';
  }

  @override
  String hotelDetailMinimumStay(int count) {
    return '最低入住天数$count天';
  }

  @override
  String hotelDetailRoomCapacity(int count) {
    return '可住 $count 人';
  }

  @override
  String hotelDetailRoomBaseOccupancy(int count) {
    return '基础人数 $count 人';
  }

  @override
  String hotelDetailRoomArea(Object size) {
    return '面积 $size㎡';
  }

  @override
  String hotelDetailBedrooms(int count) {
    return '卧室 $count 间';
  }

  @override
  String hotelDetailBathrooms(int count) {
    return '浴室 $count 间';
  }

  @override
  String hotelDetailBedSummary(Object name, int quantity, Object width) {
    return '$name：$quantity张$width';
  }

  @override
  String get hotelRoomBedUnitDefault => '张';

  @override
  String get hotelRoomBedUnitFuton => '张';

  @override
  String hotelRoomBedSummary(Object name, int quantity, Object unit) {
    return '$name：$quantity$unit';
  }

  @override
  String hotelRoomBedSummaryWithWidth(Object summary, Object width) {
    return '$summary（$width）';
  }

  @override
  String hotelRoomBedWidth(Object width) {
    return '宽${width}cm';
  }

  @override
  String get hotelRoomFacilitiesTitle => '房间设施';

  @override
  String get hotelRoomDescriptionTitle => '房间详情';

  @override
  String get hotelRoomFacilityGuestRoom => '客房';

  @override
  String get hotelRoomFacilityBathroomAmenities => '浴室设备';

  @override
  String get hotelRoomFacilitySupplies => '备品';

  @override
  String get hotelRoomFacilityLending => '借用品';

  @override
  String get hotelDetailPayableAmount => '应付金额';

  @override
  String hotelDetailTaxNote(int nights, int rooms) {
    return '$nights天 · $rooms间';
  }

  @override
  String get hotelDetailBookNow => '立即预订';

  @override
  String get hotelDetailUseStayBenefitBookNow => '使用宿泊特典预订';

  @override
  String get hotelMilesTabLabel => '里程预约';

  @override
  String get hotelDetailOrdinaryBookNow => '普通预订';

  @override
  String hotelStayBenefitStatusAvailable(Object amount) {
    return '宿泊特典券可用 · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitStatusChecking => '正在确认宿泊特典券可用性';

  @override
  String get hotelStayBenefitStatusInfoUnavailable => '无法确认宿泊特典券可用性';

  @override
  String get hotelStayBenefitStatusDateUnavailable => '当前日期不支持宿泊特典';

  @override
  String get hotelStayBenefitStatusOneNightOnly => '宿泊特典券仅支持 1 晚住宿';

  @override
  String get hotelStayBenefitStatusOneRoomOnly => '宿泊特典券仅支持预订 1 个房间';

  @override
  String get hotelStayBenefitStatusNoTicket => '暂无可用宿泊特典券';

  @override
  String hotelStayBenefitStatusAmountInsufficient(Object amount) {
    return '宿泊特典券额度不足，当前订单不可使用 · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitOrdinaryBookingTitle => '按普通预订继续';

  @override
  String get hotelStayBenefitOrdinaryBookingMessage =>
      '当前条件不可使用宿泊特典券，本次将按普通预订继续。';

  @override
  String get hotelStayBenefitOrdinaryBookingConfirm => '继续普通预订';

  @override
  String get hotelStayBenefitTicketConfirmTitle => '宿泊特典券';

  @override
  String get hotelStayBenefitTicketChecking => '正在确认可用券';

  @override
  String get hotelStayBenefitTicketNotSelected => '未选择';

  @override
  String hotelStayBenefitTicketSelected(Object amount, Object ticketNo) {
    return '¥$amount日元 · $ticketNo';
  }

  @override
  String get hotelStayBenefitNoSuitableTicketTitle => '暂无适合的宿泊特典券';

  @override
  String get hotelStayBenefitNoSuitableTicketMessage =>
      '当前没有额度大于订单金额的宿泊特典券，是否继续预约？';

  @override
  String get hotelStayBenefitNoSuitableTicketConfirm => '继续预约';

  @override
  String get hotelDetailSelectRoomFirst => '请先选择房型';

  @override
  String get hotelAssignOccupancyFailed => '房间数量更新失败，请稍后再试。';

  @override
  String get hotelAssignOccupancyDialogTitle => '提示';

  @override
  String get hotelAssignOccupancyDialogConfirm => '确定';

  @override
  String hotelDetailExtraGuestCount(int count) {
    return '追加料金人数：$count人';
  }

  @override
  String hotelDetailExtraGuestPrice(Object price) {
    return '追加料金：$price';
  }

  @override
  String get hotelDetailBookingComingSoon => '预订流程稍后接入';

  @override
  String get hotelCurrencyCode => '日元';

  @override
  String get hotelBookingConfirmTitle => '预订确认';

  @override
  String get hotelBookingCheckInDate => '入住日期';

  @override
  String get hotelBookingCheckOutDate => '退房日期';

  @override
  String get hotelBookingOfficialBooking => '公寓式酒店 · 按房间预订';

  @override
  String get hotelBookingSelectedRooms => '已选择的房型：';

  @override
  String get hotelBookingEditContent => '更改预约内容';

  @override
  String get hotelBookingCouponOff => '优惠券可用';

  @override
  String get hotelBookingCoupons => '优惠券';

  @override
  String hotelBookingCouponsAvailable(int count) {
    return '$count张可用';
  }

  @override
  String get hotelBookingNoCoupons => '暂无可用';

  @override
  String get hotelCouponsTitle => '优惠券';

  @override
  String hotelCouponsOrdinarySegment(int count) {
    return '优惠券 $count';
  }

  @override
  String hotelFundBenefitTicketsSegment(int count) {
    return '宿泊特典 $count';
  }

  @override
  String get hotelCouponsEmpty => '暂无优惠券';

  @override
  String get hotelFundBenefitTicketsEmpty => '暂无宿泊特典券';

  @override
  String get hotelMemberContactsTitle => '常用住宿人';

  @override
  String get hotelMemberContactsEmpty => '暂无常用住宿人。';

  @override
  String get hotelMemberContactsDefault => '默认';

  @override
  String get hotelMemberContactsAddAction => '添加联系人';

  @override
  String get hotelMemberContactsEditTitle => '编辑联系人';

  @override
  String get hotelMemberContactsSaveAction => '保存';

  @override
  String get hotelMemberContactsRequiredMessage => '请填写必填项目。';

  @override
  String get hotelMemberContactsSavedMessage => '联系人已保存。';

  @override
  String get hotelMemberContactsSaveFailedMessage => '联系人保存失败。';

  @override
  String get hotelMemberContactsCountryLoading => '正在加载国家/地区';

  @override
  String get hotelMemberContactsDeleteAction => '删除';

  @override
  String get hotelMemberContactsDeleteConfirmTitle => '删除联系人？';

  @override
  String get hotelMemberContactsDeleteConfirmMessage => '删除后无法恢复此联系人。';

  @override
  String get hotelMemberContactsDeletedMessage => '联系人已删除。';

  @override
  String get hotelMemberContactsDeleteFailedMessage => '联系人删除失败。';

  @override
  String get hotelBookingUseSavedContactAction => '已录入住宿人';

  @override
  String get hotelCouponsSelectTitle => '选择优惠券';

  @override
  String get hotelCouponsClearSelection => '不使用';

  @override
  String hotelCouponsAvailableSegment(int count) {
    return '可用 $count';
  }

  @override
  String hotelCouponsUnavailableSegment(int count) {
    return '不可用 $count';
  }

  @override
  String get hotelCouponTypeDiscount => '折扣券';

  @override
  String get hotelCouponTypeVoucher => '代金券';

  @override
  String get hotelCouponTypeSpecial => '特殊券';

  @override
  String hotelCouponsQuantity(int count) {
    return '$count张';
  }

  @override
  String hotelCouponsValidPeriod(Object begin, Object end) {
    return '$begin - $end';
  }

  @override
  String get hotelCouponSpecialPrimarySuffix => '天';

  @override
  String get hotelCouponSpecialSecondary => '晚';

  @override
  String get hotelFundBenefitTicketAmountCaption => '我的基金宿泊特典';

  @override
  String get hotelFundBenefitTicketNoLabel => '券编号';

  @override
  String get hotelFundBenefitTicketGrantMethodLabel => '发放方式';

  @override
  String get hotelFundBenefitTicketGrantDateLabel => '发放时间';

  @override
  String get hotelFundBenefitTicketUsedDateLabel => '使用时间';

  @override
  String get hotelFundBenefitTicketOrderLabel => '订单ID';

  @override
  String get hotelFundBenefitTicketGrantMethodSystem => '系统发放';

  @override
  String get hotelFundBenefitTicketGrantMethodManual => '人工发放';

  @override
  String get hotelFundBenefitTicketStatusUnused => '未使用';

  @override
  String get hotelFundBenefitTicketStatusUsed => '已使用';

  @override
  String get hotelFundBenefitTicketStatusVoided => '已作废';

  @override
  String get hotelFundBenefitTicketStatusUnknown => '未知';

  @override
  String get hotelBookingPaymentTitle => '请选择支付方式';

  @override
  String get hotelBookingCreditCardPay => '信用卡支付';

  @override
  String get hotelBookingAccountBalancePay => '待机资金支付';

  @override
  String get hotelBookingAccountBalanceLoading => '正在读取可用余额';

  @override
  String hotelBookingAccountBalanceAvailable(num balance) {
    return '可用余额：$balance 日元';
  }

  @override
  String hotelBookingRegisteredCards(int count) {
    return '$count张已绑定信用卡';
  }

  @override
  String get hotelBookingAddCreditCard => '新增信用卡';

  @override
  String get hotelBookingAlipay => 'Alipay';

  @override
  String get hotelBookingWechatPay => 'WechatPay';

  @override
  String get hotelBookingBookerInfoTitle => '请填写预约人的信息';

  @override
  String get hotelBookingRoomGuestInfoTitle => '请填写房间入住人的信息';

  @override
  String get hotelBookingGuestName => '入住人姓名';

  @override
  String get hotelBookingLastName => '姓氏';

  @override
  String get hotelBookingFirstName => '名字';

  @override
  String get hotelBookingCountryRegion => '国家/地区';

  @override
  String get hotelBookingEmail => '电子邮件';

  @override
  String get hotelBookingPhoneNumber => '手机号码';

  @override
  String get hotelBookingAdults => '成人数量';

  @override
  String get hotelBookingChildren => '儿童数量';

  @override
  String get hotelBookingInvoice => '发票';

  @override
  String get hotelBookingUseGuestName => '默认使用预订人姓名';

  @override
  String get hotelBookingUseBookerInfoForGuest => '使用预订人信息';

  @override
  String get hotelBookingInvoiceTitle => '抬头';

  @override
  String get hotelBookingMessageTitle => '预订留言';

  @override
  String get hotelBookingMessageHint => '无法保证满足您的特殊要求，但我们将尽力满足您的要求';

  @override
  String get hotelBookingConfirmAction => '确认预订';

  @override
  String get hotelBookingRequiredFieldsMissing => '请填写预约人的必填信息。';

  @override
  String get hotelBookingRoomGuestRequiredFieldsMissing => '请填写每个房间入住人的必填信息。';

  @override
  String get hotelBookingCreateFailed => '预下单失败，请稍后再试。';

  @override
  String get hotelPaymentComingSoon => '支付流程稍后接入';

  @override
  String get hotelPaymentPageTitle => '支付';

  @override
  String get hotelPaymentOrderIdLabel => '订单号';

  @override
  String get hotelPaymentSelectCreditCardTitle => '选择信用卡';

  @override
  String get hotelPaymentSecureTitle => '信用卡认证';

  @override
  String get hotelPaymentNoCreditCard => '请先添加信用卡。';

  @override
  String get hotelPaymentCreditCardFailed => '信用卡支付失败，请稍后再试。';

  @override
  String get hotelPaymentCreditCardSuccess => '支付成功，请查看订单。';

  @override
  String get hotelPaymentNativeConfigMissing => '支付 App 配置缺失。';

  @override
  String get hotelPaymentWechatNotInstalled => '未安装微信。';

  @override
  String get hotelPaymentAlipayNotInstalled => '未安装支付宝。';

  @override
  String get hotelPaymentNativePayloadMissing => '无法发起支付，请稍后再试。';

  @override
  String get hotelPaymentNativeFailed => '支付失败，请稍后再试。';

  @override
  String get hotelPaymentNativeCancelled => '支付已取消。';

  @override
  String get hotelPaymentNativeSuccess => '支付成功，请查看订单。';

  @override
  String get hotelPaymentAccountBalanceInsufficient => '待机资金余额小于待支付金额。';

  @override
  String get hotelPaymentAddCreditCardAndPay => '添加信用卡并支付';

  @override
  String get hotelPaymentExitTitle => '支付尚未完成';

  @override
  String get hotelPaymentExitMessage => '关闭此页面可能会中断当前支付流程。确定要退出吗？';

  @override
  String get hotelPaymentExitConfirm => '退出';

  @override
  String get hotelBookingResultAppBarTitle => '预订结果';

  @override
  String get hotelBookingResultTitle => '您的预订尚未完成';

  @override
  String get hotelBookingResultSuccessTitle => '预订成功';

  @override
  String get hotelBookingResultOrderNumber => '预约编号';

  @override
  String get hotelBookingResultPaymentMethod => '支付方式';

  @override
  String get hotelBookingResultPaymentAmount => '支付金额';

  @override
  String get hotelBookingResultNoticeTitle => '请在15分钟内完成支付';

  @override
  String get hotelBookingResultNotice =>
      '本页面会从 MR.T Travel 跳转到支付信息输入页面。点击下方按钮后将进入支付信息输入流程。若15分钟内未完成支付，订单将被取消。';

  @override
  String get hotelBookingServiceProviderFooter => '住宿预订服务由 MR.T Travel 株式会社提供。';

  @override
  String get hotelBookingResultBackToOrders => '订单履历';

  @override
  String get hotelBookingResultPay => '去支付';

  @override
  String get hotelOrdersTitle => '我的订单';

  @override
  String get hotelOrdersFilterAll => '全部';

  @override
  String get hotelOrdersFilterAwaitingPayment => '待支付';

  @override
  String get hotelOrdersFilterBooked => '已预约';

  @override
  String get hotelOrdersFilterCancelled => '已取消';

  @override
  String get hotelOrdersEmpty => '暂无订单';

  @override
  String get hotelOrdersLoadMore => '加载更多';

  @override
  String get hotelOrdersOrderNoPrefix => '订单号 #';

  @override
  String get hotelOrdersAmountLabel => '订单金额';

  @override
  String get hotelOrdersCheckInLabel => '入住';

  @override
  String get hotelOrdersCheckOutLabel => '退房';

  @override
  String get hotelOrdersRebookAction => '再次预订';

  @override
  String get hotelOrdersCancelAction => '取消';

  @override
  String get hotelOrdersDetailAction => '查看详情';

  @override
  String get hotelOrdersRebookComingSoon => '再次预订流程稍后接入';

  @override
  String get hotelOrdersCancelComingSoon => '取消功能稍后接入';

  @override
  String get hotelOrdersCancelSuccess => '取消成功';

  @override
  String get hotelOrdersCancelFailed => '取消订单失败，请稍后再试。';

  @override
  String get hotelOrdersDetailComingSoon => '订单详情稍后接入';

  @override
  String get hotelOrderDetailTitle => '订单详情';

  @override
  String get hotelOrderDetailBookingTypeRoom => '按房间预订';

  @override
  String get hotelOrderDetailGuestCountLabel => '住宿人数';

  @override
  String get hotelOrderDetailTotalAmount => '合计金额';

  @override
  String get hotelOrderDetailCheckInGuide => '入住指南';

  @override
  String get hotelOrderDetailNoGuide => '暂无入住指南';

  @override
  String get hotelOrderDetailGatePassword => '大门密码';

  @override
  String get hotelOrderDetailCopy => '复制';

  @override
  String get hotelOrderDetailCopied => '已复制';

  @override
  String get hotelOrderDetailBookerInfo => '预约者信息';

  @override
  String get hotelOrderDetailGuestInfo => '入住者信息';

  @override
  String hotelOrderDetailGuestBadge(Object count) {
    return '$count名';
  }

  @override
  String get hotelOrderDetailCustomerName => '顾客名';

  @override
  String get hotelOrderDetailNationality => '国家/地区';

  @override
  String get hotelOrderDetailEmail => '邮箱';

  @override
  String get hotelOrderDetailPhone => '电话号码';

  @override
  String get hotelOrderDetailCreatedAt => '创建时间';

  @override
  String get hotelOrderDetailAdult => '成人';

  @override
  String get hotelOrderDetailRoomNumber => '房间号';

  @override
  String get hotelOrderDetailLocation => '位置';

  @override
  String get hotelOrderDetailCancelPolicy => '取消政策';

  @override
  String get hotelOrderDetailPayNow => '立即支付';

  @override
  String get hotelOrderDetailRefundRequest => '申请退款';

  @override
  String get hotelOrderDetailNotCheckedIn => '未入住';

  @override
  String get hotelOrderDetailCheckedIn => '已入住';

  @override
  String get hotelOrderDetailMoreComingSoon => '更多操作稍后接入';

  @override
  String get hotelOrderDetailMoreMenuTitle => '更多操作';

  @override
  String get hotelOrderDetailPaymentComingSoon => '支付流程稍后接入';

  @override
  String get hotelOrderDetailRefundComingSoon => '退款流程稍后接入';

  @override
  String get hotelOrderDetailPaymentInfo => '订单支付信息';

  @override
  String get hotelOrderDetailOrderTime => '下单时间';

  @override
  String get hotelOrderDetailOrderStatus => '订单状态';

  @override
  String get hotelOrderDetailCouponDiscount => '优惠金额';

  @override
  String get hotelOrderDetailCouponUnused => '未使用优惠券';

  @override
  String hotelOrderDetailStayBenefitDiscount(Object amount, Object ticketNo) {
    return '宿泊特典・$amount（$ticketNo）';
  }

  @override
  String get hotelOrderDetailPaidAmount => '支付金额';

  @override
  String get hotelOrderDetailPaymentStatus => '支付状态';

  @override
  String get hotelOrderDetailReceiptTitle => '领收书';

  @override
  String get hotelOrderInvoiceReceiptTitleLabel => '领收书・宛名';

  @override
  String get hotelOrderInvoiceEmailLabel => '请输入邮箱地址';

  @override
  String get hotelOrderInvoiceDownloadAction => '下载';

  @override
  String get hotelOrderInvoiceValidationMessage => '请填写领收书宛名和邮箱地址。';

  @override
  String get hotelOrderInvoiceRequested => '领收书请求已提交。';

  @override
  String get hotelOrderInvoiceFailed => '领收书下载失败，请稍后再试。';

  @override
  String get hotelOrderDetailBookingComment => '预订留言信息';

  @override
  String get hotelOrderDetailRoomGuestCount => '房间入住人数';

  @override
  String get hotelPaymentStatusNotPaid => '待支付';

  @override
  String get hotelPaymentStatusInvalidPaid => '支付无效';

  @override
  String get hotelPaymentStatusPartialPay => '部分支付';

  @override
  String get hotelPaymentStatusPaid => '支付完成';

  @override
  String get hotelPaymentStatusOverpaid => '超额支付';

  @override
  String get hotelPaymentStatusNotRefunded => '未退款';

  @override
  String get hotelPaymentStatusRefunding => '退款中';

  @override
  String get hotelPaymentStatusPartialRefunded => '部分退款';

  @override
  String get hotelPaymentStatusRefunded => '退款完成';

  @override
  String get hotelDetailNoRooms => '暂无可订房型';

  @override
  String get hotelDetailFacilities => '设施设备';

  @override
  String get hotelFeatureDetailsLink => '详情';

  @override
  String get hotelDetailDescription => '房源详情';

  @override
  String get hotelDetailSurrounding => '周边环境';

  @override
  String get hotelDetailTravel => '出行信息';

  @override
  String get hotelDetailCheckInGuide => '入住指南';

  @override
  String get hotelDetailPolicy => '房屋守则';

  @override
  String get hotelDetailRefundPolicy => '取消政策';

  @override
  String get hotelDetailCheckInTime => '入住/退房时间';

  @override
  String hotelDetailCheckInAfter(Object time) {
    return '$time 后入住';
  }

  @override
  String hotelDetailCheckOutBefore(Object time) {
    return '$time 前退房';
  }

  @override
  String get hotelDetailContact => '联系电话';

  @override
  String get hotelDetailShowMoreAction => '查看更多';

  @override
  String get hotelDetailAddress => '位置';

  @override
  String get hotelMapAppPickerTitle => '请选择';

  @override
  String get hotelMapAppNotInstalled => '未安装该应用。';

  @override
  String hotelDetailPerStay(int nights) {
    return ' / $nights晚';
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
  String get hotelDiscountDetailTitle => '折扣详情';

  @override
  String get hotelDiscountDetailOriginalPrice => '原价';

  @override
  String get hotelDiscountDetailDiscount => '折扣';

  @override
  String get hotelDiscountDetailFinalPrice => '折扣后价格';

  @override
  String get hotelDiscountDetailBookAction => '预订';

  @override
  String get hotelDiscountDetailLoadFailed => '折扣详情加载失败。';

  @override
  String hotelResultsCount(int count) {
    return '$count个住宿';
  }

  @override
  String get hotelUnnamedProperty => '酒店';

  @override
  String get hotelUnavailable => '暂不可订';

  @override
  String get hotelPriceAsk => '价格待确认';

  @override
  String get hotelPricePerNight => ' 起 / 晚';

  @override
  String hotelCardMeta(Object location, int count) {
    return '$location · 最大住宿人数 $count';
  }

  @override
  String hotelRemainingRooms(int count) {
    return '剩余 $count 间';
  }

  @override
  String hotelRemainingRoomsFew(int count) {
    return '仅剩余：$count间';
  }

  @override
  String get hotelRemainingRoomsMany => '剩余4间房以上';

  @override
  String hotelRemainingBuildingsFew(int count) {
    return '剩余 $count 栋';
  }

  @override
  String get hotelRemainingBuildingsMany => '剩余4栋以上';

  @override
  String get hotelBuildingTypeApartment => '公寓型';

  @override
  String get hotelBuildingTypeMachiya => '町屋';

  @override
  String get hotelBuildingTypeTownhouse => '联排别墅';

  @override
  String get hotelNoRooms => '无空房';

  @override
  String get hotelRefreshFailed => '刷新失败，已保留上次结果。';

  @override
  String get hotelLoadFailed => '酒店列表加载失败。';

  @override
  String get hotelEmptyResults => '当前条件下没有可显示的酒店。';

  @override
  String get discussionTabHeadline => '投资讨论板块（框架）';

  @override
  String get discussionTabSubtitle => '类似留言版的互动区，后续支持回复、点赞、置顶与审核。';

  @override
  String get discussionTabReplyAction => '回复';

  @override
  String get kizunarkSubtitle => '投资者社区';

  @override
  String get kizunarkInvestorOnlyNotice => '仅限投资者发文及留言';

  @override
  String get kizunarkComposePlaceholder => '分享你的投资观点...';

  @override
  String get kizunarkAssociateFundAction => '关联基金';

  @override
  String get kizunarkAssociateFundSheetTitle => '选择关联的基金';

  @override
  String get kizunarkAssociateFundEmpty => '当前没有可关联的运用中基金。';

  @override
  String get kizunarkPostAction => '发布';

  @override
  String get kizunarkReplyPlaceholder => '输入评论...';

  @override
  String get kizunarkReplySendAction => '发送';

  @override
  String get kizunarkJustNow => '刚刚';

  @override
  String kizunarkTimeMinutesAgo(int count) {
    return '$count分钟前';
  }

  @override
  String kizunarkTimeHoursAgo(int count) {
    return '$count小时前';
  }

  @override
  String get kizunarkFallbackDisplayName => '投资者**';

  @override
  String get kizunarkFallbackHandle => 'user***@';

  @override
  String get kizunarkInvestorBadge => '投资者';

  @override
  String get kizunarkPostSuccessNotice => '发布成功！';

  @override
  String get kizunarkReplySuccessNotice => '评论已发送！';

  @override
  String get kizunarkSendFailedDialogTitle => '发送失败';

  @override
  String get kizunarkSendFailedDraftSavedMessage => '发送失败，已经保存到草稿箱。';

  @override
  String get kizunarkSendFailedRetryAction => '再次发送';

  @override
  String kizunarkSendingQueueTitle(int count) {
    return '正在发送 $count 个帖子...';
  }

  @override
  String get kizunarkDeleteAction => '删除';

  @override
  String get kizunarkDeleteConfirmTitle => '确认删除这条评论？';

  @override
  String get kizunarkDeleteConfirmBody => '删除后无法恢复。';

  @override
  String get kizunarkDeleteCancelAction => '取消';

  @override
  String get kizunarkDeleteConfirmAction => '删除';

  @override
  String get kizunarkDeleteSuccessNotice => '评论已删除。';

  @override
  String get kizunarkDeleteFailedNotice => '删除评论失败，请稍后重试。';

  @override
  String get kizunarkCopyAction => '复制';

  @override
  String get kizunarkCopySuccessNotice => '消息已复制。';

  @override
  String get kizunarkMenuCancelAction => '取消';

  @override
  String get kizunarkLoginRequiredToPost => '发帖和评论需要先登录';

  @override
  String get kizunarkGuestLoginPrompt => '如需评论，请登录或注册。';

  @override
  String get kizunarkEmptyState => '还没有帖子，来发起第一条讨论吧。';

  @override
  String get kizunarkEntryTitle => '分享投资话题';

  @override
  String get kizunarkEntrySubtitle => '可以附加关联基金和图片';

  @override
  String get kizunarkComposeSheetTitle => '创建帖子';

  @override
  String get kizunarkComposeCloseAction => '取消';

  @override
  String get kizunarkComposeAuthorLabel => '你的投资话题';

  @override
  String get kizunarkComposeDraftAction => '草稿';

  @override
  String get kizunarkComposeDeleteDraftAction => '删除';

  @override
  String get kizunarkComposeSaveDraftAction => '保存草稿';

  @override
  String get kizunarkDraftListTitle => '草稿';

  @override
  String get kizunarkDraftEmptyState => '暂无草稿';

  @override
  String get kizunarkDraftLoadError => '草稿读取失败';

  @override
  String get kizunarkDraftDeleteAction => '删除';

  @override
  String get kizunarkDraftDeleteConfirmTitle => '删除草稿？';

  @override
  String get kizunarkDraftDeleteConfirmBody => '删除后无法恢复。';

  @override
  String get kizunarkDraftImageOnlyLabel => '图片草稿';

  @override
  String get kizunarkDraftPostTypeLabel => '留言';

  @override
  String get kizunarkDraftReplyTypeLabel => '回复';

  @override
  String get kizunarkDraftThreadUnavailableNotice => '原留言暂时无法打开，请刷新后重试。';

  @override
  String get kizunarkComposeAudienceEveryone => '每个人';

  @override
  String get kizunarkComposeReplyPermissionEveryone => '所有人可以回复';

  @override
  String get kizunarkAddImageAction => '添加图片';

  @override
  String kizunarkImageCounter(int count) {
    return '$count / 4';
  }

  @override
  String get kizunarkReplySheetTitle => '创建回复';

  @override
  String kizunarkReplyAuthorLabel(String name) {
    return '回复 $name 先生/女士';
  }

  @override
  String get kizunarkReplyTargetLabel => '回复对象';

  @override
  String kizunarkRepliesTitle(int count) {
    return '$count 条回复';
  }

  @override
  String get kizunarkRepliesSectionTitle => '回复';

  @override
  String get kizunarkWriteReplyAction => '写回复';

  @override
  String get investmentTabHeadline => '投资相关模块（框架）';

  @override
  String get investmentTabSubtitle => '后续承接产品列表、持仓、申购赎回、账单等能力。';

  @override
  String get investmentTabPortfolioLabel => '持仓项目';

  @override
  String get investmentTabWatchlistLabel => '关注列表';

  @override
  String get profileTabHeadline => '个人中心（框架）';

  @override
  String get profileTabSubtitle => '管理账号资料、详细信息录入、偏好设置与会员状态。';

  @override
  String get settingsTabHeadline => '设置';

  @override
  String get settingsTabSubtitle => '账号、安全、法定文档与偏好设置将在此统一管理。';

  @override
  String get homeMenuNews => '新闻 / 专栏';

  @override
  String get homeMenuAbout => '关于我们';

  @override
  String get homeMenuRegister => '注册会员';

  @override
  String get homeMenuJapanese => 'JP';

  @override
  String get homeMenuEnglish => 'EN';

  @override
  String get menuTitle => '菜单';

  @override
  String get menuSectionAccount => '账户';

  @override
  String get menuSectionSecurity => '安全';

  @override
  String get menuSectionDocsTax => '文档与税务';

  @override
  String get menuSectionPreferences => '设置';

  @override
  String get menuSectionSupport => '支持';

  @override
  String get menuItemTheme => '主题';

  @override
  String get menuItemEditProfile => '会员资料';

  @override
  String get memberProfileBankAccounts => '提现账户';

  @override
  String get memberProfileOverviewTitle => '会员基本情报';

  @override
  String get memberProfileOverviewStatusEmailUnbound => '未绑定邮箱';

  @override
  String get memberProfileOverviewStatusIncomplete => '未完成';

  @override
  String get memberProfileOverviewStatusUnverified => '未认证';

  @override
  String get memberProfileOverviewStatusPending => '待审核';

  @override
  String get memberProfileOverviewStatusFailed => '认证失败';

  @override
  String get memberProfileOverviewStatusVerified => '已认证';

  @override
  String get memberProfileOverviewUnverifiedTitle => '立即完成本人验证（约3分钟）';

  @override
  String get memberProfileOverviewUnverifiedMessage =>
      '完成本人验证后，即可使用3,000 日元投资金开始投资。';

  @override
  String get memberProfileOverviewFailedTitle => '认证失败';

  @override
  String get memberProfileOverviewFailedMessage => '请重新进入会员资料录入流程并再次认证。';

  @override
  String get memberProfileOverviewStartIntakeAction => '前往资料录入';

  @override
  String get commonEditText => '编辑';

  @override
  String get commonReplaceText => '更换';

  @override
  String get menuItemBankSettings => '提现账户管理';

  @override
  String get menuItemCreditCardSettings => '信用卡管理';

  @override
  String get creditCardListTitle => '信用卡管理';

  @override
  String get creditCardManagementSubtitle => '管理用于酒店预订付款的信用卡';

  @override
  String get creditCardSettingsTitle => '添加信用卡';

  @override
  String get creditCardAddAction => '添加信用卡';

  @override
  String get creditCardRegisteredSectionTitle => '已绑定信用卡';

  @override
  String get creditCardAddSectionTitle => '卡片信息';

  @override
  String get creditCardNoRegistered => '暂无已绑定的信用卡。';

  @override
  String get creditCardMaskedCardFallback => '信用卡信息';

  @override
  String get creditCardDefaultChip => '默认';

  @override
  String get creditCardNumberLabel => '卡号';

  @override
  String get creditCardHolderLabel => '持卡人';

  @override
  String get creditCardExpiryLabel => '有效期限';

  @override
  String get creditCardMonthHint => 'Month';

  @override
  String get creditCardYearHint => 'Year';

  @override
  String get creditCardCvvLabel => 'CVV';

  @override
  String get creditCardBankContactHint => '请输入银行登记邮箱或电话号码';

  @override
  String get creditCardBankEmailLabel => '银行登记邮箱';

  @override
  String get creditCardIntlCodeLabel => '国际区号';

  @override
  String get creditCardMobileLabel => '银行登记手机号';

  @override
  String get creditCardDefaultPaymentLabel => '默认支付方式，将用于之后的订单支付。';

  @override
  String get creditCardBackAction => '返回';

  @override
  String get creditCardSaveAction => '保存卡片信息';

  @override
  String get creditCardSaved => '卡片信息已保存。';

  @override
  String get creditCardDeleteAction => '删除';

  @override
  String get creditCardDeleteConfirmTitle => '删除信用卡？';

  @override
  String get creditCardDeleteConfirmBody => '此卡片将从已保存的支付方式中移除。';

  @override
  String get creditCardDeleted => '卡片信息已删除。';

  @override
  String get creditCardDeleteFailed => '卡片信息删除失败。';

  @override
  String get creditCardValidationRequired => '请填写卡片信息和联系方式。';

  @override
  String get creditCardTokenKeyMissing => '卡片校验 Key 尚未配置。';

  @override
  String get creditCardTokenFailed => '无法校验卡片信息。';

  @override
  String get creditCardPreviewCardHolder => 'Card Holder';

  @override
  String get creditCardPreviewFullName => 'FULL NAME';

  @override
  String get creditCardPreviewExpires => 'Expires';

  @override
  String get creditCardPreviewUnknown => 'Unknown';

  @override
  String get menuItemChangePassword => '修改密码';

  @override
  String get menuItemTwoFactor => '双重认证';

  @override
  String get settingsTwoFactorDescription => '管理邮箱和手机号的认证状态。';

  @override
  String get settingsEmailVerificationTitle => '邮箱认证';

  @override
  String get settingsPhoneVerificationTitle => '手机号认证';

  @override
  String get settingsFaceVerificationTitle => '人脸认证';

  @override
  String get settingsVerificationStatusVerified => '已认证';

  @override
  String get settingsVerificationStatusUnverified => '未认证';

  @override
  String get settingsVerificationEmailLabel => '已认证邮箱';

  @override
  String get settingsVerificationPhoneLabel => '已认证号码';

  @override
  String get settingsVerificationLastUpdatedLabel => '最近认证';

  @override
  String get settingsEmailVerificationDescription => '向当前邮箱发送验证码，并更新邮箱认证状态。';

  @override
  String get settingsCurrentEmailLabel => '当前邮箱';

  @override
  String get settingsEmailUnavailable => '尚未登记邮箱。';

  @override
  String get settingsEmailVerificationInputDescription => '请输入用于认证的邮箱，并发送验证码。';

  @override
  String get settingsEmailAutoFillHint => '请输入邮件中的验证码以完成认证。';

  @override
  String get settingsEmailVerifyAction => '认证邮箱';

  @override
  String get settingsEmailCodeRequired => '请先输入验证码。';

  @override
  String get settingsEmailCodeSent => '验证码已发送。';

  @override
  String get settingsEmailVerificationSuccess => '邮箱认证完成。';

  @override
  String get settingsEmailVerifiedReadonlyDescription => '已认证邮箱无法在此页面修改。';

  @override
  String get settingsPhoneVerificationDescription =>
      '向当前已登记手机号发送一次性验证码，并在本设备更新认证状态。';

  @override
  String get settingsCurrentPhoneLabel => '当前手机号';

  @override
  String get settingsPhoneUnavailable => '尚未登记手机号。';

  @override
  String get settingsPhoneVerificationPhoneMissing => '请先到会员资料中登记手机号。';

  @override
  String get settingsPhoneVerificationInputDescription =>
      '请输入用于认证的手机号，并发送一次性验证码。';

  @override
  String get settingsPhoneAutoFillHint => '在支持的设备上，短信验证码会作为自动填充候选显示。';

  @override
  String get settingsPhoneVerifyAction => '认证手机号';

  @override
  String get settingsPhoneCodeRequired => '请先输入验证码。';

  @override
  String get settingsPhoneCodeSent => '验证码已发送。';

  @override
  String get settingsPhoneVerificationSuccess => '手机号认证完成。';

  @override
  String get settingsFaceVerificationDescription =>
      '作为安全中心的人脸认证设置，会在当前设备启用人脸认证。设置完成后，可用于敏感操作时的身份确认。';

  @override
  String get settingsFaceVerificationUploadTitle => '上传自拍照';

  @override
  String get settingsFaceVerificationUploadDescription =>
      '上传用于本人确认的自拍照后，会自动启动人脸识别，也可以在本页手动再次执行。';

  @override
  String get settingsFaceVerificationSelfieTitle => '本人确认自拍照';

  @override
  String get settingsFaceVerificationSelfieDescription =>
      '请正对镜头拍摄，并确保完整面部清晰可见。';

  @override
  String get settingsFaceVerificationReverifyAction => '重新认证';

  @override
  String get menuItemAnnualReport => '年度交易报告书';

  @override
  String get menuItemContractList => '合同文档列表';

  @override
  String get menuItemMyNumber => 'My Number 管理';

  @override
  String get menuItemLanguage => '语言';

  @override
  String get settingsFontSizeTitle => '字体大小';

  @override
  String get settingsFontSizeNormal => '普通';

  @override
  String get settingsFontSizeLarge => '大';

  @override
  String get menuThemeSystem => '跟随系统';

  @override
  String get menuThemeLight => '浅色';

  @override
  String get menuThemeDark => '深色';

  @override
  String get menuItemFaqHelp => 'FAQ・帮助';

  @override
  String get menuItemChatSupport => '聊天支持';

  @override
  String get menuItemContactUs => '联系我们';

  @override
  String get menuItemOperatingCompany => '关于运营公司';

  @override
  String get settingsContactTitle => '联系我们';

  @override
  String get settingsContactDescription => '如果您有任何问题或意见，欢迎通过以下表单与我们联系。';

  @override
  String get settingsContactNameLabel => '姓名';

  @override
  String get settingsContactKanaLabel => '片假名';

  @override
  String get settingsContactKanaFamilySegment => '姓';

  @override
  String get settingsContactKanaGivenSegment => '名';

  @override
  String get settingsContactEmailLabel => '邮箱地址';

  @override
  String get settingsContactEmailHint => 'example@mail.com';

  @override
  String get settingsContactCategoryLabel => '咨询类别';

  @override
  String get settingsContactCategoryPlaceholder => '请选择';

  @override
  String get settingsContactCategoryInvestment => '关于出资与投资';

  @override
  String get settingsContactCategoryAccount => '关于账户与登录';

  @override
  String get settingsContactCategoryWallet => '关于分配金与入出金';

  @override
  String get settingsContactCategoryEkyc => '关于身份验证（eKYC）';

  @override
  String get settingsContactCategoryOther => '其他';

  @override
  String get settingsContactMessageLabel => '咨询内容';

  @override
  String get settingsContactMessageHint => '请输入您的咨询内容';

  @override
  String get settingsContactConfirmAction => '确认';

  @override
  String get settingsContactConfirmTitle => '确认发送内容';

  @override
  String get settingsContactSubmitAction => '发送';

  @override
  String get settingsContactSubmitSuccess => '已收到您的咨询。';

  @override
  String get settingsContactSuccessTitle => '已收到您的咨询';

  @override
  String get settingsContactSuccessBody =>
      '感谢您的联系。\n我们已发送确认邮件，请注意查收。\n确认内容后，原则上会在3个工作日内回复。';

  @override
  String get settingsContactSuccessBackAction => '返回首页';

  @override
  String get settingsContactPhoneSectionTitle => '电话咨询';

  @override
  String get settingsContactPhoneHours => '受理时间：工作日 10:00～18:00（周末及节假日除外）';

  @override
  String get settingsContactCallFailed => '无法打开电话应用。';

  @override
  String get settingsCompanyMailFailed => '无法打开邮件应用。';

  @override
  String get settingsContactValidationName => '请输入姓和名。';

  @override
  String get settingsContactValidationKana => '请输入片假名姓名。';

  @override
  String get settingsContactValidationEmail => '请输入有效的邮箱地址。';

  @override
  String get settingsContactValidationCategory => '请选择咨询类别。';

  @override
  String get settingsContactValidationMessage => '请输入咨询内容。';

  @override
  String get settingsOperatingCompanyTitle => '运营公司';

  @override
  String get settingsContractListDescription => '可查看已出资项目对应的合同文档与报告书。';

  @override
  String get settingsContractListEmptyState => '暂无可显示的合同文档。';

  @override
  String settingsContractListPdfCount(Object count) {
    return 'PDF $count件';
  }

  @override
  String settingsContractListDocumentTypeCount(Object count) {
    return '文档 $count类';
  }

  @override
  String get settingsContractListLatestUpdatedLabel => '最近更新';

  @override
  String get settingsContractListPendingLabel => 'PDF 准备中';

  @override
  String get settingsContractDetailTitle => '合同文档';

  @override
  String get settingsContractDetailRelatedFilesTitle => '相关 PDF';

  @override
  String get settingsContractDetailMissingProject => '未找到该合同文档信息。';

  @override
  String get settingsContractProjectFilesTitle => '项目文件';

  @override
  String get settingsContractApplicationFilesTitle => '申请记录文件';

  @override
  String settingsContractApplicationStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      's0': '已提交申请',
      's1': '购买被拒绝',
      's2': '已通过，待财务确认到账',
      's3': '已确认到账',
      's4': '已失效',
      's5': '用户已撤销',
      'other': '状态未知',
    });
    return '$_temp0';
  }

  @override
  String get settingsContractDetailNoPdfAvailable => '暂时没有可查看的 PDF。';

  @override
  String get settingsCompanyTradeNameLabel => '商号';

  @override
  String get settingsCompanyLicenseNumberLabel => '许可编号';

  @override
  String get settingsCompanyLicenseTypeLabel => '许可类型';

  @override
  String get settingsCompanyRepresentativeLabel => '代表者';

  @override
  String get settingsCompanyHeadOfficeLabel => '总部';

  @override
  String get settingsCompanyTelLabel => '电话';

  @override
  String get settingsCompanyEmailLabel => '邮箱';

  @override
  String get settingsCompanyEstablishedLabel => '成立时间';

  @override
  String get settingsCompanyBusinessLabel => '主要业务';

  @override
  String get settingsCompanyManagerLabel => '业务管理者';

  @override
  String get settingsCompanyRelatedLinksTitle => '相关链接';

  @override
  String get settingsCompanyLinkMileageTerms => '宿主优待与宿主里程服务使用条款';

  @override
  String get settingsCompanyLinkTerms => '使用条款';

  @override
  String get settingsCompanyLinkPrivacy => '隐私政策';

  @override
  String get settingsCompanyLinkSolicitation => '招揽方针';

  @override
  String get settingsCompanyLinkAntiSocial => '反社会势力对应';

  @override
  String get menuVersionFootnote => 'StellaVia v1.0.0 ・ 不动产特定共同事业 第XXX号';

  @override
  String get menuDeleteAccountAction => '删除账户（退会）';

  @override
  String get settingsDeleteAccountSupportTitle => '删除账户';

  @override
  String get settingsDeleteAccountSupportMessage =>
      '如需注销账户，请在「联系我们」页面发送消息，说明您希望注销账户。';

  @override
  String get menuDeleteAccountConfirmTitle => '确认删除账户？';

  @override
  String get menuDeleteAccountConfirmBody => '此操作不可撤销。实际退会申请功能会在后续接入。';

  @override
  String get menuDeleteAccountComingSoon => '退会申请功能会在后续实现中接入。';

  @override
  String menuFeatureComingSoon(Object feature) {
    return '$feature 会在后续实现中接入。';
  }

  @override
  String get settingsLogoutConfirmTitle => '确认退出登录？';

  @override
  String get settingsLogoutConfirmBody => '退出后需要重新登录才能继续使用当前账户。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsLotteryTitle => '抽签结果';

  @override
  String get notificationsLotterySubtitle => '接入 API 后，抽签结果与入金提醒会显示在这里。';

  @override
  String get notificationsSystemTitle => '系统通知';

  @override
  String get notificationsSystemSubtitle => '维护、报表与法规相关通知。';

  @override
  String get notificationsTabImportant => '重要';

  @override
  String get notificationsTabGeneral => '通知';

  @override
  String get notificationsMarkAllRead => '全部已读';

  @override
  String get notificationsNewsPushLabel => '接收新闻通知';

  @override
  String notificationsMarkAllReadDone(int count) {
    return '已将 $count 条设为已读。';
  }

  @override
  String get notificationsAllReadAlreadyDone => '没有未读通知。';

  @override
  String get notificationsEmptyImportant => '暂无重要通知。';

  @override
  String get notificationsEmptyGeneral => '暂无通知。';

  @override
  String get notificationsEmptyGuest => '登录后可查看通知。';

  @override
  String get notificationsLoginRequired => '需要先登录。';

  @override
  String get notificationsDetailNoContent => '暂无详细内容。';

  @override
  String get notificationsDetailClose => '关闭';

  @override
  String get homeLogout => '退出登录';

  @override
  String get uiErrorRequestFailed => '请求失败，请稍后重试';

  @override
  String get uiErrorNetworkUnavailable => '网络连接异常，请稍后重试';

  @override
  String get uiErrorNetworkAccessDenied => '无法访问网络，请检查网络连接或系统设置。';

  @override
  String get uiErrorAuthExpired => '登录状态已失效，请重新登录';

  @override
  String get uiErrorForbidden => '暂无权限访问该资源';

  @override
  String get uiErrorServerUnavailable => '服务暂时不可用，请稍后重试';

  @override
  String get languageFollowSystem => '跟随系统';

  @override
  String get languageChinese => '简体中文';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get languageEnglish => '英文';

  @override
  String get languageJapanese => '日文';

  @override
  String get fundDetailEstimatedYieldAnnualLabel => '预计收益率（年化）';

  @override
  String get fundDetailYieldDisclaimer => '※ 为预估值，不保证收益';

  @override
  String get fundDetailKeyFactsTitle => '基本信息';

  @override
  String get fundDetailScheduleTitle => '募集・运用日程';

  @override
  String get fundDetailTargetAmountLabel => '目标金额';

  @override
  String get fundDetailInvestmentUnitLabel => '投资单位';

  @override
  String get fundDetailMaximumInvestmentPerPersonLabel => '每人可投资上限金额';

  @override
  String get fundDetailFundTotalLabel => '募集金额';

  @override
  String get fundDetailOfferCategoryLabel => '募集种别';

  @override
  String get fundDetailRemainingDaysLabel => '剩余日数';

  @override
  String get fundDetailMinimumInvestmentLabel => '最低投资额';

  @override
  String get fundDetailDividendLabel => '分配';

  @override
  String get fundDetailDistributionDateLabel => '配当日';

  @override
  String get fundDetailLotteryDateLabel => '抽签日';

  @override
  String get fundDetailOfferingTargetsLabel => '募集对象';

  @override
  String get fundDetailPreferredStructureTitle => '优先/劣后结构';

  @override
  String get fundDetailSeniorInvestmentLabel => '优先出资';

  @override
  String get fundDetailJuniorInvestmentLabel => '劣后出资';

  @override
  String get fundDetailPropertyInfoTitle => '物件信息';

  @override
  String get fundDetailLocationLabel => '所在地';

  @override
  String get fundDetailPropertyTypeLabel => '类型';

  @override
  String get fundDetailStructureLabel => '结构';

  @override
  String get fundDetailBuiltYearLabel => '竣工';

  @override
  String get fundDetailCoolingOffLabel => '冷静期';

  @override
  String get fundDetailCoolingOffDefault => '自书面交付次日起8日内';

  @override
  String get fundDetailMapClose => '关闭';

  @override
  String get fundDetailMapDestination => '目的地';

  @override
  String get fundDetailMapCurrentLocation => '现在地';

  @override
  String get fundDetailMapDirections => '路线';

  @override
  String get fundDetailMapOpenMapApp => '打开地图应用';

  @override
  String get fundDetailMapCancel => '取消';

  @override
  String get fundDetailMapPermissionDenied => '未授予定位权限。';

  @override
  String get fundDetailMapUnavailable => '无法获取地图信息。';

  @override
  String get fundDetailContractOverviewTitle => '合同概要（法定记载事项）';

  @override
  String get fundDetailContractTypeLabel => '合同形式';

  @override
  String get fundDetailContractTypeValue => '匿名组合型';

  @override
  String get fundDetailTargetPropertyTypeLabel => '目标不动产种类';

  @override
  String get fundDetailAppraisalValueLabel => '不动产评估价';

  @override
  String get fundDetailAcquisitionPriceLabel => '预计取得价格';

  @override
  String get fundDetailOfferPeriodLabel => '募集期间';

  @override
  String get fundDetailOperationStartLabel => '预计运用开始日';

  @override
  String get fundDetailOperationEndLabel => '预计运用结束日';

  @override
  String get fundDetailOperatorInfoTitle => '运营方信息';

  @override
  String get fundDetailOperatorCompanyLabel => '运营公司';

  @override
  String get fundDetailPermitNumberLabel => '许可编号';

  @override
  String get fundDetailRepresentativeLabel => '代表人';

  @override
  String get fundDetailCompanyAddressLabel => '所在地';

  @override
  String get fundDetailOperatorCapitalLabel => '资本金';

  @override
  String get fundDetailOperatorEstablishedLabel => '设立';

  @override
  String get fundDetailOperatorBusinessStartLabel => '事业开始申报';

  @override
  String get fundDetailDocumentsTitle => '相关书面';

  @override
  String get fundDetailDocumentReady => '点击查看';

  @override
  String fundDetailDocumentMultipleReady(int count) {
    return '$count份PDF';
  }

  @override
  String get fundDetailDocumentSelectTitle => '选择书面';

  @override
  String fundDetailDocumentPickerItem(int index) {
    return '书面 $index';
  }

  @override
  String get fundDetailDocumentUnavailable => '未配置书面链接';

  @override
  String get fundDetailPropertyPreviewBadge => '物件预览';

  @override
  String get fundDetailCommentsTitle => '投资者声音（KIZUNARK）';

  @override
  String get fundDetailCommentsPlaceholder => '评论功能本次暂不实现，后续只接 UI 行为。';

  @override
  String get fundDetailCommentsPreviewAvatar => '佐';

  @override
  String get fundDetailCommentsPreviewUser => '佐藤**';

  @override
  String get fundDetailCommentsPreviewTime => '2小时前';

  @override
  String get fundDetailCommentsPreviewBody =>
      '白马项目看起来需求稳定。预计分配率 1.5%～14.6% 区间较大，但若出售收益理想，回报空间也会更高。';

  @override
  String get fundDetailCommentsPreviewReplyCount => '3';

  @override
  String get fundDetailCommentsMoreAction => '在 KIZUNARK 查看更多';

  @override
  String get fundDetailFinancialStatusAction => '查看运营方财务状况 →';

  @override
  String get fundDetailFinancialStatusToast => '财务状况页面会在后续实现中接入。';

  @override
  String get fundDetailInvestAction => '投资';

  @override
  String get fundDetailDemoAction => '模拟投资';

  @override
  String get fundDetailWaitNotice => '请等待募集开始。';

  @override
  String fundDetailWaitUntil(String start) {
    return '请等待募集开始。\n募集开始时间：$start';
  }

  @override
  String get fundDetailUnavailableAction => '当前不可申请';

  @override
  String get fundDetailApplyComingSoonToast => '申购流程会在下一步实现中接入。';

  @override
  String get fundApplyPreviewHint => '当前为示例预览，不会提交真实投资申请。';

  @override
  String get fundApplyTitle => '投资申请';

  @override
  String get fundApplyDocs => '确认文件';

  @override
  String get fundApplyUnits => '份数';

  @override
  String get fundApplyReview => '确认';

  @override
  String get fundApplyDone => '完成';

  @override
  String get fundApplyReadTitle => '请确认以下文件';

  @override
  String get fundApplyReadBody => '申请前请阅读并确认以下所有文件，然后勾选同意。';

  @override
  String get fundApplyRead => '已确认';

  @override
  String get fundApplyUnread => '未确认';

  @override
  String get fundApplyReviewed => '已阅读并确认';

  @override
  String get fundApplyRisk => '主要风险';

  @override
  String get fundApplyRiskBody => '存在本金损失风险，收益会随房地产市场等因素波动。提前出售需有买家接手。';

  @override
  String get fundApplyRiskConsent => '我已了解并接受上述风险。';

  @override
  String get fundApplyAgree => '我已理解并同意上述文件内容。';

  @override
  String get fundApplyToUnits => '下一步（输入份数）';

  @override
  String get fundApplyToReview => '确认申请内容';

  @override
  String fundApplyEstimate(String period) {
    return '$period的预计收益';
  }

  @override
  String get fundApplyEstimateNote =>
      '仅为估算，不保证未来收益，可能损失本金。宿主里程不可兑换现金，1里程不等于1日元。';

  @override
  String get fundApplyReviewTitle => '确认申请内容';

  @override
  String get fundApplyAmount => '申请金额';

  @override
  String get fundApplyFirstCome => '先到先得';

  @override
  String get fundApplyDue => '中签通知后，在指定期限内';

  @override
  String get fundApplyFirstDue => '在通知指定的期限内';

  @override
  String get fundApplyNote => '结果将通过邮件和应用通知告知。存在本金损失风险。';

  @override
  String get fundApplySubmit => '确认并提交申请';

  @override
  String get fundApplySuccess => '申请已提交';

  @override
  String get fundApplySuccessBody => '请查看注册邮箱。中签后请确认收款账户信息再进行汇款。';

  @override
  String get fundApplyFirstSuccess => '请在注册邮箱及宿主基金管理中确认付款方式和期限。';

  @override
  String get fundApplyReward => '开始运作后，根据运作余额每月累计宿主里程。';

  @override
  String get fundApplyManage => '前往宿主基金管理';

  @override
  String get fundApplyDocsTag => 'DOCUMENTS';

  @override
  String get fundApplyReviewTag => 'INVEST';

  @override
  String get lotteryApplyFlowTitle => '抽签申请';

  @override
  String get lotteryApplyStep1Title => '1. 输入申购口数';

  @override
  String get lotteryApplyStep1BalanceLabel => '待机资金余额';

  @override
  String get lotteryApplyStep1DepositAction => '去入金';

  @override
  String get lotteryApplyStep1AmountLabel => '申购口数（1口 = 10万日元）';

  @override
  String lotteryApplyStep1AmountLabelWithRules(
    Object unitAmount,
    Object maxAmount,
  ) {
    return '申购口数（1口 = $unitAmount / 上限 $maxAmount）';
  }

  @override
  String get lotteryApplyStep1UnitPriceLabel => '每口金额';

  @override
  String get lotteryApplyStep1UnitCountLabel => '申购口数';

  @override
  String get lotteryApplyStep1UnitSuffix => '口';

  @override
  String get lotteryApplyStep1TotalAmountLabel => '申购总额';

  @override
  String lotteryApplyStep1MaximumUnitsNotice(Object maxUnits) {
    return '最多只能申购 $maxUnits 口。';
  }

  @override
  String lotteryApplyStep1MinimumUnitsNotice(Object minUnits) {
    return '最少申购 $minUnits 口。';
  }

  @override
  String get lotteryApplyStep1BalanceWarningTitle => '待机资金不足';

  @override
  String get lotteryApplyStep1BalanceWarningBody =>
      '当前余额不足以覆盖申请金额，请先完成入金后再继续申请。';

  @override
  String get lotteryApplyStep1BalanceWarningAction => '前往入金页';

  @override
  String get lotteryApplyStep1MaximumWarningTitle => '超过可申请上限';

  @override
  String get lotteryApplyStep1MaximumWarningBody =>
      '当前金额超过该项目的单人上限，请减少口数后重新输入。';

  @override
  String get lotteryApplyStep1EstimatedDistributionLabel => '预计分配金（税前）';

  @override
  String get lotteryApplyStep1EstimatedDistributionSuffix => '/年';

  @override
  String get lotteryApplyStep1NextAction => '下一步：确认书面';

  @override
  String get lotteryApplyStep2Title => '2. 确认合同书面';

  @override
  String get lotteryApplyStep2Description => '以下书面是投资判断所需内容，请全部确认后勾选。';

  @override
  String get lotteryApplyStep2OpenDocumentFirstNotice => '请先打开并查看文档。';

  @override
  String get lotteryApplyDocumentPreContractTitle => '合同缔结前交付书面';

  @override
  String get lotteryApplyDocumentPreContractSubtitle => 'PDF 12页｜包含重要事项与风险说明';

  @override
  String get lotteryApplyDocumentAgreementTitle => '匿名组合合同条款';

  @override
  String get lotteryApplyDocumentAgreementSubtitle => 'PDF 8页｜合同条件与分配方式详情';

  @override
  String get lotteryApplyStep2InfoBody => '电子交付同意已在注册时取得，可随时在设置页撤回或变更。';

  @override
  String get lotteryApplyStep2NextAction => '确认全部后继续';

  @override
  String get lotteryApplyStep3Title => '3. 确认申请内容';

  @override
  String get lotteryApplyFundNameLabel => '基金名称';

  @override
  String get lotteryApplyInvestmentAmountLabel => '出资金额';

  @override
  String get lotteryApplyAnnualYieldPrefix => '年化';

  @override
  String get lotteryApplyNoticeTitle => '注意事项';

  @override
  String get lotteryApplyNoticeBody => '本投资不保证本金。若抽签中签，需在指定期限内完成入金。';

  @override
  String get lotteryApplyAgreementLabel => '我已确认以上内容，并同意进行抽签申请。';

  @override
  String get lotteryApplySubmitAction => '申请抽签';

  @override
  String get lotteryApplySubmitFailedFallback => '抽签申请失败，请稍后重试。';

  @override
  String get lotteryApplyStep4Headline => '抽签申请已完成！';

  @override
  String lotteryApplyStep4Body(Object projectName) {
    return '你已成功申请「$projectName」抽签。结果将通过 App 通知告知。';
  }

  @override
  String get lotteryApplyResultAnnouncementDateLabel => '结果公布日';

  @override
  String get lotteryApplyApplicationNumberLabel => '申请编号';

  @override
  String get lotteryApplyStep4HintBody =>
      '若中签，请在8日内完成入金（含冷静期）。未中签则无需操作。若募集未达人数也会进行审查与抽签。';

  @override
  String get lotteryApplyBackHomeAction => '返回首页';

  @override
  String get lotteryApplyDemoCheckResultAction => '查看抽签结果 →';

  @override
  String get lotteryApplyStep5Headline => '中签通知';

  @override
  String lotteryApplyStep5Body(Object projectName) {
    return '恭喜，你已中签「$projectName」。请转账至指定账户。';
  }

  @override
  String get lotteryApplyDeadlineLabel => '入金期限（含8天冷静期）';

  @override
  String get lotteryApplyCoolingOffTitle => '关于冷静期';

  @override
  String get lotteryApplyCoolingOffBody =>
      '自合同书面交付次日起8日内可无条件解除。即使已入金，在冷静期内也可解约。';

  @override
  String get lotteryApplyDepositAmountLabel => '入金金额';

  @override
  String get lotteryApplyBankNameLabel => '收款银行';

  @override
  String get lotteryApplyBankBranchLabel => '支店';

  @override
  String get lotteryApplyBankAccountLabel => '账号';

  @override
  String get lotteryApplyBankHolderLabel => '账户名义';

  @override
  String get lotteryApplyMockBankName => 'GMO青空网络银行';

  @override
  String get lotteryApplyMockBankBranch => '法人第一支店（101）';

  @override
  String get lotteryApplyMockBankAccount => '普通 1234567';

  @override
  String get lotteryApplyMockBankHolder => 'FUNDEX株式会社';

  @override
  String get lotteryApplyReportDepositAction => '报告已完成入金';

  @override
  String get lotteryApplyReportDepositSuccess => '发送成功';

  @override
  String get lotteryApplyReportDepositFailure => '发送失败，请稍后重试。';

  @override
  String get lotteryApplyStandbyBalanceLabel => '待机资金余额';

  @override
  String get lotteryApplyStandbyPurchaseAction => '使用待机资金购买';

  @override
  String get lotteryApplyStandbyPurchaseConfirmTitle => '确认使用待机资金购买？';

  @override
  String lotteryApplyStandbyPurchaseConfirmBody(
    Object projectName,
    Object amount,
  ) {
    return '项目：$projectName\n交易金额：$amount';
  }

  @override
  String get lotteryApplyStandbyPurchaseConfirmAction => '确认购买';

  @override
  String get lotteryApplyStandbyPurchaseMissingProcess => '无法确认购买信息，请刷新页面后重试。';

  @override
  String get lotteryApplyStandbyShortageLabel => '不足额';

  @override
  String get lotteryApplyStandbyPurchaseSuccess => '已使用待机资金购买。';

  @override
  String get lotteryApplyStandbyPurchaseFailure => '使用待机资金购买失败。';

  @override
  String get lotteryApplyDepositReportConfirmedTitle => '已确认您的入金完成通知。';

  @override
  String get lotteryApplyDepositReportConfirmedBody =>
      '感谢您的配合。\n我们会确认内容，并尽快继续处理。';

  @override
  String get lotteryApplyDepositReportBackAction => '返回';

  @override
  String get lotteryApplyLaterDepositAction => '稍后入金';

  @override
  String get lotteryApplyCopyAction => '复制';

  @override
  String get lotteryApplyCopyAccountInfoAction => '复制账户信息';

  @override
  String get lotteryApplyCopyDoneToast => '已复制';

  @override
  String get walletDepositTransferNameCopyAction => '复制汇款名义';

  @override
  String get lotteryApplyStep6Headline => '出资手续已完成';

  @override
  String get lotteryApplyStep6Body => '我们已确认你的入金。\n分配计划会通过通知告知。';

  @override
  String get lotteryApplyReceiptLabel => '受理商品：';

  @override
  String get corporateInvestmentVerificationRequired =>
      '完成法人认证后才能申购或购买基金。请前往会员资料查看认证进度。';

  @override
  String get fundApplySoldOut => '该基金的申请名额已满。';

  @override
  String get fundApplyVerificationRequiredTitle => '未认证';

  @override
  String get fundApplyVerificationRequiredMessage => '基金申请仅限已认证用户。请先完成认证。';

  @override
  String get fundDetailUnknownValue => '--';

  @override
  String get fundDetailProductSummaryTitle => '商品概要';

  @override
  String get fundDetailFeaturesTitle => '特征';

  @override
  String get fundDetailReferenceVideoTitle => '参考视频';

  @override
  String get fundDetailReferenceVideoLoadError => '视频加载失败。';

  @override
  String get fundDetailReferenceVideoOpenInBrowser => '在浏览器中播放';

  @override
  String get fundDetailReferenceVideoExternalHint => '将打开外部页面播放视频。';

  @override
  String get fundDetailReferenceVideoOpenFailed => '无法打开视频页面。';

  @override
  String get fundDetailReferenceVideoPlayAction => '播放';

  @override
  String fundDetailInvestmentUnitValue(Object amount) {
    return '$amount円/1口';
  }

  @override
  String fundDetailMaximumInvestmentPerPersonValue(
    Object amount,
    Object units,
  ) {
    return '$amount円/$units口';
  }

  @override
  String get fundDetailOneUnitSuffix => '（1口）';

  @override
  String get fundDetailMonthlyDistribution => '每月';

  @override
  String get fundDetailQuarterlyDistribution => '每季度';

  @override
  String get fundDetailSemiAnnualDistribution => '每半年';

  @override
  String get fundDetailAnnualDistribution => '每年';

  @override
  String get fundDetailPlannedDistributionRateLabel => '预计分配率（税前）';

  @override
  String get fundDetailAchievementRateLabel => '募集达成率';

  @override
  String get fundDetailGainTypeTitle => '收益的类型';

  @override
  String get fundDetailSubordinatedRatioLabel => '劣后出资比例';

  @override
  String get fundDetailDistributionInfoTitle => '分配相关';

  @override
  String get fundDetailDistributionCalculationPeriodLabel => '分配计算时间';

  @override
  String get fundDetailDistributionCalculationPeriodMonth =>
      '按每月计算。每月是指每月1日至月末日的期间。';

  @override
  String get fundDetailDistributionCalculationPeriodSeason =>
      '按自然季度计算。自然季度是指每年1月1日至3月31日、4月1日至6月30日、7月1日至9月30日、10月1日至12月31日的各期间。';

  @override
  String get fundDetailDistributionCalculationPeriodYear =>
      '按自然年计算。自然年是指每年1月1日至12月31日的期间。';

  @override
  String get fundDetailDistributionScheduleLabel => '分配预定';

  @override
  String get fundDetailDistributionScheduleDefault =>
      '各计算期间结束后2个月的对应月份最后一个营业日前';

  @override
  String get fundDetailGainTypeDescriptionTitle => '收益种类说明';

  @override
  String get fundDetailGainTypeIncomeGainTitle => '1. 稳定收益型（Income Gain）';

  @override
  String get fundDetailGainTypeIncomeGainBody =>
      '含义：从持有资产中获得的定期性收入\n\n特点：每月或每季可稳定取得现金流\n\n例：不动产租金收入、民宿／酒店运营收益';

  @override
  String get fundDetailGainTypeCapitalGainTitle => '2. 资本利得型（Capital Gain）';

  @override
  String get fundDetailGainTypeCapitalGainBody =>
      '含义：因资产价格上涨所带来的出售利润\n\n特点：在资产出售时取得的一次性收益\n\n例：不动产出售收益';

  @override
  String get fundDetailGainTypeMixedTitle => '3. 混合型（Income + Capital）';

  @override
  String get fundDetailGainTypeMixedBody =>
      '含义：同时追求稳定收益与资本利得的运用方式\n\n特点：可同时期待配息／利息等稳定收入与价格上涨收益\n\n例：租金收入＋物件出售收益';

  @override
  String get fundDetailTabPropertyOverview => '物件概要';

  @override
  String get fundDetailTabIncomeScheme => '预计收支方案';

  @override
  String fundDetailPropertyCountHint(int count) {
    return '本基金由 $count 栋物件构成。';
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
  String get fundDetailAreaLabel => '面积';

  @override
  String get fundDetailRightsLabel => '权利';

  @override
  String get fundDetailBuildingSectionTitle => '建筑';

  @override
  String get fundDetailFloorAreaLabel => '建筑面积';

  @override
  String get fundDetailBuiltYearMonthLabel => '建成年月';

  @override
  String get fundDetailRegulationSectionTitle => '法令';

  @override
  String get fundDetailLandUseZoneLabel => '用途地域';

  @override
  String get fundDetailBuildingCoverageRatioLabel => '建蔽率';

  @override
  String get fundDetailFloorAreaRatioLabel => '容积率';

  @override
  String get fundDetailOperationContractSectionTitle => '运营委托合同概要';

  @override
  String get fundDetailOperationTypeLabel => '运营类型';

  @override
  String get fundDetailLandlordLabel => '出租方/委托方';

  @override
  String get fundDetailTenantLabel => '承租方/受托方';

  @override
  String get fundDetailContractPeriodLabel => '合同期间';

  @override
  String get fundDetailMonthlyRentLabel => '年度运营收益';

  @override
  String get fundDetailContractAmendmentMethodLabel => '合同更新方式';

  @override
  String get fundDetailOtherImportantMattersLabel => '其他重要事项';

  @override
  String get fundDetailOperationTypeLeaseValue => '租赁合同';

  @override
  String get fundDetailOperationTypeHotelValue => '酒店/民宿运营';

  @override
  String get fundDetailSchemeMarketEstimateNote => '※ 为市场估算数值。';

  @override
  String get fundDetailSchemeBreakdownTitle => '出资金额构成';

  @override
  String get fundDetailSchemeIncomeTitle => '收入';

  @override
  String get fundDetailSchemeExpenseTitle => '支出';

  @override
  String get fundDetailSchemePropertyPriceLabel => '物件价格';

  @override
  String get fundDetailSchemeTotalInvestmentLabel => '出资总额';

  @override
  String get fundDetailSchemeEstimatedAmountLabel => '预计出售收益';

  @override
  String get fundDetailSchemeRentalIncomeLabel => '运营收益';

  @override
  String get fundDetailSchemeIncomeTotalLabel => '收入合计 ①';

  @override
  String get fundDetailSchemeLandMiscLabel => '土地成本+杂费';

  @override
  String get fundDetailSchemeDesignCostLabel => '设计费与建筑费';

  @override
  String get fundDetailSchemeBuildingCostLabel => '建筑成本';

  @override
  String get fundDetailSchemeMaintenanceFeeLabel => '维护管理费';

  @override
  String get fundDetailSchemePublicUtilitiesTaxesLabel => '公租公课';

  @override
  String get fundDetailSchemeFireInsurancePremiumLabel => '火灾保险费';

  @override
  String get fundDetailSchemeBrokerageFeeLabel => '中介手续费';

  @override
  String get fundDetailSchemeAmFeeLabel => 'AM 费用';

  @override
  String get fundDetailSchemeAmFeeYear1Label => 'AM 费用（第一年）';

  @override
  String get fundDetailSchemeAmFeeYear2Label => 'AM 费用（第二年）';

  @override
  String get fundDetailSchemeAmCommissionLabel => 'AM 手续费';

  @override
  String get fundDetailSchemePublicOfferingFeeLabel => '公募募集手续费等';

  @override
  String get fundDetailSchemeMarketingCostsLabel => '营销费用';

  @override
  String get fundDetailSchemeAccountantFeeLabel => '税理士报酬';

  @override
  String get fundDetailSchemeConsignmentFeeLabel => '委托管理费';

  @override
  String get fundDetailSchemeNormalConsignmentFeeLabel => '专属委托管理费';

  @override
  String get fundDetailSchemeFundAdministratorFeeLabel => '基金管理人 FEE';

  @override
  String get fundDetailSchemeMiscExpensesLabel => '杂费';

  @override
  String get fundDetailSchemeSellExpensesLabel => '出售费用';

  @override
  String get fundDetailSchemeOtherLabel => '其他';

  @override
  String get fundDetailSchemeExpenseTotalLabel => '支出合计 ②';

  @override
  String get fundDetailSchemeDistributedCapitalFormula => '收入① − 支出②';

  @override
  String get fundDetailSchemeDistributedCapitalTitle => '可分配原资';

  @override
  String get fundDetailSchemeCurrencyUnit => '日元';

  @override
  String get myPageTitle => '我的页面';

  @override
  String get myPageTotalAssetsLabel => '总资产';

  @override
  String get myPageWelcomeBack => '欢迎回来';

  @override
  String get myPageShareCardTitle => '我的投资旅程';

  @override
  String get myPageShareCardSubtitle => '每一笔投资，都在连接更好的未来';

  @override
  String get myPageShareInvestedLabel => '累计投资';

  @override
  String get myPageShareProfitLabel => '累计盈利';

  @override
  String get myPageShareProfitRateLabel => '盈利比例';

  @override
  String get myPageShareSendToAction => '发送到';

  @override
  String get myPageShareText => '分享我在 STE//AVIA 的投资状况';

  @override
  String get myPageShareFailedNotice => '暂时无法分享图片。';

  @override
  String get myPageTotalAssetsCaption => '运用中 + 待机资金';

  @override
  String get myPageMetricOperating => '运用中';

  @override
  String get myPageMetricStandby => '待机资金';

  @override
  String get myPageMetricAccumulatedDistribution => '累计分配';

  @override
  String get myPageMetricLoanType => '借贷型';

  @override
  String get myPageAssetTrendTitle => '资产趋势';

  @override
  String get myPageDepositAction => '入金';

  @override
  String get myPageWithdrawAction => '出金';

  @override
  String get myPagePendingApplicationsTitle => '申请中・抽签等待中';

  @override
  String get myPageApplyHistoryTitle => '申购记录';

  @override
  String get myPageCoolingOffTitle => '冷静期中（合同已成立）';

  @override
  String get myPageOrderInquirySectionTitle => '卖却订单照会';

  @override
  String get myPageOrderInquiryListTitle => '订单照会';

  @override
  String get myPageOperatingFundsTitle => '运用中基金';

  @override
  String get myPageInvestmentStatusTitle => '运用状况';

  @override
  String get myPageLicenseNotice => '大阪府知事许可 第22号（正式许可）\n 第1号、第2号及电子交易业务';

  @override
  String get myPageActiveFundHeroEyebrow => '我的基金';

  @override
  String get myPageTransactionHistoryAction => '查看交易记录';

  @override
  String get myPageApplyAmountLabel => '申请金额';

  @override
  String get myPageApplyUnitsAmountLabel => '申请口数/金额';

  @override
  String get myPageResultAnnouncementLabel => '结果公布';

  @override
  String get myPageResultAnnouncementTbd => '待定';

  @override
  String get myPageApplySubmittedAtLabel => '申请时间';

  @override
  String get myPageApplyReviewedAtLabel => '审核时间';

  @override
  String get myPageApplyPaymentNoticeLabel => '入金通知';

  @override
  String get myPageApplyPaidAtLabel => '入金时间';

  @override
  String get myPageApplyCancellationRequestedAtLabel => '取消申请';

  @override
  String get myPageApplyCancelledAtLabel => '取消完成';

  @override
  String get myPageInvestmentAmountLabel => '投资金额';

  @override
  String get myPageOrderTimeLabel => '订单时间';

  @override
  String get myPageOrderInvestorTypeLabel => '出资者种别';

  @override
  String get myPageOrderUnitsLabel => '订单数量 / 约定数量';

  @override
  String get myPageOrderUnitPriceLabel => '订单单价';

  @override
  String get myPageOrderInquiryStatusExecuting => '执行中';

  @override
  String get myPageOrderInquiryStatusPending => '待确认';

  @override
  String get myPageAccumulatedDistributionLabel => '累计分配金';

  @override
  String get myPageDocumentDeliveryDateLabel => '书面交付日';

  @override
  String get myPageCancelDeadlineLabel => '取消期限';

  @override
  String get myPageCoolingOffFootnote => '※ 自收到合同成立时交付书面的次日起 8 日内，可无条件解除合同。';

  @override
  String get myPageCancelRequestAction => '取消订单';

  @override
  String get myPageCancelOrderAction => '取消订单';

  @override
  String get myPageCancelRequestComingSoon => '取消申请流程会在后续实现中接入。';

  @override
  String get myPageWithdrawConfirmTitle => '确认撤回？';

  @override
  String get myPageWithdrawApplyConfirmBody => '将撤回这笔申请，是否继续？';

  @override
  String get myPageWithdrawOrderConfirmBody => '将撤回这笔转卖订单，是否继续？';

  @override
  String get myPageWithdrawConfirmAction => '确认撤回';

  @override
  String get myPageWithdrawSuccess => '已受理撤回申请。';

  @override
  String get myPageWithdrawFailure => '撤回失败，请稍后重试。';

  @override
  String get myPageDepositComingSoon => '入金页面会在后续实现中接入。';

  @override
  String get myPageWithdrawComingSoon => '出金页面会在后续实现中接入。';

  @override
  String get myPageHistoryComingSoon => '交易记录页面会在后续实现中接入。';

  @override
  String get walletDepositTitle => '入金';

  @override
  String get walletDepositDetailTitle => '入金详情';

  @override
  String get walletHistoryTitle => '入金记录';

  @override
  String get walletTransactionHistoryTitle => '交易记录';

  @override
  String get walletHistoryFilterAll => '全部';

  @override
  String get walletHistoryFilterDeposit => '入金';

  @override
  String get walletHistoryFilterWithdraw => '出金';

  @override
  String get walletDedicatedAccountTitle => '您的专用入金账户';

  @override
  String get walletProjectDepositAccountTitle => '日本国内入金账户';

  @override
  String get walletProjectOverseasDepositAccountTitle => '海外入金账户';

  @override
  String get walletProjectDomesticDepositSegment => '日本国内入金';

  @override
  String get walletProjectOverseasDepositSegment => '海外入金';

  @override
  String get walletProjectDepositBankInfoSection => '银行信息';

  @override
  String get walletProjectDepositRecipientInfoSection => '收款人信息';

  @override
  String get walletProjectDepositSwiftCodeLabel => 'SWIFT代码';

  @override
  String get walletProjectDepositBranchAddressLabel => '银行所在地';

  @override
  String get walletProjectDepositAccountHolderAddressLabel => '地址';

  @override
  String get walletPaymentConfirmationSentNotice =>
      '正在进行入金处理。我们已受理您的入金报告，将依次确认款项到账情况，请稍候。';

  @override
  String get walletPaymentConfirmationSentAtLabel => '通知时间';

  @override
  String get walletDedicatedAccountDescription =>
      '该账户为您的专用入金账户。入金会自动反映到账户（最低入金额：¥10,000）。\n若连续3个月未使用，入金账户可能会变更。';

  @override
  String walletDepositTransferNotice(Object accountId) {
    return '出资金入金时产生的转账手续费由客户承担。非本人名义的转账入金无法受理。\n※转账时，请在汇款人名义或备注中填写\n【$accountId】。';
  }

  @override
  String get walletBankNameLabel => '银行名称';

  @override
  String get walletBranchNameLabel => '支店名称';

  @override
  String get walletAccountTypeLabel => '账户类型';

  @override
  String get walletAccountNumberLabel => '账户号码';

  @override
  String get walletAccountHolderLabel => '账户名义';

  @override
  String get walletStandbyBalanceLabel => '待机资金余额';

  @override
  String get walletStandbyBalanceHistoryTitle => '待机资金交易记录';

  @override
  String get walletHistorySectionTitle => '最新记录';

  @override
  String get walletHistoryMoreAction => '查看全部';

  @override
  String get walletHistoryEmpty => '暂无记录。';

  @override
  String get walletHistoryUnknownType => '交易';

  @override
  String get walletHistoryBalanceLabel => '余额';

  @override
  String get walletBankAccountMissingDescription => '当前还没有专用入金账户，请先申请账户后再进行入金。';

  @override
  String get walletBankAccountApplyAction => '申请账户';

  @override
  String get walletBankAccountApplySuccess => '已提交入金账户申请，正在刷新账户信息。';

  @override
  String get walletBankAccountApplyFailure => '账户申请失败，请稍后重试。';

  @override
  String get walletBankSettingsRegisteredTitle => '已登记账户';

  @override
  String get walletBankSettingsSubtitle => '管理用于提现的收款银行账户';

  @override
  String get walletBankSettingsEmptyMessage => '当前还没有已登记的银行账户，请先添加。';

  @override
  String get walletBankSettingsAddAction => '添加账户';

  @override
  String get walletBankSettingsAddSheetTitle => '添加银行账户';

  @override
  String get walletBankSettingsAddSheetDescription => '请输入用于收付款的银行账户信息。';

  @override
  String get walletBankSettingsAddEntrySheetTitle => '请选择账户类型';

  @override
  String get walletBankSettingsAddDomesticOption => '日本国内银行';

  @override
  String get walletBankSettingsAddOverseasOption => '日本以外的银行';

  @override
  String get walletBankSettingsOverseasAddTitle => '添加海外银行账户';

  @override
  String get walletBankSettingsOverseasAddDescription => '请输入日本以外银行账户的信息。';

  @override
  String get walletBankSettingsCancelAction => '取消';

  @override
  String get walletBankSettingsAddSuccess => '银行账户已添加。';

  @override
  String get walletBankSettingsAddFailure => '银行账户添加失败，请稍后重试。';

  @override
  String get walletBankSettingsRequiredError => '请填写全部字段。';

  @override
  String get walletBankSettingsAccountHolderMismatchError =>
      '口座名义与本人认证信息中的姓名不一致。';

  @override
  String get walletBankSettingsOverseasBankNameHint => 'Example National Bank';

  @override
  String get walletBankSettingsOverseasBranchNameHint => 'New York Main Branch';

  @override
  String get walletBankSettingsBranchNumberLabel => '分行编号';

  @override
  String get walletBankSettingsBranchNumberHint => '001';

  @override
  String get walletBankSettingsOverseasBranchNumberHint => '102';

  @override
  String get walletBankSettingsOverseasAccountNumberHint => '1234567890';

  @override
  String get walletBankSettingsOverseasAccountHolderLabel => '账户名义';

  @override
  String get walletBankSettingsOverseasAccountHolderHint => 'JOHN SMITH';

  @override
  String get walletBankSettingsOwnerAddressLabel => '账户名义人地址';

  @override
  String get walletBankSettingsOwnerAddressHint =>
      '123 Example Avenue, New York, NY 10001, USA';

  @override
  String get walletBankSettingsOwnerNationalityLabel => '账户名义人国籍';

  @override
  String get walletBankSettingsOwnerNationalityHint => 'United States';

  @override
  String get walletBankSettingsSwiftCodeLabel => 'SWIFT / BIC';

  @override
  String get walletBankSettingsSwiftCodeHint => 'EXNBUS33XXX';

  @override
  String get walletBankSettingsBankCountryLabel => '银行所在国';

  @override
  String get walletBankSettingsBankCountryHint => 'United States';

  @override
  String get walletBankSettingsBranchAddressLabel => '分行地址';

  @override
  String get walletBankSettingsBranchAddressHint =>
      '456 Sample Street, New York, NY 10005, USA';

  @override
  String get walletBankSettingsDomesticChipLabel => '日本国内';

  @override
  String get walletBankSettingsOverseasChipLabel => '海外';

  @override
  String get walletBankSettingsDeleteAction => '删除';

  @override
  String get walletBankSettingsDeleteConfirmTitle => '删除账户';

  @override
  String get walletBankSettingsDeleteConfirmBody => '确定要删除这个出金账户吗？此操作无法撤销。';

  @override
  String get walletBankSettingsDeleteSuccess => '出金账户已删除。';

  @override
  String get walletBankSettingsDeleteFailure => '出金账户删除失败。';

  @override
  String walletBankAccountExpireNotice(Object date) {
    return '请在 $date 前完成汇款';
  }

  @override
  String get walletHistoryPendingStatus => '未完成';

  @override
  String get walletHistoryInflowLabel => '收入';

  @override
  String get walletHistoryOutflowLabel => '支出';

  @override
  String get walletAutoReflectedSuffix => '（自动反映）';

  @override
  String get walletDataLoadError => '入金信息读取失败。';

  @override
  String get walletPendingDepositEmptyMessage =>
      '当前没有申请中且等待入金的基金。本公司不接受在申购前预先存放出资金。请务必在完成投资商品申购并中签后再进行入金。';

  @override
  String get walletPendingDepositEmptyAction => '查看基金列表';

  @override
  String get walletPendingDepositUnavailableMessage => '未找到需要入金的申请信息。';

  @override
  String get walletProjectDepositAccountUnavailableMessage => '未能获取该项目的入金账户信息。';

  @override
  String get walletWithdrawTitle => '出金申请';

  @override
  String get walletWithdrawAvailableAmountLabel => '可出金额';

  @override
  String get walletWithdrawLockedAmountTitle => '不可出金额';

  @override
  String get walletWithdrawLockedBreakdownTitle => '不可出金明细';

  @override
  String get walletWithdrawLockedReasonPrefix => '备注：';

  @override
  String get walletWithdrawLockedStartLabel => '锁定开始';

  @override
  String get walletWithdrawLockedReleaseLabel => '预计解锁';

  @override
  String get walletWithdrawAmountLabel => '出金金额';

  @override
  String get walletWithdrawAmountHint => '¥100,000';

  @override
  String get walletWithdrawDestinationLabel => '汇款账户';

  @override
  String get walletWithdrawFeeLabel => '手续费';

  @override
  String walletWithdrawMaxAfterFee(String amount) {
    return '扣除手续费后，本次最多可提现 $amount。';
  }

  @override
  String get walletWithdrawSelectDestination => '请选择汇款账户';

  @override
  String get walletWithdrawNeedAccountMessage => '尚未登记出金账户，请先添加。';

  @override
  String get walletWithdrawNeedAccountAction => '添加出金账户';

  @override
  String get walletWithdrawProfileVerificationRequiredTitle => '需要本人认证';

  @override
  String get walletWithdrawProfileVerificationRequiredMessage =>
      '提交出金申请前，请先完成本人认证。';

  @override
  String get walletWithdrawProfileVerificationRequiredAction => '前往本人认证';

  @override
  String get walletWithdrawProfileVerificationPendingTitle => '本人认证审核中';

  @override
  String get walletWithdrawProfileVerificationPendingMessage => '请在审核完成后再操作提现。';

  @override
  String get walletWithdrawPhoneVerificationRequiredMessage => '出金前需要先完成手机号认证。';

  @override
  String get walletWithdrawPhoneVerificationRequiredAction => '前往手机号认证';

  @override
  String get walletWithdrawSelectSheetTitle => '选择汇款账户';

  @override
  String get walletWithdrawSubmitAction => '提交出金申请';

  @override
  String get walletWithdrawConfirmTitle => '确认提现信息';

  @override
  String get walletWithdrawEstimatedArrivalLabel => '预计到账日';

  @override
  String get walletWithdrawEstimatedArrivalValue => '1-3个工作日';

  @override
  String get walletWithdrawNetAmountLabel => '实际到账';

  @override
  String get walletWithdrawCodeSentTargetLabel => '验证码将发送至';

  @override
  String get walletWithdrawConfirmHint => '点击确认后将向您的手机发送验证码，请完成身份验证。';

  @override
  String get walletWithdrawConfirmSendCodeAction => '确认，发送验证码';

  @override
  String get walletWithdrawBackEditAction => '返回修改';

  @override
  String get walletWithdrawVerificationHint => '验证码校验通过后，将按当前内容提交本次提现申请。';

  @override
  String get walletWithdrawCodeSent => '验证码已发送。';

  @override
  String get walletWithdrawCodeRequired => '请输入6位验证码。';

  @override
  String get walletWithdrawVerifyTitle => '身份验证';

  @override
  String walletWithdrawCountdownLabel(Object seconds) {
    return '$seconds秒后可重新发送';
  }

  @override
  String get walletWithdrawResendReady => '现在可以重新发送验证码';

  @override
  String walletWithdrawVerifyAmountHint(Object amount) {
    return '验证成功后，将提交 $amount 提现申请。';
  }

  @override
  String get walletWithdrawVerifySubmitAction => '验证并提交';

  @override
  String get walletWithdrawSubmitPending => '出金功能将在后续接入。';

  @override
  String get walletWithdrawAmountInvalid => '请输入有效的出金金额。';

  @override
  String get walletWithdrawAmountExceedsAvailable => '出金金额超出可出金额。';

  @override
  String get walletWithdrawInsufficientBalance => '当前余额不足以覆盖出金金额与手续费。';

  @override
  String get walletWithdrawSelectAccountFirst => '请选择出金账户。';

  @override
  String get walletWithdrawSubmitSuccess => '出金申请已提交。';

  @override
  String get walletWithdrawSubmitFailure => '出金申请提交失败，请稍后重试。';

  @override
  String get walletWithdrawCancelAction => '取消';

  @override
  String get walletWithdrawCancelConfirmTitle => '确定取消提现吗？';

  @override
  String get walletWithdrawCancelConfirmBody => '将取消这笔未打款的出金申请，是否继续？';

  @override
  String get walletWithdrawCancelConfirmAction => '确认取消';

  @override
  String get walletWithdrawCancelSuccess => '出金申请已取消。';

  @override
  String get walletWithdrawCancelFailure => '取消出金申请失败，请稍后重试。';

  @override
  String get walletWithdrawingAction => '出金中';

  @override
  String get walletWithdrawHistoryAction => '出金记录';

  @override
  String get walletWithdrawingPageTitle => '出金中列表';

  @override
  String get walletWithdrawHistoryPageTitle => '出金记录';

  @override
  String get walletWithdrawHistoryFilterAll => '全部';

  @override
  String get walletWithdrawRecordEmpty => '暂无可显示的出金记录。';

  @override
  String get walletWithdrawRecordFeeLabel => '手续费';

  @override
  String get walletWithdrawRecordApplyTimeLabel => '申请时间';

  @override
  String get walletWithdrawRecordPaidTimeLabel => '到账时间';

  @override
  String get walletWithdrawRecordBookedTimeLabel => '预约时间';

  @override
  String get walletWithdrawRecordBankNumberLabel => '收款账户';

  @override
  String get walletWithdrawRecordTypeBankTransfer => '银行转账';

  @override
  String get walletWithdrawRecordTypeCash => '现金提现';

  @override
  String get walletWithdrawRecordTypeGentlePay => '提现到 GentlePay';

  @override
  String get walletWithdrawRecordStatusPending => '处理中';

  @override
  String get walletWithdrawRecordStatusDone => '已完成';

  @override
  String get walletWithdrawRecordStatusUnpaid => '打款中';

  @override
  String get walletWithdrawRecordStatusPaid => '已打款';

  @override
  String get walletWithdrawRecordStatusFailedUnconfirmed => '打款失败未确认';

  @override
  String get walletWithdrawRecordStatusFailedConfirmed => '打款失败已确认';

  @override
  String get walletWithdrawRecordStatusRevoked => '已取消';

  @override
  String get walletWithdrawRecordStatusUnknown => '状态未知';

  @override
  String get myPagePendingEmptyState => '当前没有申请中或等待抽签的项目。';

  @override
  String get myPageOrderInquiryEmptyState => '当前没有订单照会。';

  @override
  String get myPageApplyHistoryEmptyState => '当前暂无申购记录。';

  @override
  String get myPageCoolingOffEmptyState => '当前没有处于冷静期内的项目。';

  @override
  String get myPageInvestmentStatusEmptyState => '暂无运用状况。';

  @override
  String get myPageOperatingFundsEmptyState => '当前没有运用中的基金。';

  @override
  String get myPageOperatingEndedFundsEmptyState => '当前没有运用结束的基金。';

  @override
  String get myPageOperatingFundsEmptyAction => '去申请';

  @override
  String get myPageSectionLoadError => '该区块加载失败，请重试。';

  @override
  String get myPageApplyHistoryListTitle => '申购记录列表';

  @override
  String get myPageApplyFilterAll => '全部';

  @override
  String get myPageApplyFilterApplying => '申请中';

  @override
  String get myPageApplyFilterPendingConfirmation => '待确认';

  @override
  String get myPageApplyFilterCompleted => '购买成功';

  @override
  String get myPageApplyFilterInvalid => '已失效';

  @override
  String get myPageApplyStatusApplying => '申请中';

  @override
  String get myPageApplyStatusPendingConfirmation => '待确认';

  @override
  String get myPageApplyStatusCompleted => '购买成功';

  @override
  String get myPageApplyStatusInvalid => '已失效';

  @override
  String get myPageApplyInvalidToast => '该申请已失效';

  @override
  String get myPageApplyConfirmationPendingAtLabel => '待确认时间';

  @override
  String get myPageApplyCompletedAtLabel => '完成时间';

  @override
  String get myPageApplyInvalidAtLabel => '失效时间';

  @override
  String get myPageApplyStatusUnderReview => '审核中';

  @override
  String get myPageApplyStatusReviewed => '已审核';

  @override
  String get myPageApplyStatusAwaitingPayment => '待入金';

  @override
  String get myPageApplyStatusPaid => '已入金';

  @override
  String get myPageApplyStatusCancellationReview => '取消审核中';

  @override
  String get myPageApplyStatusCancelled => '已取消';

  @override
  String myPageApplyWinningUnitsDetail(String count) {
    return '中签口数: $count';
  }

  @override
  String myPageApplyInvestmentUnitsDetail(String count) {
    return '投资口数: $count';
  }

  @override
  String myPageApplyInvestmentAmountDetail(String amount) {
    return '投资金额: $amount';
  }

  @override
  String myPageApplyPurchaseSucceededAtDetail(String dateTime) {
    return '购买成功时间: $dateTime';
  }

  @override
  String myPageCoolingOffDeadlineRemaining(Object date, int days) {
    return '截止 $date（剩余 $days 天）';
  }

  @override
  String myPageCoolingOffDeadlineExpired(Object date) {
    return '$date 已截止';
  }

  @override
  String get myPageActiveFundDetailTitle => '运用中基金详情';

  @override
  String get myPageHiwariPreOpExplain =>
      '如果在运用开始日前完成购买和入金，从完成后至运用开始日前一天期间，也会按照本基金的预期收益率按日产生收益。';

  @override
  String get myPageHiwariTransfer => '转让日割';

  @override
  String get myPageHiwariDeposit => '入金日割';

  @override
  String get myPageHiwariContract => '成交日割';

  @override
  String get myPageHiwariCalculationPeriod => '计算期间';

  @override
  String get myPageHiwariDistributionPeriod => '合并支付的分配期间';

  @override
  String get myPageHiwariPaymentExplanation => '日割收益将与对应分配期间的常规收益一并支付。';

  @override
  String get myPageHiwariContractDate => '成交日';

  @override
  String get myPageHiwariInfoTitle => '按日收益信息';

  @override
  String get myPageHiwariRevenueBaseDate => '收益基准日';

  @override
  String get myPageHiwariContractUnits => '成交口数';

  @override
  String get myPageHiwariPreOpProRataBadge => '运用开始前的按日收益';

  @override
  String get myPageHiwariReturnPeriod => '收益期间';

  @override
  String get myPageHiwariEligibleUnits => '适用份数';

  @override
  String get myPageHiwariMissingValue => '—';

  @override
  String myPageHiwariPeriodRange(Object start, Object end) {
    return '$start～$end';
  }

  @override
  String get myPageActiveFundMetaTitle => '合约信息';

  @override
  String get myPageActiveFundValidInvestmentAmountLabel => '有效投资额';

  @override
  String get myPageActiveFundInvestUnitsLabel => '投资口数';

  @override
  String get myPageActiveFundValidUnitsLabel => '有效口数';

  @override
  String get myPageActiveFundSellingUnitsLabel => '卖出执行中';

  @override
  String get myPageActiveFundRemainingUnitsLabel => '剩余口数';

  @override
  String get myPageActiveFundRedeemedStatus => '已偿还';

  @override
  String get myPageActiveFundFloatingYieldLabel => '浮动';

  @override
  String get myPageInvestorTypeInvestment => '投资';

  @override
  String get myPageInvestorTypeBorrowing => '贷付';

  @override
  String myPageInvestorReturnFixedYield(Object pct) {
    return '预期收益率 $pct%';
  }

  @override
  String get myPageInvestorReturnFloating => '浮动';

  @override
  String myPageInvestorReturnFixedFloating(Object pct) {
    return '固定$pct%+浮动';
  }

  @override
  String myPageInvestorReturnBorrowRate(Object pct) {
    return '利率 $pct%';
  }

  @override
  String get myPageActiveFundProcessIdLabel => '流程ID';

  @override
  String get myPageActiveFundInvestorCodeLabel => '投资者区分';

  @override
  String get myPageActiveFundAppliedAtLabel => '申请时间';

  @override
  String get myPageActiveFundWithdrawnAtLabel => '出金时间';

  @override
  String get myPageActiveFundTotalBenefitLabel => '总收益';

  @override
  String get myPageActiveFundBenefitHistoryTitle => '收益记录';

  @override
  String get myPageActiveFundBenefitAmountLabel => '分配金';

  @override
  String get myPageActiveFundTaxLabel => '税额';

  @override
  String get myPageActiveFundNetBenefitLabel => '税后收益';

  @override
  String get myPageActiveFundReportAction => '报告';

  @override
  String get myPageActiveFundReportTitle => '收益报告';

  @override
  String get myPageActiveFundReportUnavailableNotice => '暂时没有相关文档';

  @override
  String get myPageActiveFundWithdrawAction => '出金申请';

  @override
  String get myPageActiveFundWithdrawDone => '已出金';

  @override
  String get myPageActiveFundCoolingPeriod => '冷却期间';

  @override
  String get myPageActiveFundWithdrawConfirmTitle => '确认提交出金申请？';

  @override
  String get myPageActiveFundWithdrawConfirmBody => '将为该笔收益提交出金申请。';

  @override
  String get myPageActiveFundWithdrawConfirmAction => '确认提交';

  @override
  String get myPageActiveFundWithdrawSuccess => '出金申请已提交。';

  @override
  String get myPageActiveFundWithdrawFailure => '出金申请提交失败，请稍后重试。';

  @override
  String get myPageActiveFundResaleAction => '转卖申请';

  @override
  String get myPageActiveFundResaleComingSoon => '转卖申请功能会在后续实现中接入。';

  @override
  String get myPageActiveFundBenefitEmptyState => '暂无收益记录。';

  @override
  String get myPageActiveFundBenefitLoadError => '收益记录获取失败。';

  @override
  String myPageActiveFundBenefitSeq(int seq) {
    return '第 $seq 次分配';
  }

  @override
  String myPageActiveFundBenefitPeriodRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get myPageResaleOrderTitle => '卖出委托';

  @override
  String get myPageResaleTabOrder => '卖出';

  @override
  String get myPageResaleTabConfirm => '订单内容';

  @override
  String get myPageResaleFundNameLabel => '基金名';

  @override
  String get myPageResaleInvestorTypeLabel => '出资者类别';

  @override
  String get myPageResaleOrderMethodLabel => '委托方式';

  @override
  String get myPageResaleOrderMethodValue => '卖出委托';

  @override
  String get myPageResaleAvailableUnitsLabel => '可售口数';

  @override
  String get myPageResaleSellUnitsLabel => '卖出口数';

  @override
  String get myPageResaleUnitPriceLabel => '卖出单价';

  @override
  String get myPageResaleFeeLabel => '卖出手续费';

  @override
  String get myPageResaleFeeValue => '成交金额的1.65%';

  @override
  String get myPageResaleAgreementLabel => '文件确认';

  @override
  String get myPageResaleAgreementBody => '我已同意以下文件并确认其内容，申请普通卖出委托。';

  @override
  String get myPageResaleAgreementSampleLabel => '契约地位转让协议（样本）';

  @override
  String get myPageResaleTotalAmountLabel => '卖出总额';

  @override
  String get myPageResaleFeeAmountLabel => '手续费金额';

  @override
  String get myPageResaleNetAmountLabel => '预计到账金额';

  @override
  String get myPageResaleValidationMessage => '请输入可卖范围内的口数。';

  @override
  String get myPageResalePriceUnavailable => '暂时无法获取卖出单价。';

  @override
  String get myPageResaleConfirmButton => '确认';

  @override
  String get myPageResaleBackButton => '返回修改';

  @override
  String get myPageResaleSubmitButton => '提交申请';

  @override
  String get myPageResaleUnitsSuffix => '口';

  @override
  String get myPageResaleYenSuffix => '円';

  @override
  String get myPageResaleFlowOrderTitle => '填写卖出内容';

  @override
  String get myPageResaleFlowOrderSubtitle => '请核对卖出口数及单价。';

  @override
  String get myPageResaleFlowConfirmTitle => '最终确认卖出内容';

  @override
  String get myPageResaleFlowConfirmSubtitle => '确认无误后，即可从此页提交卖出委托。';

  @override
  String get myPageResaleQuantityHint => '请输入想卖出的口数和卖出单价。';

  @override
  String get myPageResaleQuickMax => 'MAX';

  @override
  String get myPageResaleLiveEstimateFormulaLabel => '当前委托试算';

  @override
  String get myPageResaleAgreementSectionTitle => '书面与确认事项';

  @override
  String get myPageResaleReviewSectionTitle => '订单内容';

  @override
  String get myPageResaleReviewHint => '请确认挂牌条件与预计到账金额，确认无误后再提交。';

  @override
  String get myPageResaleSummarySectionTitle => '预计到账';

  @override
  String get myPageResaleFinalNoticeTitle => '最终确认后将提交卖出委托';

  @override
  String get myPageResaleFinalNoticeBody =>
      '提交后将按当前内容进入挂牌流程。请再次确认口数、单价与预计到账金额。';

  @override
  String myPageResaleFixedYieldLabel(Object ratio) {
    return '固定$ratio收益率';
  }

  @override
  String myPageResaleInvestorTypeFallback(Object ratio) {
    return '固定$ratio收益率';
  }

  @override
  String get myPageResaleHintTitle => '提示';

  @override
  String myPageResaleFinalConfirmMessage(Object price, Object units) {
    return '确认以单价$price円卖出该项目持分$units口吗？';
  }

  @override
  String get myPageResaleSubmitSuccess => '卖出申请已提交。';

  @override
  String get myPageResaleSubmitFailure => '卖出申请提交失败，请稍后重试。';

  @override
  String get secondaryMarketListLoadError => '自由市场列表加载失败。';

  @override
  String get secondaryMarketDetailLoadError => '自由市场详情加载失败。';

  @override
  String get secondaryMarketDetailUnavailable => '未找到该挂牌信息。';

  @override
  String get secondaryMarketDetailSoldOutMessage => '该挂牌已售罄。';

  @override
  String get secondaryMarketBuyAction => '购入';

  @override
  String get secondaryMarketOrderTimeLabel => '订单时间';

  @override
  String get secondaryMarketInvestorTypeLabel => '出资者种别';

  @override
  String get secondaryMarketSellUnitsLabel => '挂牌口数';

  @override
  String get secondaryMarketSoldUnitsLabel => '成交口数';

  @override
  String get secondaryMarketRemainingUnitsLabel => '剩余口数';

  @override
  String get secondaryMarketCompletionRateLabel => '成交率';

  @override
  String get secondaryMarketPricePerUnitCaption => '每1口';

  @override
  String get secondaryMarketOverviewTitle => '交易概览';

  @override
  String get secondaryMarketUpdateTimeLabel => '更新时间';

  @override
  String get secondaryMarketOrderIdLabel => '订单ID';

  @override
  String get secondaryMarketActivityTitle => '市场动态';

  @override
  String get secondaryMarketApplicationsCountLabel => '申请件数';

  @override
  String get secondaryMarketDealsCountLabel => '成交件数';

  @override
  String get secondaryMarketLatestApplicationLabel => '最新申请';

  @override
  String get secondaryMarketLatestDealLabel => '最新成交';

  @override
  String get secondaryMarketDocumentsTitle => '相关文件';

  @override
  String get secondaryMarketDocumentPending => '资料准备中';

  @override
  String get secondaryMarketDocumentOpenAction => '查看文件';

  @override
  String get secondaryMarketBuyOrderTitle => '购入订单';

  @override
  String get secondaryMarketTradeTabBuy => '购入';

  @override
  String get secondaryMarketTradeTabConfirm => '确认';

  @override
  String get secondaryMarketBuyOrderMethodLabel => '订单方式';

  @override
  String get secondaryMarketBuyOrderMethodValue => '购入订单';

  @override
  String get secondaryMarketBuyAvailableUnitsLabel => '可购入口数';

  @override
  String get secondaryMarketBuyUnitsLabel => '购入口数';

  @override
  String get secondaryMarketBuyUnitPriceLabel => '购入单价';

  @override
  String get secondaryMarketBuyFeeLabel => '购入手续费';

  @override
  String get secondaryMarketBuyFeeValue => '交易金额的1.65%';

  @override
  String get secondaryMarketElectronicTradeDocument => '电子交易重要事项说明书';

  @override
  String get secondaryMarketBuyAgreementLabel => '文件确认';

  @override
  String get secondaryMarketBuyAgreementBody => '我已同意以下文件并确认内容后发起购入申请。';

  @override
  String get secondaryMarketBuyAgreementSampleLabel => '查看相关文件';

  @override
  String get secondaryMarketBuyConfirmButton => '去确认';

  @override
  String get secondaryMarketBuyBackButton => '返回';

  @override
  String get secondaryMarketBuySubmitButton => '提交购入';

  @override
  String get secondaryMarketBuyValidationMessage => '请输入购入口数并同意文件确认。';

  @override
  String get secondaryMarketBuyFlowInputTitle => '填写购入内容';

  @override
  String get secondaryMarketBuyFlowInputSubtitle => '先完成数量选择与文件确认，再进入下一步确认。';

  @override
  String get secondaryMarketBuyFlowConfirmTitle => '最终确认购入内容';

  @override
  String get secondaryMarketBuyFlowConfirmSubtitle => '确认内容无误后，可直接在本页提交购入申请。';

  @override
  String get secondaryMarketBuyQuantityHint => '请选择想要购入的口数。';

  @override
  String get secondaryMarketBuyQuickMax => 'MAX';

  @override
  String get secondaryMarketBuyLiveEstimateTitle => '金额试算';

  @override
  String get secondaryMarketBuyLiveEstimateFormulaLabel => '当前订单内容';

  @override
  String get secondaryMarketBuySummarySectionTitle => '预计支付';

  @override
  String get secondaryMarketBuyAgreementSectionTitle => '文件与确认事项';

  @override
  String get secondaryMarketBuyStickyAmountLabel => '预计支付额';

  @override
  String get secondaryMarketBuyReviewSectionTitle => '订单内容';

  @override
  String get secondaryMarketBuyReviewHint => '请再次确认订单细节，确认无误后再提交购入申请。';

  @override
  String get secondaryMarketBuyFinalNoticeTitle => '完成最终确认后将发送购入申请';

  @override
  String get secondaryMarketBuyFinalNoticeBody =>
      '提交后会根据本次订单内容进入购入处理，请再次确认口数与预计支付金额。';

  @override
  String get secondaryMarketBuyTotalAmountLabel => '购入总额';

  @override
  String get secondaryMarketBuyFeeAmountLabel => '手续费';

  @override
  String get secondaryMarketBuyPaymentAmountLabel => '支付总额';

  @override
  String get secondaryMarketBuyFinalConfirmTitle => '提示';

  @override
  String secondaryMarketBuyFinalConfirmMessage(Object price, Object units) {
    return '确认以单价$price円购买该项目$units口份额吗？';
  }

  @override
  String get secondaryMarketBuySubmitSuccess => '已提交购入申请。';

  @override
  String get secondaryMarketBuySubmitFailure => '购入申请提交失败，请稍后重试。';

  @override
  String get commonNext => '下一步';

  @override
  String get commonSkipChevron => '跳过 ›';

  @override
  String get commonOther => '其他';

  @override
  String get verificationPreviewLiveness => '体验活体检测（真实 SDK）';

  @override
  String get verificationPreviewNoSubmit => 'App 不会将照片提交到业务后台核验身份。';

  @override
  String get verificationPreviewCaptured => '活体采集成功';

  @override
  String get verificationPreviewSimulateSuccess => '模拟成功';

  @override
  String get verificationPreviewSimulateFailure => '模拟失败';

  @override
  String get verificationPreviewTitle => '个人认证预览';

  @override
  String get verificationPreviewHint => '使用模拟资料，照片和申请不会提交到后台。请勿使用真实证件。';

  @override
  String get verificationPreviewFailOnce => '模拟首次提交失败';

  @override
  String get documentCameraTitle => '拍摄身份证件';

  @override
  String get documentCameraFront => '正面';

  @override
  String get documentCameraBack => '背面';

  @override
  String get documentCameraTilt => '斜面';

  @override
  String get documentCameraFace => '人脸';

  @override
  String get documentCameraAlign => '请将证件完整放入取景框内。';

  @override
  String get documentCameraHint => '请避开反光和阴影，确保文字清晰后按下快门。';

  @override
  String get documentCameraReview => '请确认整张证件都在画面内，且文字清晰可读。';

  @override
  String get documentCameraRetake => '重新拍摄';

  @override
  String get documentCameraUse => '使用照片';

  @override
  String get documentCameraFallback => '打开系统相机';

  @override
  String get personalBankEyebrow => 'BANK ACCOUNT';

  @override
  String get personalBankTitle => '登记提现账户';

  @override
  String get personalBankBody => '请登记本人名下的账户，用于接收分红、赎回款及出售所得。';

  @override
  String get personalReviewNext => '确认填写内容';

  @override
  String get personalReviewTitle => '确认填写内容';

  @override
  String get personalReviewEdit => '修改';

  @override
  String get personalReviewName => '姓名';

  @override
  String get personalReviewDocument => '证件';

  @override
  String get personalReviewPhotos => '拍摄';

  @override
  String get personalReviewExperience => '投资经验';

  @override
  String get personalReviewAccount => '账户';

  @override
  String get personalReviewSkipped => '未登记';

  @override
  String get personalReviewSubmit => '提交认证申请';

  @override
  String get personalAuditPendingTitle => '正在审核中';

  @override
  String get personalAuditPendingBody => '已收到您的认证申请。审核结果将通过推送和邮件通知您。';

  @override
  String get personalAuditRegistered => '会员注册';

  @override
  String get personalAuditApplied => '提交认证申请';

  @override
  String get personalAuditReviewing => '审核';

  @override
  String get personalAuditApproved => '认证完成，开始投资';

  @override
  String get personalAuditWaiting => '等待审核期间';

  @override
  String get personalAuditFunds => '查看宿主基金';

  @override
  String get personalAuditSimulation => '模拟分红和宿主里程';

  @override
  String get personalAuditHotels => '查看可用宿主里程入住的酒店';

  @override
  String get personalAuditRetryTitle => '请重新提交认证申请';

  @override
  String get personalAuditRetryBody => '我们未能确认您提交的资料。请核对以下信息后重新申请。';

  @override
  String get personalAuditReasons => '未能确认的原因';

  @override
  String get personalAuditReasonNotice => '请查看审核结果通知。如需了解详情，请联系我们。';

  @override
  String get personalAuditRetryNote => '请核对已保存的内容，修改相关信息后重新申请。';

  @override
  String get personalAuditRetryAction => '修改并重新申请';

  @override
  String get personalAuditSamplePhoto => '证件照片不清晰';

  @override
  String get personalAuditSampleAddress => '填写的地址与证件地址不一致';

  @override
  String get personalApprovedTitle => '正式认证已完成';

  @override
  String get personalApprovedBody => '现在可以投资宿主基金了。';

  @override
  String get personalApprovedReward => '认证奖励';

  @override
  String get personalApprovedCredited => '已计入宿主里程余额';

  @override
  String get personalApprovedNote => '宿主里程并非现金分配，使用价值会变动，1 里程不等于 1 日元。';

  @override
  String get personalApprovedFunds => '查看宿主基金';

  @override
  String get personalApprovedSampleCampaign =>
      '首次投资基金最高可获 40,000 宿主里程（活动期间 2026.12.14–12.21）';

  @override
  String get personalReceivedTitle => '已收到您的认证申请';

  @override
  String get personalReceivedBody => '审核结果将通过推送和邮件通知您。审核期间仍可浏览基金和酒店。';

  @override
  String get personalReceivedStatus => '当前会员状态';

  @override
  String get personalReceivedPending => '认证申请（待审核）';

  @override
  String get personalReceivedCheck => '查看审核状态';

  @override
  String get personalReceivedHome => '返回首页';

  @override
  String get personalIdentityEyebrow => 'IDENTITY';

  @override
  String get personalDocumentSelect => '请选择身份证件';

  @override
  String get personalDocumentFrame => '将证件正面对准框内拍摄';

  @override
  String get personalDocumentLighting => '请在光线充足的地方拍摄，避免反光。';

  @override
  String get personalDocumentStart => '开始拍摄';

  @override
  String get personalSuitabilityEyebrow => 'SUITABILITY';

  @override
  String get personalExperienceHint => '请选择投资经验';

  @override
  String get personalContactEyebrow => 'CONTACT INFO';

  @override
  String get personalContactTitle => '联系方式和地址';

  @override
  String get personalMobileLabel => '手机号码';

  @override
  String get personalSmsAction => '短信认证';

  @override
  String get personalSmsVerified => '已完成短信认证';

  @override
  String get personalBuildingLabel => '楼名及房间号';

  @override
  String get personalBasicEyebrow => 'PROFILE';

  @override
  String get personalStageBasic => '基本信息';

  @override
  String get personalStageSuitability => '适当性评估';

  @override
  String get personalFacePhotoStage => '拍摄自拍照';

  @override
  String get personalFaceVerifyStage => '人脸认证';

  @override
  String get personalFaceReview => '请确认自拍照';

  @override
  String get personalFaceReady => '自拍照已上传';

  @override
  String get personalFaceNext => '接下来将通过人脸认证确认您的身份。';

  @override
  String get personalFaceStart => '开始人脸认证';

  @override
  String get personalFaceRetake => '重新拍摄自拍照';

  @override
  String get personalFaceTurn => '请将面部对准框内，缓慢向左右转头';

  @override
  String get personalFaceAccessories => '请摘下帽子、口罩和太阳镜。';

  @override
  String get personalStageIdentity => '身份认证';

  @override
  String get personalStageBank => '提现账户';

  @override
  String get personalFamilyKana => '姓（片假名）';

  @override
  String get personalGivenKana => '名（片假名）';

  @override
  String get personalGuideNav => '正式注册指南';

  @override
  String get personalGuideEyebrow => 'REGISTRATION';

  @override
  String get personalGuideTitle => '完成正式注册，开始投资';

  @override
  String get personalGuideBody => '投资宿主基金前，需要依法完成身份认证。填写申请约需 5 分钟。';

  @override
  String get personalGuideBasicDetail => '姓名、出生日期及地址';

  @override
  String get personalGuideExperience => '职业与投资经验';

  @override
  String get personalGuideSuitability => '投资者适当性评估';

  @override
  String get personalGuidePhotos => '拍摄身份证件';

  @override
  String get personalGuideBank => '提现账户';

  @override
  String get personalGuideBankDetail => '用于收取分红和本金的账户';

  @override
  String get personalGuideMinute => '约 1 分钟';

  @override
  String get personalGuideTwoMinutes => '约 2 分钟';

  @override
  String get personalGuideCamera => '带摄像头的智能手机';

  @override
  String get personalGuideSave => '可暂存已填写的内容，稍后继续申请。';

  @override
  String get memberProfileFlowTitle => '本人信息输入';

  @override
  String get memberProfileStep1Title => 'Step 1：基本信息';

  @override
  String get memberProfileStep1Description => '请输入姓、名、片假名、罗马字姓名与联系方式';

  @override
  String get memberProfileNameKanjiLabel => '姓名';

  @override
  String get memberProfileNameKanjiHint => '田中 太郎';

  @override
  String get memberProfileNameKanaLabel => '片假名';

  @override
  String get memberProfileNameKanaHint => 'タナカ タロウ';

  @override
  String get memberProfileFamilyNameLabel => '姓';

  @override
  String get memberProfileFamilyNameHint => '田中';

  @override
  String get memberProfileGivenNameLabel => '名';

  @override
  String get memberProfileGivenNameHint => '太郎';

  @override
  String get memberProfileFamilyNameKanaLabel => '姓（片假名）';

  @override
  String get memberProfileFamilyNameKanaHint => 'タナカ';

  @override
  String get memberProfileGivenNameKanaLabel => '名（片假名）';

  @override
  String get memberProfileGivenNameKanaHint => 'タロウ';

  @override
  String get memberProfileFullNameRomanLabel => '姓名（罗马字/大写）';

  @override
  String get memberProfileFamilyNameRomanLabel => '姓（罗马字/大写）';

  @override
  String get memberProfileFamilyNameRomanHint => 'TANAKA';

  @override
  String get memberProfileGivenNameRomanLabel => '名（罗马字/大写）';

  @override
  String get memberProfileGivenNameRomanHint => 'TARO';

  @override
  String get memberProfileBirthdayLabel => '出生日期';

  @override
  String get memberProfileBirthdayHint => '请选择出生日期';

  @override
  String get memberProfileSexLabel => '性别';

  @override
  String get memberProfileSexFemale => '女';

  @override
  String get memberProfileSexMale => '男';

  @override
  String get memberProfileSexOther => '其他';

  @override
  String get memberCountryJapan => '日本';

  @override
  String get memberCountryUnitedStates => '美国';

  @override
  String get memberCountryCanada => '加拿大';

  @override
  String get memberCountrySingapore => '新加坡';

  @override
  String get memberCountryUnitedKingdom => '英国';

  @override
  String get memberCountryChina => '中国';

  @override
  String get memberCountryHongKong => '香港';

  @override
  String get memberCountryTaiwan => '台湾';

  @override
  String get memberCountrySouthKorea => '韩国';

  @override
  String get memberCountryTurkey => '土耳其';

  @override
  String get memberCountryGermany => '德国';

  @override
  String get memberCountryFrance => '法国';

  @override
  String get memberCountryThailand => '泰国';

  @override
  String get memberCountryMalaysia => '马来西亚';

  @override
  String get memberCountryAustralia => '澳大利亚';

  @override
  String get memberCountryRussia => '俄罗斯';

  @override
  String get memberCountryPhilippines => '菲律宾';

  @override
  String get memberCountryOther => '其他';

  @override
  String get memberProfileNationalityLabel => '国籍';

  @override
  String get memberProfileDocumentExample => '拍摄示例';

  @override
  String get memberProfileTaxCountryLabel => '纳税国';

  @override
  String get memberProfileTaxCountryHint => '日本';

  @override
  String get memberProfileUnderageTitle => '本服务仅限 18 岁以上用户使用。';

  @override
  String get memberProfileUnderageBody => '根据不动产特定共同事业法，未成年人不能提交投资申请。';

  @override
  String get memberProfilePhoneLabel => '电话号码';

  @override
  String get memberProfilePhoneHint => '090-1234-5678';

  @override
  String get memberProfileStep2Title => 'Step 2：地址信息';

  @override
  String get memberProfileStep2Description => '用于身份确认';

  @override
  String get memberProfilePostalCodeLabel => '邮编';

  @override
  String get memberProfilePostalCodeHint => '1000001';

  @override
  String get memberProfileAddressSearch => '地址检索';

  @override
  String get memberProfileAddressSearchPending => '地址检索会在后续实现中接入。';

  @override
  String get memberProfileAddressSearchZipError => '请输入7位邮编。';

  @override
  String get memberProfileAddressSearchEmpty => '未找到对应地址。';

  @override
  String get memberProfileAddressSearchSelectTitle => '请选择地址';

  @override
  String get memberProfilePrefectureLabel => '都道府县';

  @override
  String get memberProfileCityAddressLabel => '市区町村・门牌';

  @override
  String get memberProfileCityAddressHint => '千代田区丸之内1-1-1';

  @override
  String get memberProfileStep3Title => 'Step 3：投资者适合性确认';

  @override
  String get memberProfileStep3Description =>
      '根据不动产特定共同事业法第 25 条，需要确认你的投资经验等信息。';

  @override
  String get memberIndustryLabel => '行业';

  @override
  String get memberEmployerLabel => '工作单位';

  @override
  String get memberIndustryIt => '信息技术与通信';

  @override
  String get memberIndustryFinance => '金融与保险';

  @override
  String get memberIndustryManufacturing => '制造业';

  @override
  String get memberIndustryRetail => '零售与服务';

  @override
  String get memberIndustryRealEstate => '房地产';

  @override
  String get memberIndustryMedical => '医疗与社会福利';

  @override
  String get memberIndustryPublic => '政府机关与团体';

  @override
  String get memberIndustryEducation => '教育';

  @override
  String get memberIndustryOther => '其他';

  @override
  String get memberProfileOccupationLabel => '职业';

  @override
  String get memberProfileAnnualIncomeLabel => '年收入';

  @override
  String get memberProfileFinancialAssetsLabel => '金融资产';

  @override
  String get memberProfileInvestmentExperienceLabel => '投资经验（可多选）';

  @override
  String get memberProfileInvestmentPurposeLabel => '投资目的';

  @override
  String get memberProfileFundSourceLabel => '投资资金性质';

  @override
  String get memberProfileFundSourceWarningTitle => '请注意';

  @override
  String get memberProfileFundSourceWarningStandard =>
      '本产品不保证本金，存在损失全部出资金额的可能。请在闲置资金范围内投资。';

  @override
  String get memberProfileFundSourceWarningHighRisk =>
      '本产品不保证本金，存在损失全部出资金额的可能。不建议使用生活费或借款进行投资，请在闲置资金范围内投资。';

  @override
  String get memberProfileRiskToleranceLabel => '风险承受度';

  @override
  String get memberProfileStep4Title => 'Step 4：身份确认（eKYC）';

  @override
  String get memberProfileStep4Description => '请拍摄身份确认文件';

  @override
  String get memberProfileDocumentGuideTitle => '上传证件说明';

  @override
  String get memberProfileDocumentGuideBody =>
      '请提交以下任一本人验证文件。\n\n① 居住者\n・个人编号卡（My Number 卡，仅正面）\n・在留卡\n・特别永住者证明书\n・驾照\n\n② 非居住者\n・母国政府核发之附照片身份证明文件\n・护照（照片页及持有人资料页）';

  @override
  String get memberProfileDocumentTypeLabel => '选择证件';

  @override
  String get memberProfilePhotoDocumentTitle => '拍摄文件（正・反面）';

  @override
  String get memberProfilePhotoDocumentDescription => '点击打开相机';

  @override
  String get memberProfilePhotoDocumentFrontTitle => '拍摄文件正面';

  @override
  String get memberProfilePhotoDocumentFrontDescription => '点击上传正面照片';

  @override
  String get memberProfilePhotoDocumentObliqueTitle => '拍摄证件斜面';

  @override
  String get memberProfilePhotoDocumentObliqueDescription =>
      '请倾斜证件，让正面和边缘厚度同时入镜。';

  @override
  String get memberProfilePhotoDocumentBackTitle => '拍摄文件反面';

  @override
  String get memberProfilePhotoDocumentBackDescription => '点击上传反面照片';

  @override
  String get memberProfileSelfieTitle => '拍摄自拍照';

  @override
  String get memberProfileSelfieDescription => '请正对镜头拍摄';

  @override
  String get memberProfileUploadDocumentPending => '证件拍摄功能会在后续实现中接入。';

  @override
  String get memberProfileUploadSelfiePending => '自拍拍摄功能会在后续实现中接入。';

  @override
  String get memberProfileStep5RealPersonTitle => 'Step 5：实人认证（人脸活体）';

  @override
  String get memberProfileStep5RealPersonDescription => '请使用摄像头完成人脸活体识别。';

  @override
  String get memberProfileStep5RealPersonSelfieRequired => '请先完成自拍照上传。';

  @override
  String get memberProfileStep5Title => 'Step 5：银行账户登记';

  @override
  String get memberProfileStep5Description => '请登记分配金收款账户';

  @override
  String get memberProfileBankRegionLabel => '银行所在地区';

  @override
  String get memberProfileBankNameLabel => '金融机构名称';

  @override
  String get jpBankSearch => '按银行名称、代码或假名搜索';

  @override
  String get jpBranchSearch => '按支店名称、编号或假名搜索';

  @override
  String get jpBankNoMatch => '未找到匹配的银行。';

  @override
  String get jpBranchManual => '未找到匹配的支店，请输入支店名称和三位支店编号。';

  @override
  String get jpSelectBankFirst => '请先选择银行';

  @override
  String get memberProfileBankNameHint => '三菱UFJ银行';

  @override
  String get memberProfileBranchLabel => '支店名称';

  @override
  String get memberProfileBranchHint => '丸之内支店';

  @override
  String get memberProfileAccountTypeLabel => '账户类型';

  @override
  String get memberProfileAccountNumberLabel => '账号';

  @override
  String get memberProfileAccountNumberHint => '1234567';

  @override
  String get memberProfileAccountHolderLabel => '账户名义（片假名）';

  @override
  String get memberProfileAccountHolderHint => 'タナカ タロウ';

  @override
  String get memberProfileNextConsent => '下一步：确认同意事项';

  @override
  String get memberProfileStep6Title => 'Step 6：确认同意事项';

  @override
  String get memberProfileStep6Description => '请确认以下事项，并全部同意。';

  @override
  String get memberProfileElectronicDeliveryTitle => '关于书面的电子交付';

  @override
  String get memberProfileElectronicDeliveryBody =>
      '根据不动产特定共同事业法，我们将以下书面以电子方式（App 内 PDF 文件）交付，而不是纸质方式。';

  @override
  String get memberProfileElectronicDeliveryItem1 => '签约前交付书面';

  @override
  String get memberProfileElectronicDeliveryItem2 => '签约时交付书面';

  @override
  String get memberProfileElectronicDeliveryItem3 => '财产管理相关报告书';

  @override
  String get memberProfileElectronicDeliveryItem4 => '业务及财产状况相关书类';

  @override
  String get memberProfileElectronicDeliveryFootnote =>
      '※ 您可随时从设置页面撤回电子交付同意。撤回后将以邮寄纸本方式交付。';

  @override
  String get memberProfileElectronicDeliveryConsent => '我同意以上电子交付方式';

  @override
  String get memberProfileAntiSocialTitle => '确认不属于反社会势力';

  @override
  String get memberProfileAntiSocialBody =>
      '本人声明并承诺，现在及将来均不属于暴力团、暴力团成员、准成员、关联企业、总会屋及其他反社会势力。';

  @override
  String get memberProfileAntiSocialConsent => '我确认自己不属于反社会势力';

  @override
  String get memberProfilePrivacyConsent => '我同意个人信息处理及隐私政策';

  @override
  String get memberProfileAgreeAndComplete => '全部同意并完成登记';

  @override
  String get memberProfileCompletedToast => '本人信息登记已完成。';

  @override
  String get memberProfileSavingProgressMessage => '上传保存中...';

  @override
  String get memberProfilePhotoUploadSuccess => '上传成功。';

  @override
  String get memberProfileSelfieUploadBypassedNotice =>
      '测试环境暂不支持自拍上传，当前可直接继续下一步。';

  @override
  String get occupationEmployee => '公司职员';

  @override
  String get occupationSelfEmployed => '个体经营';

  @override
  String get occupationPublicServant => '公务员';

  @override
  String get occupationHomemaker => '主妇/主夫';

  @override
  String get occupationStudent => '学生';

  @override
  String get occupationPensioner => '领取养老金';

  @override
  String get incomeUnder3m => '300万日元以下';

  @override
  String get income3to5m => '300万日元～500万日元以下';

  @override
  String get income5to7m => '500万日元～700万日元以下';

  @override
  String get income7to10m => '700万日元～1000万日元以下';

  @override
  String get income5to10m => '500万日元～1000万日元以下';

  @override
  String get incomeOver10m => '1000万日元以上';

  @override
  String get assetsUnder1m => '100万日元以下';

  @override
  String get assets1to3m => '100万日元～300万日元以下';

  @override
  String get assets3to5m => '300万日元～500万日元以下';

  @override
  String get assets1to5m => '100万日元～500万日元以下';

  @override
  String get assets5to10m => '500万日元～1000万日元以下';

  @override
  String get assets10to30m => '1000万日元～3000万日元以下';

  @override
  String get assetsOver10m => '1000万日元以上';

  @override
  String get assetsOver30m => '3000万日元以上';

  @override
  String get purposeAssetGrowth => '长期资产增值';

  @override
  String get purposeDividendIncome => '通过分配金获取定期收入';

  @override
  String get purposeIdleFunds => '运用闲置资金';

  @override
  String get purposeDiversification => '分散投资组合';

  @override
  String get fundSourceSurplus => '闲置资金（不影响生活）';

  @override
  String get fundSourceLivingFunds => '部分生活资金';

  @override
  String get fundSourceBorrowed => '借入资金';

  @override
  String get riskToleranceAcceptLoss => '理解并能承受本金损失风险';

  @override
  String get riskToleranceLowRisk => '只希望低风险投资';

  @override
  String get riskToleranceHighRisk => '可接受高风险高回报投资';

  @override
  String get documentTypeDriversLicense => '驾驶证';

  @override
  String get documentTypeMyNumber => 'My Number 卡';

  @override
  String get documentTypeResidenceCard => '在留卡';

  @override
  String get documentTypePassport => '护照';

  @override
  String get documentTypeOther => '其他个人证件';

  @override
  String get accountTypeOrdinary => '普通';

  @override
  String get accountTypeChecking => '当座';

  @override
  String get prefectureTokyo => '东京都';

  @override
  String get prefectureOsaka => '大阪府';

  @override
  String get prefectureKanagawa => '神奈川县';

  @override
  String get prefectureAichi => '爱知县';

  @override
  String get prefectureFukuoka => '福冈县';

  @override
  String get memberProfileExperienceStocks => '股票・ETF';

  @override
  String get memberProfileExperienceMutualFunds => '投资信托';

  @override
  String get memberProfileExperienceRealEstate => '不动产投资';

  @override
  String get memberProfileExperienceRealEstateCrowdfunding => '不动产众筹 / FTK';

  @override
  String get memberProfileExperienceBonds => '债券';

  @override
  String get memberProfileExperienceFxCrypto => '外汇・加密资产';

  @override
  String get memberProfileExperienceNone => '无投资经验';

  @override
  String get identityAuthPageTitle => '实人认证';

  @override
  String get identityAuthPageDescription => '请通过人脸核验完成实人认证，用于保护高敏感操作的安全。';

  @override
  String get identityAuthStartAction => '开始认证';

  @override
  String get identityAuthAlreadyVerified => '实人认证已完成。';

  @override
  String get identityAuthVerifySuccess => '实人认证成功。';

  @override
  String get identityAuthVerifyFailed => '实人认证失败，请稍后重试。';

  @override
  String get identityAuthCollectFailed => '人脸采集失败，请重试。';

  @override
  String get identityAuthLivenessNotConfigured => '人脸采集能力未配置。';

  @override
  String get identityAuthBiometricNotConfigured => '系统生物识别能力未配置。';

  @override
  String get identityAuthSensitiveBlocked => '当前无法继续该敏感操作。';

  @override
  String get identityAuthCameraPermissionRequired => '请先允许相机权限后再进行人脸认证。';

  @override
  String get identityAuthCameraPermissionSettingsRequired =>
      '继续进行人脸认证前，请前往系统设置开启相机权限。';

  @override
  String get permissionSettingsTitle => '需要权限设置';

  @override
  String get permissionSettingsCameraMessage => '相机权限已被关闭，请前往系统设置开启相机权限。';

  @override
  String get permissionSettingsPhotosMessage => '照片权限已被关闭，请前往系统设置开启照片访问权限。';

  @override
  String get permissionSettingsLocationMessage => '定位权限已被关闭，请前往系统设置开启定位权限。';

  @override
  String get identityAuthBaiduLicenseMissing => '未配置百度人脸SDK许可证。';

  @override
  String get xAccountServiceName => 'X 账户';

  @override
  String get xAccountSettingsTitle => 'X 账户关联';

  @override
  String get xAccountStatusDisconnected => '未关联';

  @override
  String get xAccountStatusConnecting => '等待授权';

  @override
  String get xAccountStatusConnected => '已关联';

  @override
  String get xAccountConnectAction => '关联 X 账户';

  @override
  String get xAccountSecurityDescription =>
      '授权过程在 X 完成。StellaVia 不会获取您的 X 密码，授权令牌由服务器安全管理。';

  @override
  String get xAccountAuthorizationOpenFailed => '无法打开 X 授权页面。';

  @override
  String get xAccountConnectionFailed => '无法更新 X 账户关联状态。';

  @override
  String get xAccountConnectedNotice => 'X 账户关联成功。';

  @override
  String get xAccountDisconnectAction => '解除绑定';

  @override
  String get xAccountDisconnectConfirmTitle => '解除 X 账户绑定？';

  @override
  String get xAccountDisconnectConfirmBody =>
      '解除后，KIZUNARK 发布内容将无法同步到 X。之后仍可重新关联。';

  @override
  String get xAccountDisconnectedNotice => '已解除 X 账户绑定。';

  @override
  String get xAccountDisconnectFailed => '无法解除 X 账户绑定。';

  @override
  String get kizunarkXConnectionPromptTitle => '是否关联 X 账户？';

  @override
  String get kizunarkXConnectionPromptBody =>
      '关联后，可选择将 StellaVia App 内 KIZUNARK 发布的内容同步到 X。每次发帖时都可以单独选择是否同步。';

  @override
  String get kizunarkXConnectionLaterAction => '暂不关联';

  @override
  String get kizunarkXConnectionAction => '关联 X';

  @override
  String get kizunarkXSyncLabel => '同步到 X';

  @override
  String get kizunarkXSyncConnectedDescription => '本次发布同时同步到已关联的 X 账户。';

  @override
  String get kizunarkXSyncDisconnectedDescription => '关联 X 账户后即可使用同步功能。';

  @override
  String get commonCopy => '复制';

  @override
  String get inviteFriendsTitle => '邀请好友';

  @override
  String get inviteFriendsHeroTitle => '邀请好友加入 StellaVia';

  @override
  String get inviteFriendsHeroDescription => '邀请好友，一起开启精彩的投资之旅。';

  @override
  String get inviteFriendsCountLabel => '已邀请好友';

  @override
  String get inviteFriendsCodeLabel => '邀请码';

  @override
  String get inviteFriendsCodeDescription => '这是注册会员时输入的邀请码。';

  @override
  String get inviteFriendsLinkLabel => '邀请链接';

  @override
  String get inviteFriendsLinkDescription => '可通过此链接注册会员。';

  @override
  String get inviteFriendsCodeCopied => '已复制邀请码。';

  @override
  String get inviteFriendsLinkCopied => '已复制邀请链接。';

  @override
  String get inviteFriendsShareAction => '分享给好友';

  @override
  String get inviteFriendsShareHint => '选择一个应用，将邀请发送给好友。';

  @override
  String get inviteFriendsShareTitle => 'StellaVia 好友邀请';

  @override
  String inviteFriendsShareMessage(String inviteCode, String inviteLink) {
    return '和我一起在 StellaVia 开启全新体验吧！\n\n邀请码：$inviteCode（使用 StellaVia App 注册时输入）\n注册链接：$inviteLink';
  }

  @override
  String get inviteFriendsShareUnavailable => '当前设备无法使用系统分享功能。';

  @override
  String get inviteFriendsLoadErrorTitle => '无法加载邀请信息';

  @override
  String get inviteFriendsLoadErrorDescription => '请检查网络连接后重试。';

  @override
  String get inviteFriendsForbiddenTitle => '无法使用好友邀请';

  @override
  String get inviteFriendsForbiddenDescription => '当前账户没有使用好友邀请功能的权限。';

  @override
  String get inviteFriendsReturnToSettings => '返回设置';

  @override
  String get inviteFriendsRequestErrorTitle => '无法显示邀请信息';

  @override
  String get inviteFriendsRequestErrorDescription => '邀请服务暂时不可用，请稍后重试。';

  @override
  String homeMemberGreeting(String name) {
    return '$name，你好';
  }

  @override
  String get homeMemberIntro => '在这里查看投资情况与宿主里程。';

  @override
  String get homeMemberHeroTitle => '让投资成为旅程。';

  @override
  String get homeMemberHeroBody => '用宿主里程，让下一次旅行更近一步。';

  @override
  String get homeQuickActionsTitle => '快捷入口';

  @override
  String get homeFindFunds => '寻找基金';

  @override
  String get homeFindHotels => '寻找酒店';

  @override
  String get homeHostMiles => '宿主里程';

  @override
  String get homeMembershipExample => '以下会员信息和数值为示例';

  @override
  String get homeViewReservations => '查看预订';

  @override
  String get homeViewHeldFunds => '查看持有基金';

  @override
  String get homeBookWithMiles => '使用宿主里程预约';

  @override
  String get homeGuestBenefitsTitle => '宿主优待';

  @override
  String get homeGuestBenefitsBody => '未来的安心，当下的乐趣。';

  @override
  String get bannerFeatures => '服务特色';

  @override
  String get featuresInvestmentKicker => 'Why STELLAVIA — Investment';

  @override
  String get featuresStayKicker => 'Why STELLAVIA — Hotel Stay';

  @override
  String get featuresFaqEyebrow => 'FAQ';

  @override
  String get featuresDetailTitle => 'STELLAVIA 服务特色';

  @override
  String get featuresFuture1Title => '每份1万日元起，\n成为酒店宿主';

  @override
  String get featuresFuture1Body => '每份1万日元起即可投资宿主基金。无需大额资金，也能从小额开始投资酒店。';

  @override
  String get featuresFuture2Title => '不必受日常买卖判断束缚，\n培育未来资产';

  @override
  String get featuresFuture2Body =>
      '预期收益率与运用期间在募集时明确告知，因此无需盯着行情判断买卖，可迈向中长期资产形成。';

  @override
  String get featuresFuture3Title => '手续费免费，\n亦可中途出售';

  @override
  String get featuresFuture3Body => '一边领取每月分红，一边可免费手续费中途出售。可随人生规划变化，灵活制定投资计划。';

  @override
  String get featuresFutureNote =>
      '※ 收益率与运用期间均为预估，不保证未来的运用成果。\n※ 受房地产市场等因素影响，损益可能波动。\n※ 每月分红仅限收入增益型适用基金。分配仅在基金产生利益时进行。\n※ 仅在找到买方时才能出售，不保证变现。\n※ 免费对象为我们公司收取的转让手续费。';

  @override
  String get featuresNow1Title => '持有投资，\n每月积累宿主里程';

  @override
  String get featuresNow1Body => '根据宿主基金的运用余额，每月获得可用于住宿的“宿主里程”。获取率与预约期限因等级而异。';

  @override
  String get featuresNow2Title => '使用宿主里程，\n预约酒店';

  @override
  String get featuresNow2Body => '使用积累的宿主里程预约 STELLAVIA 酒店。除了投资回报，也能在当下享受旅行体验。';

  @override
  String get featuresNow3Title => '入住预约的酒店，\n亲身体验';

  @override
  String get featuresNow3Body => '亲自入住所投资或预约的酒店，切身感受数字和照片无法传达的魅力。';

  @override
  String get featuresNowNote => '※ 宿主里程制度今后可能发生变更。\n※ 当前等级及里程获取率请在个人中心确认。';

  @override
  String get featuresFaqTitle => '常见问题';

  @override
  String get featuresFaqCta => '查看全部 FAQ';

  @override
  String get featuresFaq1Q => 'STELLAVIA 是什么样的服务？';

  @override
  String get featuresFaq1A =>
      '可从每份1万日元起投资酒店类宿主基金。除分配收益外，还可根据运用余额积累用于住宿的“宿主里程”，“宿主礼遇”是其最大特色。';

  @override
  String get featuresFaq2Q => '宿主注册（会员注册）收费吗？';

  @override
  String get featuresFaq2A => '宿主注册免费。';

  @override
  String get featuresFaq3Q => '最低可以投资多少？';

  @override
  String get featuresFaq3A => '每份1万日元起即可投资。';

  @override
  String get featuresFaq4Q => '如何积累宿主里程？';

  @override
  String get featuresFaq4A => '每月将全部基金的运用余额乘以对应宿主等级的获取率（月0.5～0.6%），即可获得宿主里程。';

  @override
  String get featuresFaq5Q => '如何使用宿主里程预约？';

  @override
  String get featuresFaq5A =>
      '请在个人中心的“可住宿酒店”中选择有空房的日期、人数和客房。扣除宿主里程后预约即告成立，并会立即收到确认邮件。';

  @override
  String get featuresReturnsFutureH => '追求投资回报';

  @override
  String get featuresReturnsFutureBody =>
      '投资预期年化 6〜10% 的宿主基金。\n无需盯着行情判断买卖，迈向中长期资产形成。';

  @override
  String get featuresReturnsFutureNote =>
      '※预期年化收益因募集的宿主基金而异，不保证未来运用成果。\n※受不动产市况等因素影响，损益可能发生变动。';

  @override
  String get featuresReturnsNowH => '用宿主里程开启旅程';

  @override
  String get featuresReturnsNowBody => '使用积累的宿主里程预订 STELLAVIA 酒店，在当下享受旅行体验。';

  @override
  String get benefitsStoriesEn => 'EARNING MILEAGE';

  @override
  String get benefitsStory1Label => 'STORY 01';

  @override
  String get benefitsStory1TagAmount => '投资额 10万日元';

  @override
  String get benefitsStoryTerm => '运用期间 12个月';

  @override
  String get benefitsStory1Step2Sub => '运用中';

  @override
  String get benefitsStory2Label => 'STORY 02';

  @override
  String get benefitsStory2TagAmount => '投资额 10万＋100万日元';

  @override
  String get benefitsStory2RankUp => 'RANK UP ↑';

  @override
  String get benefitsStepEndSub => '运用结束';

  @override
  String get benefitsResultRankLabel => '等级';

  @override
  String get benefitsAssetLabel => '运用资产';

  @override
  String get benefitsMilesUnit => '里程';

  @override
  String get benefitsFundA => '基金A';

  @override
  String get benefitsFundB => '基金B';

  @override
  String get benefitsSimEyebrow => 'SIMULATION';

  @override
  String get benefitsSimLead => '输入投资金额，即可估算可获得的分配收益与宿主里程。';

  @override
  String get benefitsStoriesJp => '宿主里程获取示例';

  @override
  String get benefitsStoriesLead => '投资方式不同，宿主里程与等级会如何变化？用两个例子说明。';

  @override
  String get benefitsStoriesNote => '※ 获得里程为参考值。等级与获取率随运用余额变化。';

  @override
  String get benefitsTotalMilesLabel => '累计获得里程';

  @override
  String get benefitsMonth1Full => '第1个月';

  @override
  String get benefitsMonth6Full => '第6个月';

  @override
  String get benefitsMonth12Full => '第12个月';

  @override
  String get benefitsMilesPerMonth => '里程／月';

  @override
  String get benefitsStory1Title => '从10万日元开始尝试';

  @override
  String get benefitsStory2Title => '追加投资，等级升级';

  @override
  String get benefitsStory1Step1Action => '投资10万日元';

  @override
  String get benefitsStory1Step2Action => '每月积累里程';

  @override
  String get benefitsStory1Step3Action => '10万日元＋运用收益';

  @override
  String get benefitsStory2Step2Action => '追加投资100万日元';

  @override
  String get benefitsStory2Step3Action => '110万日元＋运用收益';

  @override
  String get benefitsAfter12Months => 'AFTER 12 MONTHS';

  @override
  String get homeLearnService => '查看服务详情';

  @override
  String get homeSimulationTitle => '投资多少，可以住几晚？';

  @override
  String get homeRankTitle => '投资越多，旅程越广。';

  @override
  String get homeRankDetails => '了解等级制度';

  @override
  String get homeRegisterFree => '免费注册会员';

  @override
  String get homeFeaturePreparing => '准备中，敬请期待。';

  @override
  String get homeMilesUnavailable => '暂时无法获取里程余额。';

  @override
  String get homeMemberEyebrow => 'YADONUSHI MEMBER';

  @override
  String get homeGuestEyebrow => 'やどぬし';

  @override
  String get homeSimulationEyebrow => 'MILE SIMULATION';

  @override
  String get homeRankEyebrow => 'RANK';

  @override
  String get homeServiceTitle => '宿主礼遇';

  @override
  String get homeServiceAboutEyebrow => 'WHY STELLAVIA';

  @override
  String get homeServiceAboutTitle => '培养未来的安心，也让当下的人生更丰盛。';

  @override
  String get homeServiceVideoPending => '视频准备中';

  @override
  String get homeServiceAboutBody =>
      '无需为了未来而牺牲当下，在培育资产的同时，也享受与家人、伴侣及重要之人共度的此刻。投资宿主基金，除了获得投资回报，还可通过“宿主礼遇”积累可用于酒店住宿的“宿主里程”。这就是 STELLAVIA 提出的全新投资方式。';

  @override
  String get homeServiceBenefitsEyebrow => 'HOST BENEFITS';

  @override
  String get homeServiceBenefitsTitle => '通过宿主礼遇，开启旅程';

  @override
  String get homeServiceBenefitsBody =>
      '“宿主礼遇”是宿主专属权益，会根据宿主基金的运用余额每月积累“宿主里程”。使用积累的宿主里程预约 STELLAVIA 酒店，开启旅程。投资越持久，旅行的选择和自由度越高。这就是 STELLAVIA 提出的“宿主礼遇”。';

  @override
  String get homeServiceReturnsEyebrow => 'TWO RETURNS';

  @override
  String get homeServiceReturnsTitle => '一次投资，两种回报。';

  @override
  String get homeServiceFutureEyebrow => 'FUTURE';

  @override
  String get homeServiceFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get homeServiceFinancialTitle => '投资，培育未来';

  @override
  String get homeServiceFinancialBody =>
      '宿主基金每份 1 万日元起投。可按各基金的预期收益率和运作期限选择，实际收益不受保证。';

  @override
  String get homeServiceNowEyebrow => 'NOW';

  @override
  String get homeServiceExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get homeServiceExperienceTitle => '旅行丰盈当下';

  @override
  String get homeServiceExperienceBody =>
      '使用积累的宿主里程预约 STELLAVIA 酒店。除了投资回报，也能在当下享受旅行体验。';

  @override
  String get homeRankDetailTitle => '投资越多，旅行越广。';

  @override
  String get homeRankDetailBody =>
      '根据运用余额分为5个等级。等级越高，宿主里程获取率越高，可预约住宿的时间范围越长，里程有效期也会延长。持续投资，让旅行更加自由。';

  @override
  String get homeRankEligibilityNote =>
      '※页面显示的投资运用额为全部持有基金合计。等级判定与宿主里程发放，仅按《宿主里程服务规约》施行日（2026年12月1日）及之后开始募集的基金投资额计算（施行日前开始募集的基金不在对象内）。';

  @override
  String get homeRankDraftNotice =>
      '内部讨论用草案｜获取率尚未公开。制度及条款将在法规等确认后确定，数值和条件可能调整。';

  @override
  String get homeRankProvisionalLabel => '宿主等级（暂定）';

  @override
  String get homeRankInvestmentLabel => '运用余额';

  @override
  String get homeRankRegularRange => '不足50万日元';

  @override
  String get homeRankBronzeRange => '50万至不足200万日元';

  @override
  String get homeRankSilverRange => '200万至不足500万日元';

  @override
  String get homeRankGoldRange => '500万至不足1,000万日元';

  @override
  String get homeRankMasterRange => '1,000万日元及以上';

  @override
  String get homeRankRateLabel => '宿主里程获取率（每月）';

  @override
  String get homeRankValidityLabel => '宿主里程有效期';

  @override
  String get homeRankBookingLabel => '住宿预约';

  @override
  String get homeRankAdvanceLabel => '住宿预约时间（入住日）';

  @override
  String get homeRankRoomsLabel => '可同时保有的预约数量';

  @override
  String homeRankMonths(int count) {
    return '$count个月';
  }

  @override
  String homeRankAdvanceMonths(int count) {
    return '入住前$count个月起';
  }

  @override
  String homeRankRooms(int count) {
    return '最多$count间';
  }

  @override
  String get homeServiceStartEyebrow => 'HOW TO START';

  @override
  String get homeServiceStartTitle => 'STELLAVIA 入门方式';

  @override
  String get homeServiceStep1Title => '免费注册成为宿主';

  @override
  String get homeServiceStep1Body => '只需一部手机，随时随地即可轻松完成会员（宿主）注册。';

  @override
  String get homeServiceStep2Title => '选择宿主基金';

  @override
  String get homeServiceStep2Body => '确认预估收益率与运用期间后，选择要投资的宿主基金。';

  @override
  String get homeServiceStep3Title => '积累宿主里程';

  @override
  String get homeServiceStep3Body => '根据运用余额及对应等级，每月积累宿主里程。';

  @override
  String get homeServiceStep4Title => '入住酒店';

  @override
  String get homeServiceStep4Body => '使用积累的宿主里程，预订 STELLAVIA 酒店。';

  @override
  String get homeServiceMemberNote => '已成为正式会员的用户可直接选择基金。';

  @override
  String get hotelHomeTitle => '酒店';

  @override
  String get hotelHomeDatesGuests => '入住日期・人数';

  @override
  String get hotelHomeArea => '区域';

  @override
  String hotelHomeResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '有空房的酒店　$countString家';
  }

  @override
  String get hotelMilesEntryDescription => '根据等级和余额预约适用酒店';

  @override
  String get hotelMilesTitle => '使用宿主里程入住';

  @override
  String get hotelMilesDescription => '查看会员等级适用的酒店和日期。';

  @override
  String get hotelMilesPreview => '设计预览 · 当前为示例数据，暂不可预约。';

  @override
  String get hotelMilesRooms => '还可预约的房间数';

  @override
  String hotelMilesRoomValue(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 间';
  }

  @override
  String get hotelMilesAdvanceNotice => 'BRONZE会员可从入住日期前3个月开始预约，无法选择期间以外的日期。';

  @override
  String get hotelMilesEligibleHotels => '适用酒店';

  @override
  String hotelMilesEligibility(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '适用宿主里程 · 每晚需 $countString 里程';
  }

  @override
  String get hotelMilesSelectHotel => '选择这家酒店';

  @override
  String hotelMilesPerNight(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 里程/晚';
  }

  @override
  String get hotelMilesChoose => '选择酒店和日期';

  @override
  String get hotelMilesSampleName => '白马 MIZUHO';

  @override
  String get hotelMilesSampleLocation => '白马・长野';

  @override
  String get homeDataLoadError => '数据更新失败。';

  @override
  String homeMilesBalanceLabel(String balance) {
    return '可用宿主里程：$balance';
  }

  @override
  String homeRankRangeBetween(String minimum, String maximum) {
    return '$minimum ～ $maximum';
  }

  @override
  String homeRankRangeFrom(String minimum) {
    return '$minimum及以上';
  }

  @override
  String get homeRankLabel => '宿主等级';

  @override
  String get homeRankRulesEmpty => '无法获取等级信息。';

  @override
  String get simResultTitle => '试算结果';

  @override
  String get simHotelPriceNote =>
      '※ 所示里程为未来一年内可预订日期中的最低参考值，实际所需里程因入住日期、房型及空房情况而异。';

  @override
  String get simResultEyebrow => 'RESULT';

  @override
  String get simReadyToRun => '输入条件后点击\n「开始试算」\n即可查看分红与宿主优待预估。';

  @override
  String get simConditionsChanged => '条件已变更，请重新试算。';

  @override
  String get simRunAction => '试算';

  @override
  String get simPointsHotelsTitle => '当前里程可入住的酒店';

  @override
  String get simPointsHotelsEmpty => '当前里程暂无可入住酒店';

  @override
  String simPointsHotelStay(String points, int nights) {
    return '每晚 $points 里程起 · 约 $nights 晚';
  }

  @override
  String get simFundTermsUnavailable => '暂时无法获取该基金的试算条件。';

  @override
  String get simTitle => '模拟试算';

  @override
  String get simInvestment => '投资金额';

  @override
  String get simTenThousandYen => '万日元';

  @override
  String get simAmountMinimum => '1万日元（1份）';

  @override
  String get simAmountMaximum => '5,000万日元';

  @override
  String get simAnnualRate => '预期年化收益率';

  @override
  String get simTerm => '运营期限';

  @override
  String get simMonthsUnit => '个月';

  @override
  String get simDividendType => '分红类型';

  @override
  String get simIncome => '收益型';

  @override
  String get simCapital => '资本型';

  @override
  String get simMonthlyPayment => '每月分红';

  @override
  String get simMaturityPayment => '到期一次性';

  @override
  String get simMonthlyDividend => '每月分红';

  @override
  String get simTermDividend => '分红（到期一次性）';

  @override
  String get simTotalReceived => '合计领取额';

  @override
  String get simEarnedMiles => '累计获得里程';

  @override
  String simMiles(String value) {
    return '$value 里程';
  }

  @override
  String get simEstimateNote =>
      '※ 收益率与运用期间均为预估，不保证未来的运用成果。\n※ 宿主里程制度今后可能发生变更。\n※ 本模拟结果仅为概算。住宿所需里程按当前标准估算，并会因酒店及季节而异。\n※ 显示的等级及可获得里程为首次投资时的参考。当前等级及获取率请在个人中心确认。';

  @override
  String get simRegister => '免费注册会员并开始';

  @override
  String get simTotalDividend => '累计分红';

  @override
  String get simFinancialTitle => '分红';

  @override
  String get simExperienceTitle => '宿主优待';

  @override
  String get simRank => '等级';

  @override
  String get simMonthlyRateLabel => '月次';

  @override
  String get simMonthlyMiles => '每月获得里程';

  @override
  String get simTiming => '领取时机';

  @override
  String simTimingIncome(int months) {
    return '每月领取＋本金于$months个月后偿还';
  }

  @override
  String simTimingCapital(int months) {
    return '全部于$months个月后（本金＋分红）';
  }

  @override
  String get simFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get simExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get hotelMilesLogin => '登录查看宿主优待';

  @override
  String get hotelMilesBookingPending => '可查看酒店列表，宿主里程预约流程准备中。';

  @override
  String get hotelMilesDateIneligible => '所选日期不适用宿主里程';

  @override
  String get hotelMilesDateEligible => '所选日期适用宿主里程';

  @override
  String get hotelMilesRequiredUnknown => '所需里程：—';

  @override
  String hotelMilesAdvanceMonths(int months) {
    return '当前等级可提前$months个月预约入住。';
  }

  @override
  String get hotelMilesLoadMore => '加载更多';

  @override
  String get myPageChartAssets => '资产';

  @override
  String get myPageChartAvailable => '可用余额';

  @override
  String get myPageChartCashHint => '可用于入出金与投资的待机资金';

  @override
  String get hostManageDividendYenUnit => '（单位：日元）';

  @override
  String get myPageChartDividendUnit => '（单位：千日元）';

  @override
  String get myPageChartMilesBalance => '宿主里程余额';

  @override
  String get myPageMilesHistoryUnit => 'mile';

  @override
  String get manageTierRoomsHint => '※可同时预约的房间上限。退房后额度会恢复。';

  @override
  String manageMilesPrevMonth(String ym) {
    return '$ym（上月）';
  }

  @override
  String manageMilesThisMonth(String ym) {
    return '$ym（本月）';
  }

  @override
  String manageMilesNextMonth(String ym) {
    return '$ym（下月）';
  }

  @override
  String get manageMilesEarnedDone => '宿主里程（已获得）';

  @override
  String get manageMilesEarnedPlan => '宿主里程（预计获得）';

  @override
  String get manageMilesCumulative => '累计获得宿主里程';

  @override
  String get manageTierCumulativeMiles => '累计获得里程';

  @override
  String get myPageMilesHistoryLink => '里程明细';

  @override
  String get myPageMilesHistoryTitle => '宿主里程明细';

  @override
  String myPageMilesHistoryCount(int count) {
    return '最近$count条';
  }

  @override
  String get myPageMilesHistoryEmpty => '暂无里程明细';

  @override
  String get myPageMilesHistoryError => '里程明细加载失败';

  @override
  String get myPageMilesHistoryFirstInvestEarn => '首次基金活动';

  @override
  String get myPageMilesHistoryFirstIdentifyEarn => '投资人注册活动';

  @override
  String get myPageMilesHistoryRefund => '返还';

  @override
  String get myPageMilesHistoryEarn => '获得';

  @override
  String get myPageMilesHistoryUse => '利用';

  @override
  String get myPageMilesHistoryExpired => '过期';

  @override
  String get myPageMilesHistoryOther => '其他';

  @override
  String get hostMilesNoExpiry => '无期限';

  @override
  String myPageMilesHistoryExpiryDate(String date) {
    return '过期时间：$date';
  }

  @override
  String get myPageMilesHistoryNext => '下一页';

  @override
  String get myPageMilesHistoryPrev => '上一页';

  @override
  String get hostManageFundExpectDisclaimer => '*不保证将来的偿还与分红。';

  @override
  String get hostManageFundExpectPrincipalUnit => '(单位: 万日元)';

  @override
  String get hostManageResidencyUnknown => '暂时无法确认居住者身份，无法显示入金账户。';

  @override
  String get hostManageOverseasBankEmpty => '该基金暂无海外入金账户。';

  @override
  String get hostManageFundBankEmpty => '暂无收款账户资料';

  @override
  String get hostManageBankFee => '※汇款手续费由客户承担。请注意汇款金额，避免扣除手续费后入金不足。';

  @override
  String get hostManageFundTabApplying => '应募中';

  @override
  String get hostManageFundTabPending => '入金前';

  @override
  String get hostManageFundTabBeforeOperation => '运用前';

  @override
  String get hostManageFundEmptyBeforeOperation => '暂无运用前的基金';

  @override
  String get hostManageFundTabRunning => '运用中';

  @override
  String get hostManageFundTabRedeem => '偿还・分红预定';

  @override
  String get hostManageFundTabDividend => '分红实绩';

  @override
  String get hostManageFundEmptyHint => '您可以在宿主基金列表中选择感兴趣的基金并申请。';

  @override
  String get hostManageFundPendingHint => '申请后待入金的基金将在这里显示。';

  @override
  String get hostManageFundWithdraw => '撤回申请';

  @override
  String get hostManageFundOperatingUnits => '运用口数';

  @override
  String get hostManageFundDistribution => '分配明细';

  @override
  String get hostManageFundEmptyApplying => '暂无应募中的基金';

  @override
  String get hostManageFundEmptyPending => '暂无待入金的基金';

  @override
  String get hostManageFundEmptyRunning => '暂无运用中的基金';

  @override
  String get hostManageFundEmptyDividend => '暂无分红实绩';

  @override
  String get hostManageFundExpectTotal => '合计';

  @override
  String get hostManageFundExpectPrincipal => '预定偿还额';

  @override
  String get hostManageFundExpectBenefit => '预定分红额';

  @override
  String get hostManageFundThisMonth => '本月';

  @override
  String get hostManageFundNextMonth => '下月';

  @override
  String get hostManageFundBankAccount => '汇款账户';

  @override
  String get hostManageFundBankConfirm => '确认汇款账户';

  @override
  String get hostManageFundDepositDue => '入金期限';

  @override
  String get hostManageFundDividendDate => '日期';

  @override
  String get hostManageFundDividendAmount => '分红额';

  @override
  String get hostManageFundDividendReceived => '入金额';

  @override
  String get hostManageFundDividendReceivedHint => '为分红额扣除源泉征收税额后的金额。';

  @override
  String get hostManageFundYieldFloating => '浮动收益';

  @override
  String hostManageFundYieldFixedFloating(String pct) {
    return '$pct% ＋ 浮动收益';
  }

  @override
  String get hostManageFundMonthUnit => '个月';

  @override
  String get hostManageFundApplyAmount => '应募额';

  @override
  String get hostManageFundApplyUnits => '应募口数';

  @override
  String get hostManageFundExpectRange1y => '未来1年间';

  @override
  String get hostManageFundExpectRange3y => '未来3年间';

  @override
  String get hostManageFundExpectRange5y => '未来5年间';

  @override
  String get hostManageFundName => 'ファンド名';

  @override
  String get hostManageFundYield => '预期收益率';

  @override
  String get hostManageFundPeriod => '运用期间';

  @override
  String get hostManageGoFundList => '查看基金列表';

  @override
  String get myPageChartOperating => '运用余额';

  @override
  String get myPageChartDividends => '累计分红';

  @override
  String get myPageChartMiles => '宿主里程';

  @override
  String get myPageChartMileUnit => 'mile';

  @override
  String get myPageChartYenUnit => '日元';

  @override
  String get myPageChartRange => '时间范围';

  @override
  String myPageChartYears(int years) {
    return '近$years年';
  }

  @override
  String get myPageChartLoadFailed => '数据加载失败';

  @override
  String get myPageChartEmpty => '此期间暂无数据';

  @override
  String get myPageRankAbout => '关于等级';

  @override
  String get myPageMembershipMonthlyRate => '每月里程获得率';

  @override
  String get myPageRankAumNote => '（不含2026年11月及以前的出资）';

  @override
  String get myPageRankRate => '里程获得率';

  @override
  String get myPageRankMax => '已达到最高等级';

  @override
  String get myPageNextRankTitle => '距离下一等级';

  @override
  String get myPageNextRankBalance => '还需投资余额';

  @override
  String get myPageAssetMenu => '资产与投资管理';

  @override
  String get myPageSupportMenu => '会员信息与支持';

  @override
  String get myPageAccountSettings => '账户、银行卡与安全设置';

  @override
  String get myPageFaqContact => '常见问题与咨询';

  @override
  String get myPageIdentityDone => '身份已验证';

  @override
  String get myPageIdentityIncomplete => '身份验证未完成';

  @override
  String get myPageRankGap => '距离下一等级还需运用余额';

  @override
  String get myPageRankRoomUnit => '间';

  @override
  String get myPageRankBooked => '预约中';

  @override
  String get myPageRankExpiring => '即将失效';

  @override
  String get myPageRankExpiryTitle => '宿主里程到期明细';

  @override
  String get myPageRankExpiryEmpty => '暂无即将到期的宿主里程。';

  @override
  String get mainTabBookings => '住宿管理';

  @override
  String myPageAssetGreeting(String name) {
    return '$name的资产状况';
  }

  @override
  String get myPageAssetHelper => '一览总资产与宿主里程。';

  @override
  String get myPageHideAmounts => '隐藏金额';

  @override
  String get myPageShowAmounts => '显示金额';

  @override
  String get hotelManagementUnpaidOrders => '待支付的预约';

  @override
  String get hotelManagementNoUnpaidOrders => '暂无待支付的预约';

  @override
  String get hotelManagementConcurrent => '里程同时预约';

  @override
  String hotelManagementRoomQuota(String used, String max) {
    return '$used / $max 间';
  }

  @override
  String get hotelManagementCapacity => '同时预约持有数';

  @override
  String get hotelManagementCapacityHint => '当前等级可预约的上限';

  @override
  String get hotelManagementNextTrip => '预约下一次旅行';

  @override
  String get hotelManagementNextTripHint => '寻找可使用宿主里程的酒店';

  @override
  String get hotelManagementLoadFailed => '无法获取预约室数';

  @override
  String get hotelDetailMilesQuoteAfterSelection => '选房后计算总里程';

  @override
  String get hotelDetailDecreaseRoom => '减少客房';

  @override
  String get hotelDetailIncreaseRoom => '增加客房';

  @override
  String get hotelDetailSelection => '已选';

  @override
  String get hotelDetailRequiredMiles => '所需总里程';

  @override
  String get hotelDetailStayTotal => '住宿总价';

  @override
  String get hotelDetailEstimatedMiles => '预约后预计剩余里程';

  @override
  String get hotelDetailEstimatedRooms => '预约后预计可预约室数';

  @override
  String hotelRoomExtraGuests(int count) {
    return '额外 $count 人';
  }

  @override
  String hotelRoomExtraGuestsMiles(int count, String miles) {
    return '额外 $count 人，+$miles 里程';
  }

  @override
  String get hotelDetailNoVacancy => '已满房';

  @override
  String get hotelDetailRoomAllowanceUsed => '可订房间额度已用完';

  @override
  String hotelDetailMilesShortfall(String amount) {
    return '再选一间还差 $amount 里程。';
  }

  @override
  String get hotelDetailEstimateNotice => '此处为预估，实际里程与室数将在预约确认时更新。';

  @override
  String get hotelBookWithoutMiles => '不使用里程预订';

  @override
  String get hotelAcceptCancellationPolicy => '我同意取消政策';

  @override
  String get hotelCancellationPolicyUnavailable => '暂时无法获取取消政策。';

  @override
  String get hotelDetailMilesInsufficient => '宿主里程不足。';

  @override
  String get hotelDetailRoomsInsufficient => '超出可预约室数。';

  @override
  String get hotelDetailMilesUnavailable => '无法获取当前条件的里程报价。';

  @override
  String get hotelDetailMilesPending => '里程预约流程准备中';

  @override
  String get hotelDetailProceed => '继续预约';

  @override
  String get hotelDetailRoomsHeading => 'ROOMS';

  @override
  String get hotelSortNone => '不选择';

  @override
  String hotelMilesReferenceStayFrom(String count) {
    return '$count 里程起';
  }

  @override
  String hotelMilesReferenceStay(String count) {
    return '$count 里程';
  }

  @override
  String get hotelQuoteAssigning => '正在分配入住人数…';

  @override
  String get hotelQuoteCalculating => '正在计算合计里程…';

  @override
  String get hotelQuoteFailed => '里程报价获取失败，请重试。';

  @override
  String get myPageShortcutSummary => '资产概览';

  @override
  String get myPageShortcutFunds => '宿主基金管理';

  @override
  String get myPageShortcutMiles => '宿主里程管理';

  @override
  String get myPageShortcutDocuments => '各类文件';

  @override
  String get secondaryMarketManage => '买卖管理';

  @override
  String get secondaryMarketPurchases => '我的购买';

  @override
  String get secondaryMarketSales => '我的出售';

  @override
  String get secondaryMarketApplicationDetail => '购买申请详情';

  @override
  String get secondaryMarketApplications => '购买申请';

  @override
  String get secondaryMarketNoApplications => '暂无购买申请';

  @override
  String get secondaryMarketLoadMore => '加载更多';

  @override
  String get secondaryMarketRefresh => '刷新状态';

  @override
  String get secondaryMarketStateSubmitted => '待审核';

  @override
  String get secondaryMarketStateRejected => '已驳回';

  @override
  String get secondaryMarketStatePayment => '待财务确认到账';

  @override
  String get secondaryMarketStateCompleted => '购买成功';

  @override
  String get secondaryMarketStateExpired => '已失效';

  @override
  String get secondaryMarketStateWithdrawn => '已撤回';

  @override
  String get secondaryMarketStateUnknown => '状态待确认';

  @override
  String get secondaryMarketListingValid => '出售中';

  @override
  String get secondaryMarketListingInvalid => '挂单已失效';

  @override
  String get secondaryMarketContract => '电子契约';

  @override
  String get secondaryMarketContractUnsigned => '未签署';

  @override
  String get secondaryMarketContractSigned => '已签署';

  @override
  String get secondaryMarketContractPending => '未生效';

  @override
  String get secondaryMarketContractEffective => '已生效';

  @override
  String get secondaryContractCompleted => '已完成';

  @override
  String get secondaryContractDeclined => '已放弃';

  @override
  String get secondaryContractTodoCount => '待处理';

  @override
  String get secondaryContractEmailMissing => '请确认注册邮箱。';

  @override
  String get secondaryContractEmailSent => '已受理契约邮件发送请求。';

  @override
  String get secondaryContractProcedure => '签约流程';

  @override
  String get secondaryBuyerContractReview => '电子契约确认中';

  @override
  String get secondaryMarketContractTodo => '待您签约';

  @override
  String get secondaryMarketAwaitingSignature => '待签约';

  @override
  String get secondaryMarketViewContract => '查看电子契约';

  @override
  String get secondaryMarketSign => '去签约';

  @override
  String get secondaryContractProgress => '办理进度';

  @override
  String get secondaryMarketSignatureHint => '请在框内签名';

  @override
  String get secondaryMarketClearSignature => '重写';

  @override
  String get secondaryMarketConfirmSignature => '确认签署';

  @override
  String get secondaryMarketSignatureFailed => '签署失败，请返回刷新后重试。';

  @override
  String get secondaryMarketSignPending => '签约操作暂不可用，请联系客服。';

  @override
  String get secondaryMarketPaymentPending => '请等待入金指引，最终到账状态以财务确认为准。';

  @override
  String get secondaryPurchaseBreakdown => '申请明细';

  @override
  String get secondaryApprovedUnits => '审核通过口数';

  @override
  String get secondaryApprovedAmount => '审核通过金额';

  @override
  String get secondaryApprovedAt => '审核时间';

  @override
  String get secondaryPaymentReceivedAt => '到账时间';

  @override
  String get secondaryListingDetail => '挂单详情';

  @override
  String get secondaryListedAt => '出品时间';

  @override
  String get secondaryListingNumber => '挂单编号';

  @override
  String get secondaryMarketProcessId => '申请编号';

  @override
  String get secondaryMarketContractId => '契约编号';

  @override
  String get secondaryMarketCancelListing => '撤销挂单';

  @override
  String get secondaryMarketCancelApplication => '撤回申请';

  @override
  String get secondaryMarketSubmittedNotice => '购买申请已提交，请在买卖管理中查看审核、签约及入金状态。';

  @override
  String get secondaryMarketSellUnavailable => '此笔持仓当前不可出售，请刷新后重试。';

  @override
  String myPageResaleMaxUnitsNotice(int count) {
    return '最多可出售 $count 口';
  }

  @override
  String get secondaryMarketActiveSalesTitle => '出售中挂单';

  @override
  String get secondaryMarketActiveSalesEntry => '查看出售中挂单';

  @override
  String get secondaryMarketActiveSalesEmpty => '这笔购买记录暂无出售中挂单';

  @override
  String get hotelExtraGuestMilesTitle => '额外入住人员参考里程';

  @override
  String get hotelExtraGuestMilesNotice => '按房型显示全部房间、整个住宿期间的参考里程；总里程以报价结果为准。';

  @override
  String get tradeTabSell => '卖出基金';

  @override
  String get tradeTabBuy => '买入基金';

  @override
  String get tradeTabHistory => '买卖记录';

  @override
  String get tradeSubSell => '卖出';

  @override
  String get tradeSubBuy => '认购';

  @override
  String get tradeInvestAmount => '运用投资额';

  @override
  String get tradeSellApply => '卖出申请';

  @override
  String get tradeEmptySell => '暂无可卖出的基金';

  @override
  String get tradeNewOfferings => '新规募集';

  @override
  String get tradeMemberTransfers => '会员间转让';

  @override
  String get tradeAvailableApplyUnits => '可申购口数';

  @override
  String get tradeEmptyBuy => '暂无可买入的基金';

  @override
  String get tradeEmptyHistorySell => '暂无卖出申请';

  @override
  String get tradeEmptyHistoryBuy => '暂无认购申请';

  @override
  String get investorTypeTitle => '选择投资者类型';

  @override
  String get personalInvestor => '个人投资者';

  @override
  String get corporateInvestor => '法人投资者';

  @override
  String get personalInvestorNote => '以本人名义申请。';

  @override
  String get corporateInvestorNote => '以法人名义申请。';

  @override
  String get corporateVerificationTitle => '法人认证';

  @override
  String get corporateStatusTitle => '当前申请状态';

  @override
  String get corporatePrepareTitle => '需要准备的资料';

  @override
  String get corporateProcessNote =>
      '提交法人资料和文件后，请按指引邮寄原件。收到公司寄送的信件并完成最终确认后，法人认证才完成。';

  @override
  String get corporatePrepareBody =>
      '请准备登记事项证明书、代表者身份证件和法人名义的日本国内银行账户。委托他人办理时，还需要委任状和受任者身份证件。';

  @override
  String get corporateRefresh => '刷新状态';

  @override
  String corporateStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'DRAFT': '未提交',
      'SUBMITTED': '已提交',
      'CUSTOMER_MAILED': '原件已寄出',
      'APPROVED': '资料审核通过',
      'ADMIN_MAILED': '公司已寄出',
      'MAILED': '公司已寄出',
      'RECEIVED': '已收件，等待最终确认',
      'CONFIRMED': '认证完成',
      'REJECTED': '已退回',
      'EXPIRED': '已过期',
      'other': '状态暂不可用',
    });
    return '$_temp0';
  }

  @override
  String get corpFormCompany => '法人信息';

  @override
  String get corpFormRep => '代表者信息';

  @override
  String get corpFormHandler => '交易办理人';

  @override
  String get corpFormStart => '开始填写';

  @override
  String get corpFormResume => '继续填写';

  @override
  String get corpFormReview => '核对已填内容';

  @override
  String get corpFormReviewTitle => '核对资料与申请';

  @override
  String get corpLoginEmail => '登录邮箱';

  @override
  String get corpFormBusinessName => '法人名称';

  @override
  String get corpFormBusinessKana => '法人名称（片假名）';

  @override
  String get corpFormForm => '法人类型';

  @override
  String get corpFormNumber => '法人编号';

  @override
  String get corpPostalReentryMessage => '请核对邮编后重新输入。';

  @override
  String get corpPostalReenter => '重新输入';

  @override
  String get corpFormPostal => '邮政编码';

  @override
  String get corpFormOffice => '总公司所在地';

  @override
  String get corpFormFounded => '成立日期';

  @override
  String get corpFormPhone => '电话号码';

  @override
  String get corpFormBusiness => '业务内容';

  @override
  String get corpFormPurpose => '交易目的';

  @override
  String get corpFormOtherPurpose => '具体交易目的';

  @override
  String get corpFormName => '姓名';

  @override
  String get corpFormKana => '姓名（片假名）';

  @override
  String get corpFormRole => '职务';

  @override
  String get corpFormAddress => '现住址';

  @override
  String get corpFormBirth => '出生日期';

  @override
  String get corpFormEmail => '邮箱';

  @override
  String get corpFormDepartment => '部门及职务';

  @override
  String get corpFormSelf => '代表者本人';

  @override
  String get corpFormDelegate => '受任者';

  @override
  String get corpFormRequired => '必填';

  @override
  String get corpFormMissing => '请填写或选择。';

  @override
  String get corpFormInvalidKana => '请输入全角片假名。';

  @override
  String get corpFormInvalidNumber => '请输入13位数字。';

  @override
  String get corpFormInvalidPostal => '请输入7位邮编。';

  @override
  String get corpFormInvalidDate => '请按 YYYY-MM-DD 输入有效日期。';

  @override
  String get corpFormInvalidEmail => '请输入有效邮箱。';

  @override
  String get corpFormSurplus => '运用闲置资金';

  @override
  String get corpFormAsset => '资产管理';

  @override
  String get corpFormOther => '其他';

  @override
  String get corpFormMember => '会员注册';

  @override
  String get corpFormStep => '步骤';

  @override
  String get corpFormRepHint => '请填写登记的代表者资料。';

  @override
  String get corpFormCompanyHint => '请填写法人登记信息。';

  @override
  String get corpFormHandlerHint => '请选择办理人。';

  @override
  String get corpFormSelfHint => '使用已填写的代表者资料。';

  @override
  String get corpFormDelegateHint => '由获得授权的受任者办理。';

  @override
  String get corpOwnerTitle => '实质支配者';

  @override
  String get corpOwnerHint => '请填写实际控制法人的人员情况。';

  @override
  String get corpOwnerDefinition => '包括持有超过25%出资或表决权，或以其他方式实际控制法人的人员。';

  @override
  String get corpOwnerYes => '有实质支配者';

  @override
  String get corpOwnerNo => '没有实质支配者';

  @override
  String get corpOwnerUnknown => '不清楚';

  @override
  String get corpOwnerMinimum => '请至少添加一名实质支配者。';

  @override
  String get corpOwnerList => '已添加人员';

  @override
  String get corpOwnerAdd => '添加实质支配者';

  @override
  String get corpOwnerEdit => '编辑实质支配者';

  @override
  String get corpOwnerDelete => '删除';

  @override
  String get corpOwnerDeletePrompt => '删除此人吗？';

  @override
  String get corpOwnerCountry => '国籍／居住国';

  @override
  String get corpOwnerControl => '控制方式';

  @override
  String get corpOwnerOwnership => '出资或表决权超过25%';

  @override
  String get corpOwnerInfluence => '其他实质控制';

  @override
  String get corpOwnerPercentage => '持有比例';

  @override
  String get corpOwnerSave => '保存修改';

  @override
  String get corpOwnerConfirmAdd => '确认添加';

  @override
  String get corpBankTitle => '出金账户';

  @override
  String get corpBankHint => '仅首次申请时登记。';

  @override
  String get corpBankDomesticError => '请输入日本国内金融机构名称。';

  @override
  String get corpBankUnknownBranch => '请核对该银行的支店名称和支店编号。';

  @override
  String get corpBankHolderMismatch => '账户名义（片假名）必须与法人名片假名一致。';

  @override
  String get corpBankNoticeTitle => '法人名义的日本国内账户';

  @override
  String get corpBankNotice => '请准确填写以法人名义开立的日本国内银行账户。';

  @override
  String get corpBankOtherHint => '选择其他银行可手动输入银行名称。';

  @override
  String get corpBankManual => '其他银行名称';

  @override
  String get corpBankSavings => '储蓄';

  @override
  String get corpBankBranchError => '请输入3位半角数字支店代码。';

  @override
  String get corpBankNumberError => '请输入7位半角数字账号。';

  @override
  String get corpDocsTitle => '必要材料';

  @override
  String get corpDocsCompany => '法人材料';

  @override
  String get corpDocsIdentity => '身份证明材料';

  @override
  String get corpDocsHint => '请提供清晰可读的文件，每份不超过 10 MB。';

  @override
  String get corpDocsRegistry => '法人登记事项证明书';

  @override
  String get corpDocsSeal => '法人印鉴证明书';

  @override
  String get corpDocsDelegation => '委任状';

  @override
  String get corpDocsEvidence => '实际控制人证明材料';

  @override
  String get corpDocsFront => '正面';

  @override
  String get corpDocsBack => '背面';

  @override
  String get corpDocsType => '证件类型';

  @override
  String get corpDocsPickFromFiles => '从文件中选择';

  @override
  String get corpDocsSelect => '＋ 选择文件';

  @override
  String get corpDocsReplace => '更换';

  @override
  String get corpDocsUploading => '上传中…';

  @override
  String get corpDocsFailed => '上传失败，请重试或更换文件。';

  @override
  String get corpDocsInvalid => '请检查文件格式和大小，不能选择空文件。';

  @override
  String get corpDocsMail => '请上传签发未满六个月的登记事项证明书，并在申请后邮寄原件。';

  @override
  String get corpDocsSides => '驾驶证和在留卡需要正反面，个人编号卡仅需正面。';

  @override
  String get corpDocsDiscard => '取消本次选择';

  @override
  String get corpReviewHint => '请核对以下资料后提交申请。';

  @override
  String get corpReviewTerms => '必填声明';

  @override
  String get corpReviewAnti => '本法人及相关人员不属于反社会势力。';

  @override
  String get corpReviewAntiBody => '我已核实法人及相关人员的情况，并作此声明。';

  @override
  String get corpReviewMail => '我已确认邮寄手续。';

  @override
  String get corpReviewMailBody => '我会寄送所需原件并签收寄来的文件。';

  @override
  String get corpReviewSubmit => '同意并申请';

  @override
  String get corpReviewEdit => '修改申请资料';

  @override
  String get corpReviewMissing => '未附上';

  @override
  String get corpReviewFailed => '申请未被接受，请核对填写内容。';

  @override
  String get corpCorrectionPending =>
      '暂时无法确认本次修正是否已受理。已填写的资料保留在当前页面，请稍后重新查询受理状态。';

  @override
  String get corpReviewUnknown => '暂时无法确认提交结果，请先查看申请状态。';

  @override
  String get corpReviewCheck => '查看受理状态';

  @override
  String get corpReviewAccepted => '法人认证申请已受理。';

  @override
  String get corpReviewUnconfirmed => '尚未查到已受理的申请，请重新核对资料和声明。';

  @override
  String get corpProgressSuccess => '申请已受理';

  @override
  String get corpProgressSuccessBody => '法人认证申请已提交。';

  @override
  String get corpProgressNext => '请确认后续步骤';

  @override
  String get corpMailDestinationTitle => '邮寄地址';

  @override
  String get corpMailRepresentativeOriginal => '请寄送登记事项证明书（誊本）原件。';

  @override
  String get corpMailDelegateOriginals => '请一并寄送登记事项证明书（誊本）原件和已填写并盖章的委任状原件。';

  @override
  String get corpProgressMailHint =>
      '请寄送登记事项证明书（誊本）原件。由受任者办理时，请一并寄送已填写并盖章的委任状原件。';

  @override
  String get corpMailDestination =>
      '〒543-0061\n大阪府大阪市天王寺区伶人町2-31\nStella Asset株式会社\n「StellaVia」事務局 宛';

  @override
  String get corpProgressApplicant => '申请法人';

  @override
  String get corpProgressTrading => '何时可以开始交易';

  @override
  String get corpProgressTradingHint => '完成书面审核、签收和最终确认后，即可申请投资。';

  @override
  String get corpProgressOpen => '查看申请进度';

  @override
  String get corpBackHome => '返回首页';

  @override
  String get corpProgressMyPage => '返回我的页面';

  @override
  String get corpProgressTitle => '法人认证申请进度';

  @override
  String get corpProgressCorrection => '申请资料需要修改';

  @override
  String get corpProgressOriginal => '邮寄原件';

  @override
  String get corpProgressReview => '资料审核';

  @override
  String get corpProgressCompanyMail => '公司寄出文件';

  @override
  String get corpProgressReceipt => '签收文件';

  @override
  String get corpProgressFinal => '最终确认';

  @override
  String get corpProgressSubmitted => '申请已提交';

  @override
  String get corpProgressAction => '需要您处理';

  @override
  String get corpProgressReviewing => '资料审核中，请等待审核结果。';

  @override
  String get corpProgressReceiptHint => '收到公司寄出的文件后，请确认签收。';

  @override
  String get corpProgressLatest => '最新通知';

  @override
  String get corpProgressSendOriginal => '请邮寄原件';

  @override
  String get corpProgressCheckReceipt => '已收到邮寄文件吗？';

  @override
  String get corpMailSent => '原件已寄出';

  @override
  String get corpMailReceived => '我已收到文件';

  @override
  String get corpMailDetails => '请说明寄件情况。';

  @override
  String get corpMailAfterSend => '请在寄出后通知我们';

  @override
  String get corpMailOriginals => '请确认已寄出登记事项证明书原件。如提交过委任状，也请确认已寄出其原件。';

  @override
  String get corpMailMessage => '寄件说明';

  @override
  String get corpMailHint => '请填写寄件日期、寄送方式或追踪号码。没有追踪号码也可填写寄件情况。';

  @override
  String get corpMailAfter => '发送后';

  @override
  String get corpMailAfterBody => '将返回申请进度页并显示最新状态。';

  @override
  String get corpMailSubmit => '确认寄出并通知';

  @override
  String get corpMailConfirmTitle => '确认签收';

  @override
  String get corpMailQuestion => '您已收到我们寄出的文件吗？';

  @override
  String get corpMailConfirmAfter => '请在签收后操作';

  @override
  String get corpMailConfirmBody => '请确认已收到文件，再点击下方按钮。';

  @override
  String get corpMailNote => '备注（选填）';

  @override
  String get corpMailNoteHint => '如有需要请填写备注';

  @override
  String get corpMailFinalCheck => '确认签收后，我们将进行最终审核。';

  @override
  String get corpMailConfirm => '确认已签收';

  @override
  String get corpMailNotYet => '尚未收到';

  @override
  String get corpMailUnavailable => '当前无法执行此操作，请查看申请进度。';

  @override
  String get corpMailUnknown => '暂时无法确认发送结果，请查看最新申请进度。';

  @override
  String get corpDetailView => '查看申请内容';

  @override
  String get corpDetailTitle => '法人会员资料';

  @override
  String get corpDetailInfo => '可查看已提交的申请资料。';

  @override
  String get corpDetailPeople => '代表者及交易经办人';

  @override
  String get corpDetailExpand => '查看详情';

  @override
  String get corpDetailFiles => '已提交附件';

  @override
  String get corpDetailPreview => '预览已提交附件';

  @override
  String get corpDetailEmpty => '暂无登记资料';

  @override
  String get corpExpiredResubmit => '法人认证申请已过期。请点击下方修改按钮，核对上次的申请资料后重新提交。';

  @override
  String get corpDetailCorrect => '修改申请内容';

  @override
  String get corpDetailEditTitle => '修正登记资料';

  @override
  String get corpDetailPrefill => '将回填当前申请资料。';

  @override
  String get corpDetailScopeTitle => '可修正的资料';

  @override
  String get corpDetailScope => '可修改法人、代表者、经办人、实际控制人和附件。';

  @override
  String get corpDetailBank => '修正申请沿用已登记的出金账户。';

  @override
  String get corpDetailResubmit => '修改资料 → 核对附件 → 同意并重新提交';

  @override
  String get corpDetailChanges => '修改将在最终确认页重新提交后生效。';

  @override
  String get corpDetailStart => '开始修正';

  @override
  String get corpDetailHide => '收起';

  @override
  String get corpVerifiedTitle => '法人认证已完成';

  @override
  String get corpVerifiedThanks => '感谢您完成认证。';

  @override
  String get corpVerifiedInvestorNote => '您可以使用法人投资者账户。';

  @override
  String get corpVerifiedNext => '下一步';

  @override
  String get corpVerifiedFundNote => '查看正在募集的基金，选择基金后即可进入申请流程。';

  @override
  String get corpVerifiedType => '注册类型';

  @override
  String get corpVerifiedStatus => '认证状态';

  @override
  String get corpEditDone => '完成';

  @override
  String get corpVerifiedDone => '已完成';

  @override
  String get corpVerifiedView => '查看已登记的法人资料';

  @override
  String get corpVerifiedFunds => '查看基金';

  @override
  String get corpExitTitle => '退出认证流程？';

  @override
  String get corpExitSaved => '法人认证尚未完成。已提交的申请资料已保存。';

  @override
  String get corpDraftExitSave => '退出时会将已填资料保存到本机，下次使用同一账号可继续填写。';

  @override
  String get corpDraftLoadFailed => '未能读取草稿，请重试。';

  @override
  String get corpDraftSaveFailed => '未能保存草稿，请在本页重试。';

  @override
  String get corpDraftClearFailed => '申请已受理，请重试清除本地草稿。';

  @override
  String get corpExitDraft => '法人认证尚未完成，正在填写的内容可能丢失。';

  @override
  String get corpExitStay => '继续办理';

  @override
  String get corpMailPending => '等待邮寄原件';

  @override
  String get corpMailOverview => '申请已受理，请邮寄所需材料的原件。';

  @override
  String get corpMailProgress => '寄出原件后，请点击下方按钮填写寄件说明。';

  @override
  String get corpStatusLabel => '当前状态';

  @override
  String get corpFlowLabel => '认证流程';

  @override
  String get corpApplicationLabel => '申请信息';

  @override
  String get corpProgressHeading => '申请进度';

  @override
  String get fundListComingSoonLabel => '即将上线';

  @override
  String get fundListNoMatchLabel => '暂无匹配';

  @override
  String get fundListPreparingTitle => '新项目准备中，敬请期待';

  @override
  String get fundListPreparingBody => '我们正在筹备新的宿主基金，敬请期待项目公开。';

  @override
  String get fundListNoMatchBody => '请调整筛选条件，或稍后再试。';

  @override
  String get guestWelcomeTitle => '未来的安心，\n当下的乐趣。';

  @override
  String get guestWelcomeSubtitle => '每份1万日元起，享受宿主优待';

  @override
  String get guestWelcomeOfferIntro => '现在完成正式注册';

  @override
  String get guestWelcomeOfferReward => '获赠 3,000 宿主里程';

  @override
  String get guestGuideLearn => '了解宿主优待机制';

  @override
  String get guestGuideMechanism => '宿主优待机制';

  @override
  String get guestGuideSummary => '投资符合条件的基金有机会获得分红，累积的宿主里程可用于入住指定酒店。';

  @override
  String get guestGuideSimulation => '用10万日元试算';

  @override
  String get guestGuideEstimate => '估算可获得的分红和宿主里程。';

  @override
  String get guestGuideTagline => 'Invest More, Travel More';

  @override
  String get guestGuideEmailIntro => '使用邮箱验证码注册，身份认证可在注册后完成。';

  @override
  String get signupProgressDone => '完成';

  @override
  String get signupEmailTitle => '请输入邮箱地址';

  @override
  String get signupEmailDescription => '我们会向该邮箱发送 6 位验证码。此邮箱也将用于登录。';

  @override
  String signupCodeInstructions(String email) {
    return '请输入发送至 $email 的 6 位验证码。';
  }

  @override
  String get signupVerificationEyebrow => 'VERIFICATION';

  @override
  String get signupOfferNote => '活动时间和条件请查看活动详情。';

  @override
  String get signupPersonalNext => '目前已完成初步注册。请在线完成个人身份认证，办理正式注册。';

  @override
  String get signupCorporateNext => '目前已完成初步注册。法人正式注册需提交法人信息和所需文件，并通过邮寄确认。';

  @override
  String get signupPersonalTimeline => '个人认证流程';

  @override
  String get signupPersonalIdentity => '拍摄身份证件';

  @override
  String get signupPersonalApply => '登记银行账户并提交正式注册申请';

  @override
  String get signupPersonalContinue => '前往个人认证';

  @override
  String get signupCorporateContinue => '前往法人认证';

  @override
  String get signupTimelineTitle => '开始投资的步骤';

  @override
  String get signupProvisional => '宿主注册（初步注册）';

  @override
  String get signupApply => '申请正式注册';

  @override
  String get signupDuration => '约 5 分钟';

  @override
  String get signupReview => '审核并完成正式注册';

  @override
  String get signupInvest => '投资宿主基金';

  @override
  String get signupMinimum => '每份 1 万日元起';

  @override
  String get guestAccountEyebrow => 'SIGN UP';

  @override
  String get guestCreatedEyebrow => 'ACCOUNT CREATED';

  @override
  String get guestSendCode => '发送验证码';

  @override
  String get guestSpamHint => '请同时检查垃圾邮件文件夹。如需修改邮箱，请返回上一步。';

  @override
  String get guestExistingLogin => '已有账户？登录';

  @override
  String guestSentTo(String email) {
    return '验证码已发送至 $email。';
  }

  @override
  String get guestCodeHint => '输入验证码';

  @override
  String guestResendIn(int seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get guestInviteToggle => '我有邀请码';

  @override
  String get guestAgreements => '确认及同意事项';

  @override
  String get guestElectronic => '以电子方式提供信息';

  @override
  String get guestAntiSocial => '排除反社会势力';

  @override
  String get guestPersonal => '个人信息处理';

  @override
  String get guestSubmitHint => '输入验证码并同意以上所有事项后即可注册。';

  @override
  String get guestNextSteps => '目前已完成初步注册。投资宿主基金前，还需要完成包含身份认证在内的正式注册。';

  @override
  String get guestVerifyRequired => '申请投资需完成身份认证。';

  @override
  String get guestGuideCheckEmail => '输入验证码';

  @override
  String get guestGuideChangeEmail => '更换邮箱';

  @override
  String get guestGuideCreated => '宿主注册已完成';

  @override
  String get guestGuideVerify => '前往正式注册';

  @override
  String get guestGuideLater => '稍后再说（前往基金列表）';

  @override
  String get guestGuideVerifyIntro => '下一步可选择个人或法人认证。';

  @override
  String get tutorialSkip => '跳过';

  @override
  String get tutorialStart => '开始体验';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get loginTitle => '登入';

  @override
  String get loginSubtitle => '進入會員投資與訂房權益中心。';

  @override
  String get loginAccountLabel => '手機號碼或電子郵件';

  @override
  String get loginModeTitle => '請選擇登入方式';

  @override
  String get loginCodeLabel => '驗證碼';

  @override
  String get loginSendCode => '發送驗證碼';

  @override
  String get loginEmailInstructions =>
      '輸入註冊時使用的電子郵件地址，點選「發送驗證碼」，我們會寄出 4 位數驗證碼。';

  @override
  String get loginEmailExample => 'stellavia@example.com';

  @override
  String get loginRequestCode => '發送驗證碼';

  @override
  String loginCodeInstructions(String email) {
    return '請輸入寄至 $email 的 4 位數驗證碼。';
  }

  @override
  String get loginCodeMissing => '未收到驗證碼？';

  @override
  String get loginResend => '重新發送';

  @override
  String loginResendCountdown(int seconds) {
    return '重新發送（$seconds秒）';
  }

  @override
  String get loginSendCodeSuccess => '驗證碼已發送。';

  @override
  String get loginSubmit => '登入';

  @override
  String get loginBrowseAsGuest => '不登入直接瀏覽（訪客模式）';

  @override
  String get loginCreateAccount => '免費註冊';

  @override
  String get commonClose => '關閉';

  @override
  String get commonCancel => '取消';

  @override
  String get commonApply => '套用';

  @override
  String get commonRetry => '重試';

  @override
  String get commonBack => '返回';

  @override
  String get pushDialogDefaultBlockTitle => '目前 App 無法使用';

  @override
  String get pushDialogDefaultBlockBody => '請使用指定的其他 App。';

  @override
  String get pushDialogDefaultUpdateTitle => '發現新版本';

  @override
  String get pushDialogDefaultUpdateBody => '請更新至最新版本。';

  @override
  String get pushDialogDefaultCampaignTitle => '活動通知';

  @override
  String get pushDialogOpenStore => '開啟商店';

  @override
  String get pushDialogUpdateNow => '立即更新';

  @override
  String get pushDialogUpdateLater => '稍後';

  @override
  String get pushDialogClose => '確認';

  @override
  String get pushDialogOpenFailed => '無法開啟連結。';

  @override
  String get discussionAvatarPageTitle => '頭像';

  @override
  String get discussionAvatarPreviewHint => '請選擇預設頭像，或從相簿上傳圖片。';

  @override
  String get discussionAvatarDefaultSectionTitle => '預設頭像';

  @override
  String get discussionAvatarSaveAction => '保存頭像';

  @override
  String get discussionAvatarSaveSuccess => '頭像已更新。';

  @override
  String get discussionAvatarPickFailed => '選擇圖片失敗，請再試一次。';

  @override
  String get profileImageSizeTooLarge => '圖片過大，僅支援小於10MB的圖片，請重新選擇。';

  @override
  String get discussionAvatarPhotoLibraryPermissionRequired => '請允許存取相簿。';

  @override
  String get discussionAvatarCropTitle => '調整頭像';

  @override
  String get discussionAvatarCropHint => '請拖曳圖片，並雙指縮放，使頭像對齊圓形範圍。';

  @override
  String get discussionAvatarCropApplyAction => '使用這張圖片';

  @override
  String get commonOpenSettings => '前往設定';

  @override
  String get pdfViewerPageTitle => 'PDF';

  @override
  String get pdfViewerOpenExternalTooltip => '在外部應用中開啟';

  @override
  String get pdfViewerOpenExternalLabel => '在外部應用中開啟';

  @override
  String get pdfViewerShareTooltip => '分享';

  @override
  String get pdfViewerShareLabel => '分享';

  @override
  String get fundDetailShareTooltip => '分享基金';

  @override
  String get fundDetailShareFailedNotice => '無法分享基金。';

  @override
  String get pdfViewerLoadingLabel => '正在載入 PDF...';

  @override
  String get pdfViewerLoadFailedLabel => 'PDF 載入失敗。';

  @override
  String get pdfViewerInvalidUrlNotice => 'PDF 連結無效。';

  @override
  String get pdfViewerOpenExternalFailedNotice => '無法開啟 PDF。';

  @override
  String get pdfViewerShareFailedNotice => '無法分享 PDF。';

  @override
  String get imageViewerLoadingLabel => '正在載入圖片...';

  @override
  String get imageViewerLoadFailedLabel => '圖片載入失敗。';

  @override
  String get imageViewerRetryLabel => '重試';

  @override
  String get imageViewerInvalidSourceNotice => '圖片連結無效。';

  @override
  String get webViewerLoadingLabel => '正在載入頁面...';

  @override
  String get webViewerLoadFailedLabel => '頁面載入失敗。';

  @override
  String get webViewerInvalidUrlNotice => '頁面連結無效。';

  @override
  String get imageViewerCloseTooltip => '關閉';

  @override
  String get favoriteAddedToast => '已加入收藏';

  @override
  String get favoriteRemovedToast => '已取消收藏';

  @override
  String get networkOfflineBannerTitle => '目前沒有網路';

  @override
  String get networkOfflineBannerMessage => '網路恢復後將自動更新最新資料。';

  @override
  String get networkAccessDeniedBannerTitle => '無法存取網路';

  @override
  String get networkAccessDeniedBannerMessage =>
      '請檢查網路連線，或在 iPhone 系統設定中允許 StellaVia 使用網路。';

  @override
  String get loginForgotPassword => '忘記密碼？';

  @override
  String get loginFootnote => '面向國際會員設計，兼顧日本市場體驗與隱私規範。';

  @override
  String get loginErrorSendCodeFailed => '驗證碼發送失敗，請稍後重試';

  @override
  String get loginErrorInvalidCode => '登入失敗，請檢查驗證碼';

  @override
  String get loginEmailAccountInvalid => '電子郵件登入請填寫有效電子郵件地址。';

  @override
  String get loginMobileAccountInvalid => '手機登入請填寫有效手機號碼。';

  @override
  String get registerTitle => '新會員註冊';

  @override
  String get registerSubtitle => '開通安全帳號，統一管理投資、訂房與會員權益。';

  @override
  String get signupIntroStepOne => '每份1萬日圓起，成為宿主';

  @override
  String get signupIntroStepTwo => '投資回報與宿主里程';

  @override
  String get signupIntroStepThree => '使用宿主里程預訂飯店';

  @override
  String get signupBeforeStart => 'BEFORE YOU START';

  @override
  String get signupPrepare => '註冊前請準備';

  @override
  String get signupPersonalSummary => '可線上完成身分驗證。';

  @override
  String get signupPersonalBank => '本人名下的銀行帳戶';

  @override
  String get signupPersonalId => '身分證明文件（如駕照、個人編號卡）';

  @override
  String get signupPersonalPhone => '具備相機的智慧型手機（無需讀取 IC 晶片）';

  @override
  String get signupCorporateSummary => '提交法人資料與所需文件後，將透過郵寄方式確認。';

  @override
  String get signupCorporateInfo => '填寫法人資料與交易目的';

  @override
  String get signupCorporateCertificate => '上傳登記事項證明書';

  @override
  String get signupCorporateId => '提交法人代表或交易負責人的身分證明文件';

  @override
  String get signupCorporateMail => '郵寄所需文件，由本公司確認並審核';

  @override
  String get signupPrivacy => '我同意《個人資料處理事項》';

  @override
  String get signupStartEmail => '使用電子郵件註冊';

  @override
  String get corpGuideTitle => '法人認證流程';

  @override
  String get corpGuideIntro => '提交法人資料與所需文件後，將透過郵寄方式確認。確認可能需要數日。';

  @override
  String get corpGuideDetails => '填寫法人資料';

  @override
  String get corpGuideUpload => '上傳所需文件';

  @override
  String get corpGuideMail => '郵寄確認';

  @override
  String get corpGuideDone => '完成正式註冊';

  @override
  String get corpGuideStart => '開始法人認證';

  @override
  String get registerQuickTitle => '建立帳號';

  @override
  String get registerQuickSubtitle => '只需電子郵件和密碼即可註冊。出資所需資訊可稍後隨時填寫。';

  @override
  String get registerModeTitle => '註冊方式';

  @override
  String get authModeEmail => '電子郵件';

  @override
  String get authModeMobile => '手機';

  @override
  String get splashCompanyName => 'STELLA ASSET CO., LTD.';

  @override
  String get splashBrandName => 'StellaVia';

  @override
  String get splashBrandSlogan => '投資將成為通往未來的道路，照亮明天。';

  @override
  String get splashTagline => '不動產眾籌投資';

  @override
  String get authEntryHeadline => '投資與訂房會員服務一站登入';

  @override
  String get authEntryDescription => '使用手機號碼或電子郵件快速登入，統一管理投資、訂房與會員權益。';

  @override
  String get authEntryPhoneLogin => '手機號碼登入';

  @override
  String get authEntryEmailLogin => '電子郵件登入';

  @override
  String get authEntryNonMemberRegisterNow => '非會員？立即註冊';

  @override
  String get authBeforeMemberDirectLogin => '已經是會員？直接登入';

  @override
  String get authBeforeNonMemberRegister => '不是會員？立即註冊';

  @override
  String get authRegisterEntryHeadline => '請選擇註冊方式';

  @override
  String get authRegisterEntryDescription => '手機號碼或電子郵件均可建立帳號，註冊後統一管理會員權益。';

  @override
  String get authEntryPhoneRegister => '手機號碼註冊';

  @override
  String get authEntryEmailRegister => '電子郵件註冊';

  @override
  String get authBackToLoginEntry => '返回登入入口';

  @override
  String get authBackToRegisterEntry => '返回註冊方式';

  @override
  String get authIntlCodeLabel => '手機區號';

  @override
  String get authIntlCodePickerTitle => '選擇手機區號';

  @override
  String get authMethodFormSubtitle => '使用驗證碼完成安全驗證。';

  @override
  String get profileOnboardingTitle => '完善詳細資料';

  @override
  String get profileEditTitle => '編輯詳細資料';

  @override
  String get profileOnboardingCardTitle => '交易與訂房前資料確認';

  @override
  String get profileOnboardingCardSubtitle =>
      '為符合交易與訂房實名要求，請補充詳細資料。可先跳過，後續再填寫。';

  @override
  String get profileEditCardTitle => '詳細資料';

  @override
  String get profileEditCardSubtitle => '再次填寫會保留你上次儲存的內容。';

  @override
  String get profileLastSavedHint => '已載入本地儲存內容，可繼續補充或修改。';

  @override
  String get profileSkipButton => '稍後填寫';

  @override
  String get profileStepName => '姓名';

  @override
  String get profileStepNameSubtitle => '按日式錄入順序填寫姓與名。';

  @override
  String get profileStepContact => '聯絡方式';

  @override
  String get profileStepContactSubtitle => '填寫地址、電話與電子郵件（如有已自動填入）。';

  @override
  String get profileStepDocument => '證件照片';

  @override
  String get profileStepDocumentSubtitle => '上傳證件照片用於後續交易與訂房驗證。';

  @override
  String get profileFamilyNameLabel => '姓';

  @override
  String get profileFamilyNameHint => '請輸入姓';

  @override
  String get profileGivenNameLabel => '名';

  @override
  String get profileGivenNameHint => '請輸入名';

  @override
  String get profileAddressLabel => '地址';

  @override
  String get profileAddressHint => '請輸入完整地址（都道府縣 / 市區町村 / 詳細地址）';

  @override
  String get profilePhoneLabel => '電話';

  @override
  String get profilePhoneHint => '請輸入聯絡電話';

  @override
  String get profileEmailLabel => '電子郵件';

  @override
  String get profileEmailHint => '請輸入電子郵件地址';

  @override
  String get profileDocumentPhotoLabel => '證件照片';

  @override
  String get profileDocumentAddPhoto => '上傳證件照片';

  @override
  String get profileDocumentChangePhoto => '更換證件照片';

  @override
  String get profileDocumentRemovePhoto => '移除證件照片';

  @override
  String get profileDocumentTakePhoto => '拍照上傳';

  @override
  String get profileDocumentPickFromGallery => '從相簿選擇';

  @override
  String get profileDocumentHint => '建議上傳清晰、無遮擋的證件照片，便於後續人工審核。';

  @override
  String get profileDocumentAttachedBadge => '已上傳';

  @override
  String get profilePrevStep => '上一步';

  @override
  String get profileNextStep => '下一步';

  @override
  String get profileSaveButton => '保存資料';

  @override
  String get profileSavedTitle => '資料已保存';

  @override
  String get profileSavedAndContinueLoginMessage => '詳細資料已保存在本地，你可以繼續登入。';

  @override
  String get profileSavedSnackbar => '詳細資料已保存到本地。';

  @override
  String get memberProfileAutoSavedToast => '已保存。';

  @override
  String get memberProfileTemporarySaveAction => '暫時保存';

  @override
  String get memberProfilePhotoPreviewAction => '預覽';

  @override
  String get memberProfileDraftImportTitle => '偵測到已保存的錄入資料';

  @override
  String get memberProfileDraftImportMessage => '是否匯入上次保存的錄入內容？';

  @override
  String get memberProfileDraftImportAction => '匯入';

  @override
  String get memberProfileDraftImportSkipAction => '暫不匯入';

  @override
  String get profileIntakeValidationTitle => '資料未完成';

  @override
  String get profileFamilyNameRequired => '請填寫姓。';

  @override
  String get profileGivenNameRequired => '請填寫名。';

  @override
  String get profileAddressRequired => '請填寫地址。';

  @override
  String get profilePhoneRequired => '請填寫有效電話。';

  @override
  String get profileEmailRequired => '請填寫有效電子郵件。';

  @override
  String get profileDocumentPhotoRequired => '請上傳證件照片。';

  @override
  String get profileDocumentPickFailed => '證件照片選擇失敗，請重試。';

  @override
  String get profileDocumentCameraPermissionRequired => '拍攝證件照片前，請先允許相機權限。';

  @override
  String get profileDocumentPhotoLibraryPermissionRequired =>
      '選擇證件照片前，請先允許相簿權限。';

  @override
  String get profileIncompleteBannerTitle => '資料未完成';

  @override
  String get profileIncompleteBannerSubtitle => '交易與訂房前需要完整資料。';

  @override
  String get profileIncompleteBannerBody => '請補齊姓名、地址、電話、電子郵件和證件照片後再進行交易或訂房。';

  @override
  String get profileGuardTitle => '需要先完善詳細資料';

  @override
  String get profileGuardMessage => '交易或訂房前需要先完成詳細資料錄入。';

  @override
  String profileGuardMessageWithAction(Object actionLabel) {
    return '進行“$actionLabel”前需要先完成詳細資料錄入。';
  }

  @override
  String get profileGuardCancel => '取消';

  @override
  String get profileGuardGoFill => '去填寫';

  @override
  String profileGuardPassMessage(Object actionLabel) {
    return '已通過資料校驗，可繼續$actionLabel。';
  }

  @override
  String get profileStatusCardTitle => '詳細資料狀態';

  @override
  String get profileStatusCompleted => '已完成，可進行交易與訂房。';

  @override
  String get profileStatusIncomplete => '未完成，交易與訂房前需先補充資料。';

  @override
  String get profileStatusLoadFailed => '資料狀態讀取失敗，請稍後重試。';

  @override
  String get profileEditEntryButton => '填寫/編輯資料';

  @override
  String get profileProtectedBookingAction => '訂房';

  @override
  String get profileProtectedTradeAction => '交易';

  @override
  String get authMobileLoginTitle => '手機號碼登入';

  @override
  String get authEmailLoginTitle => '電子郵件登入';

  @override
  String get authMobileRegisterTitle => '手機號碼註冊';

  @override
  String get authEmailRegisterTitle => '電子郵件註冊';

  @override
  String get registerAccountLabel => '手機號碼或電子郵件';

  @override
  String get registerEmailAccountLabel => '電子郵件';

  @override
  String get registerMobileAccountLabel => '手機號碼';

  @override
  String get registerCodeLabel => '驗證碼';

  @override
  String get registerSendCode => '發送驗證碼';

  @override
  String get registerSendCodeSuccess => '註冊驗證碼已發送。';

  @override
  String get registerContactLabel => '聯絡資訊';

  @override
  String get registerContactHelperEmail => '電子郵件註冊時請填寫手機號碼。';

  @override
  String get registerContactHelperMobile => '可選：填寫電子郵件用於帳號綁定。';

  @override
  String get registerPasswordLabel => '密碼';

  @override
  String get registerConfirmPasswordLabel => '確認密碼';

  @override
  String get registerInviteCodeLabel => '邀請碼（選填）';

  @override
  String get registerInviteCodeTitle => '邀請碼';

  @override
  String get registerInviteCodeHolderOnly => '（僅持有者填寫）';

  @override
  String get registerInviteCodeHint => '例：STLV-ABCD1234';

  @override
  String get registerInviteCodeHelper => '請輸入從渠道方收到的邀請碼';

  @override
  String get registerOptionalBadge => '選填';

  @override
  String get registerAcceptPolicy => '我已閱讀並同意《服務條款》';

  @override
  String get registerElectronicDeliveryDocumentTitle => '關於以電子方式交付書面的同意書';

  @override
  String get registerAntiSocialDocumentTitle => '關於非反社會勢力的聲明與承諾同意書';

  @override
  String get registerPersonalInformationDocumentTitle => '關於個人資料處理的確認書';

  @override
  String get registerPolicyButton => '查看';

  @override
  String get registerPolicyTitle => '條款與隱私';

  @override
  String get registerPolicyDescription => '此處示例展示複用的底部彈框。後續可接入正式法務內容與版本紀錄。';

  @override
  String get registerSubmit => '註冊';

  @override
  String get registerBackToLogin => '已有帳號？去登入';

  @override
  String get registerPasswordMismatchTitle => '兩次密碼不一致';

  @override
  String get registerPasswordMismatchMessage => '請確認兩次輸入的密碼完全一致。';

  @override
  String get registerUiReadyTitle => '註冊頁面已就緒';

  @override
  String get registerUiReadyMessage => 'UI 已完成，可繼續接入註冊接口。';

  @override
  String get registerEmailMobileRequired => '電子郵件註冊必須填寫手機號碼。';

  @override
  String get registerEmailAccountInvalid => '電子郵件註冊請填寫有效電子郵件地址。';

  @override
  String get registerMobileAccountInvalid => '手機註冊請填寫有效手機號碼。';

  @override
  String get registerSubmitFailed => '註冊失敗，請稍後重試。';

  @override
  String get registerSuccessTitle => '註冊成功';

  @override
  String get registerSuccessMessage => '帳號已建立，請登入。';

  @override
  String get forgotPasswordTitle => '重設密碼';

  @override
  String get forgotPasswordSubtitle => '透過安全驗證恢復帳號存取。';

  @override
  String get forgotPasswordAccountLabel => '手機號碼或電子郵件';

  @override
  String get forgotPasswordCodeLabel => '驗證碼';

  @override
  String get forgotPasswordSendCode => '發送驗證碼';

  @override
  String get forgotPasswordSendCodeSuccess => '驗證碼已發送。';

  @override
  String get forgotPasswordNewPasswordLabel => '新密碼';

  @override
  String get forgotPasswordConfirmPasswordLabel => '確認新密碼';

  @override
  String get forgotPasswordSubmit => '更新密碼';

  @override
  String get forgotPasswordMismatchTitle => '兩次密碼不一致';

  @override
  String get forgotPasswordMismatchMessage => '請檢查新密碼與確認密碼是否一致。';

  @override
  String get forgotPasswordUiReadyTitle => '找回密碼頁面已就緒';

  @override
  String get forgotPasswordUiReadyMessage => 'UI 已完成，可繼續接入找回密碼接口。';

  @override
  String get forgotPasswordRecoverFailed => '恢復存取失敗，請檢查驗證碼。';

  @override
  String get commonOk => '知道了';

  @override
  String get commonConfirm => '確定';

  @override
  String get commonPleaseWait => '請稍候';

  @override
  String get commonBackToLogin => '返回登入';

  @override
  String get homeTitle => '首頁';

  @override
  String get mainTabHome => '首頁';

  @override
  String get mainTabAssets => '我的資產';

  @override
  String get mainTabHotel => '酒店預訂';

  @override
  String get mainTabDiscussion => '討論板';

  @override
  String get mainTabInvestment => '基金';

  @override
  String get mainTabProfile => '我的';

  @override
  String get mainTabKizunark => 'KIZUNARK';

  @override
  String get mainTabSettings => '設定';

  @override
  String get homeHeroTitle => '投資概覽';

  @override
  String get homeHeroSubtitle => '快速查看當前持倉、浮動收益與可用資金。';

  @override
  String get homeHeroAssetsLabel => '總資產';

  @override
  String get homeHeroPnlLabel => '浮動收益';

  @override
  String get homeHeroCashLabel => '可用資金';

  @override
  String homeWelcomeUser(Object name) {
    return '歡迎回來，$name';
  }

  @override
  String get homeHeroTotalAssetsAmountLabel => '總資產額';

  @override
  String get homeHeroMonthlyDelta => '+¥127,500（較上月 +3.4%）';

  @override
  String get homeHeroActiveInvestmentLabel => '運用中';

  @override
  String get homeHeroTotalDividendsLabel => '累計分配金';

  @override
  String get homeTopBannerTitle => '未來的資產，\n以值得信賴的不動產來守護。';

  @override
  String get homeTopBannerBody => '投資日本精選不動產，1萬日圓起即可輕鬆開始。';

  @override
  String get homeTopBannerRegisterAction => '免費註冊';

  @override
  String get homeGuestBrowsingTitle => '未登入瀏覽中';

  @override
  String get homeGuestBrowsingBody => '如需投資，請先註冊或登入帳號';

  @override
  String get homeGuestRegisterBonusTitle => '新會員免費註冊';

  @override
  String get homeGuestRegisterBonusBar => '送 3,000 日圓投資金';

  @override
  String get homeLotteryEntryTitle => '抽獎機會';

  @override
  String get homeLotteryEntryBody => '轉動輪盤，贏取住宿優待券。';

  @override
  String get homeLotteryEntryAction => '參與抽獎';

  @override
  String get benefitLotteryDialogTitle => '轉動幸運輪盤';

  @override
  String get benefitLotteryCenterLabel => '開始';

  @override
  String benefitLotteryMockPrizeTitle(Object grade) {
    return '$grade獎';
  }

  @override
  String get benefitLotteryNoWinTitle => '未中獎';

  @override
  String get benefitLotteryDisclaimer =>
      '※各獎項均為住宿優待券（贈送一晚住宿）。金額僅為參考價值，不可兌換現金或抵扣差價。';

  @override
  String get benefitLotterySpinAction => '轉動輪盤';

  @override
  String get benefitLotteryRequestingAction => '正在準備抽獎…';

  @override
  String get benefitLotterySpinningAction => '抽獎中…';

  @override
  String get benefitLotteryDetailsAction => '查看詳情';

  @override
  String get benefitLotteryDrawFailed => '抽獎未能完成，請重試。';

  @override
  String get benefitLotteryWinCongratulations => '恭喜中獎！';

  @override
  String benefitLotteryWinPrizeMessage(Object grade) {
    return '已獲得 $grade 獎住宿優待券';
  }

  @override
  String benefitLotteryWinExpiration(Object date) {
    return '有效期至：$date';
  }

  @override
  String get benefitLotteryWinDateLabel => '中獎日期';

  @override
  String get benefitLotteryWinFundLabel => '對象基金';

  @override
  String get benefitLotteryWinCouponCodeLabel => '優惠券代碼';

  @override
  String get benefitLotteryWinConfirmAction => '確認';

  @override
  String get benefitLotteryWinHistoryNote => '可隨時在飯店優惠券列表查看中獎記錄和優待券';

  @override
  String get benefitLotteryWinMockFundName => '第12號 長野白馬';

  @override
  String get benefitLotteryStatusTitle => '優待狀態';

  @override
  String get benefitLotteryStatusHeroEyebrow => 'OWNER\'S BENEFIT';

  @override
  String get benefitLotteryStatusHeroTitle => '業主優待';

  @override
  String get benefitLotteryStatusHeroCaption => '想抽時即可參與';

  @override
  String get benefitLotteryStatusFindFundsAction => '查看募集中基金 →';

  @override
  String get benefitLotteryStatusEvaluationTitle => '關於綜合評價';

  @override
  String get benefitLotteryStatusPrizeListTitle => '獎品一覽';

  @override
  String get benefitLotteryStatusPrizeExampleTitle => '獎品示例';

  @override
  String get benefitLotteryStatusPrizeSubtitle => '贈送一晚住宿';

  @override
  String get benefitLotteryStatusPrizeLockedSubtitle => '贈送一晚住宿 ・ 可在對象設施使用';

  @override
  String benefitLotteryStatusPrizeName(Object grade) {
    return '$grade獎 住宿優待券';
  }

  @override
  String benefitLotteryStatusApproxAmount(Object amount) {
    return '約 $amount';
  }

  @override
  String get benefitLotteryStatusHistoryTitle => '中獎歷史';

  @override
  String get benefitLotteryStatusRulesTitle => '使用規則';

  @override
  String get homeAttractionSectionTitle => 'StellaVia 的魅力';

  @override
  String get homeAttractionAreaTitle => '專注於飯店、旅館與';

  @override
  String get homeAttractionAreaBody => '度假物業。';

  @override
  String get homeAttractionStructureTitle => '投資過的住宿設施，';

  @override
  String get homeAttractionStructureBody => '真的可以入住。';

  @override
  String get homeAttractionFundsTitle => '用雙重防護，';

  @override
  String get homeAttractionFundsBody => '守住資產。';

  @override
  String get homeAttractionAreaDetailBody => '這是一種將觀光住宿需求直接轉化為回報的投資。';

  @override
  String get homeAttractionStructureDetailBody => '旅行體驗本身，也能成為回報的一部分。';

  @override
  String get homeAttractionShieldDetailBody => '這是由公司先承擔風險的結構。';

  @override
  String get homeAttractionShieldFirstLabel => '第1道盾';

  @override
  String get homeAttractionShieldFirstBody => 'Stella Asset 株式會社的劣後出資';

  @override
  String get homeAttractionShieldSecondLabel => '第2道盾';

  @override
  String get homeAttractionShieldSecondBody => '營運公司的劣後出資';

  @override
  String get homeAttractionShieldFootnote =>
      '每個項目的次級投資額度各不相同（最低為10%）。詳情請參閱項目概覽。';

  @override
  String get homeInvestmentFlowTitle => '投資流程';

  @override
  String get homeInvestmentFlowStep1Title => '會員註冊';

  @override
  String get homeInvestmentFlowStep1Body => '透過電子郵件立即註冊';

  @override
  String get homeInvestmentFlowStep2Title => '本人驗證';

  @override
  String get homeInvestmentFlowStep2Body => '安全完成本人認證';

  @override
  String get homeInvestmentFlowStep3Title => '開始投資';

  @override
  String get homeInvestmentFlowStep3Body => '即可投資嚴選基金';

  @override
  String get homeCampaignRegistrationBonus => '＋ 註冊宿主獲 3,000 里程';

  @override
  String get homeCampaignTitle => '活動';

  @override
  String get homeFundCampaign => '基金活動';

  @override
  String get homeFirstInvestment => '首次投資基金';

  @override
  String get homeCampaignMaximum => '最高';

  @override
  String homeAccountName(String name) {
    return '$name';
  }

  @override
  String homeRegistrationStep(int step) {
    return '第 $step / 4 步';
  }

  @override
  String get homeRegistrationTitle => '完成正式註冊，開始投資';

  @override
  String get homeRegistrationHint => '約需 5 分鐘，請準備好身分證件';

  @override
  String get homeReviewTitle => '正在審核正式註冊申請';

  @override
  String get homeReviewHint => '審核結果將透過推播通知和電子郵件發送。';

  @override
  String get homeTasksTitle => '目前待辦事項';

  @override
  String homeTasksCount(int count) {
    return '$count 件';
  }

  @override
  String get homeTasksDepositPending => '待入金';

  @override
  String get homeTasksDepositConfirming => '到帳待確認';

  @override
  String get homeTasksSignature => '簽署電子合約';

  @override
  String get homeTasksViewAll => '查看全部待辦事項';

  @override
  String get homeTasksViewContract => '查看合約詳情';

  @override
  String get homeSummaryLabel => '帳戶概覽';

  @override
  String get homeSummaryRate => '宿主里程獲取率';

  @override
  String get homeSummaryMiles => '持有宿主里程';

  @override
  String get homeReminderProfileTitle => '請完成認證';

  @override
  String get homeReminderProfileBody => '請確認登記資料，繼續辦理認證。';

  @override
  String get homeReminderProfileBadge => '待處理';

  @override
  String get homeReminderVerifyAction => '驗證';

  @override
  String get homeReminderEmailVerificationTitle => '電子郵件認證';

  @override
  String get homeReminderEmailVerificationBody => '此帳戶尚未綁定電子郵件，請輸入電子郵件地址並完成認證。';

  @override
  String get homeReminderPhoneVerificationTitle => '手機認證';

  @override
  String get homeReminderPhoneVerificationBody => '此帳戶尚未完成手機認證，請輸入手機號碼並完成認證。';

  @override
  String get homeReminderRealPersonVerificationTitle => '本人認證';

  @override
  String get homeReminderRealPersonVerificationBody => '此帳戶尚未完成本人認證，請先完成人臉認證。';

  @override
  String get memberProfileEditRequiresFaceVerificationTitle => '需要先完成人臉驗證';

  @override
  String get memberProfileEditRequiresFaceVerificationMessage =>
      '修改已提交的身分確認資料前，請先完成人臉驗證。';

  @override
  String get walletWithdrawRequiresFaceVerificationTitle => '需要先完成人臉驗證';

  @override
  String get walletWithdrawRequiresFaceVerificationMessage => '繼續出金前，請先完成人臉驗證。';

  @override
  String get homeReminderCoolingOffTitle => '冷靜期中';

  @override
  String get homeReminderCoolingOffBody =>
      '「商業大樓心齋橋」契約書面交付日 3/2 → 取消期限 3/10（8日間）';

  @override
  String get homeReminderCoolingOffBadge => '剩餘5天';

  @override
  String get homeReminderCoolingOffAction => '取消手續';

  @override
  String get homeMemberFundsTitle => '宿主基金列表';

  @override
  String get homeFundSubscriptionRate => '認購率';

  @override
  String get homeFeaturedFundsTitle => '基金';

  @override
  String get homeFeaturedHotelsTitle => '可用里程預訂的飯店';

  @override
  String homeFeaturedFundRemainingDays(Object days) {
    return '剩餘 $days 天';
  }

  @override
  String get homeFeaturedFundApplyAction => '申請此基金';

  @override
  String get homeFeaturedFundViewDetailAction => '查看詳情';

  @override
  String get homeFeaturedFundsViewAll => '查看全部';

  @override
  String get homeFeaturedHotelsSearch => '找飯店';

  @override
  String get homeViewAllAction => '查看全部';

  @override
  String get homeOfficialSiteAction => 'StellaVia 官方網站';

  @override
  String get homeOfficialSiteOpenFailed => '無法打開官網。';

  @override
  String get homeEstimatedYieldLabel => '預期收益率';

  @override
  String get homeFreeMarketTitle => '自由市場';

  @override
  String get homeFreeMarketStatusListed => '掛牌中';

  @override
  String get homeFreeMarketSoldUnitsLabel => '成交口數';

  @override
  String get homeFreeMarketUnitPriceLabel => '單價';

  @override
  String get homeFreeMarketEmptyState => '目前沒有公開掛牌的自由市場項目。';

  @override
  String get homeTagOpen => '募集中';

  @override
  String get homeTagLottery => '抽籤';

  @override
  String get homeTagUpcoming => '募集前';

  @override
  String get homeActiveFundsTitle => '運用中基金';

  @override
  String get homeInvestedAmountLabel => '出資額';

  @override
  String get homeNextDividendLabel => '下次配息日';

  @override
  String get homeShowMoreAction => '查看更多';

  @override
  String get homeShowLessAction => '收起';

  @override
  String get homeMockFeaturedFundA => '東京都港區 赤坂高端公寓';

  @override
  String get homeMockFeaturedFundB => '大阪市中央區 心齋橋商業大樓';

  @override
  String get homeMockFeaturedFundC => '京都市東山區 町家改造酒店';

  @override
  String get homeMockFeaturedMetaA => '12個月 ・ 2億日圓';

  @override
  String get homeMockFeaturedMetaB => '18個月 ・ 1.5億日圓';

  @override
  String get homeMockFeaturedMetaC => '24個月 ・ 3億日圓';

  @override
  String get homeMockActiveFundA => '澀谷區 辦公大樓 #12';

  @override
  String get homeMockActiveFundB => '名古屋市 物流設施 #09';

  @override
  String get homeMockActiveFundC => '福冈市 住宅基金 #07';

  @override
  String get homeMockActiveFundD => '札幌市 複合設施基金 #03';

  @override
  String get fundListHeading => 'HOTEL FUNDS';

  @override
  String get fundListIntro => '這裡列出正在募集、運用中及過往的基金。可依狀態篩選，點選感興趣的基金查看詳情。';

  @override
  String get fundListRiskNotice => '※ 預期收益率不保證未來的投資表現，投資可能發生本金損失。';

  @override
  String get fundListTitle => '基金列表';

  @override
  String get fundListFilterAll => '全部';

  @override
  String get fundListFilterOperating => '運用中';

  @override
  String get fundListFilterOperatingEnded => '運用結束';

  @override
  String get fundListFilterOpen => '募集中';

  @override
  String get fundListFilterUpcoming => '即將募集';

  @override
  String get fundListFilterFavorites => '收藏';

  @override
  String get fundListFilterClosed => '募集結束';

  @override
  String get fundListFilterCompleted => '募集完成';

  @override
  String get fundListFilterFailed => '募集失敗';

  @override
  String get fundListYieldLabel => '收益率';

  @override
  String get fundListPeriodLabel => '運用期間';

  @override
  String fundListMinimumInvestmentValue(Object amount) {
    return '$amount日圓起';
  }

  @override
  String get fundListMethodLabel => '募資方式';

  @override
  String get fundListMethodLottery => '抽籤';

  @override
  String get fundListGainTypeIncomeGain => '旅館營運';

  @override
  String get fundListGainTypeCapitalGain => '不動產開發';

  @override
  String get fundListGainTypeMixed => '開發旅館並營運';

  @override
  String get fundListMethodUnknown => '未設定';

  @override
  String fundListAppliedAmount(Object amount, Object progress) {
    return '申請金額 $amount（$progress）';
  }

  @override
  String homeFundOfferingStart(String start) {
    return '募集開始 $start';
  }

  @override
  String fundListOpenStartAt(Object start) {
    return '募集開始 $start';
  }

  @override
  String get fundListViewDetail => '詳情→';

  @override
  String get fundListLoadError => '取得基金列表失敗，請重試。';

  @override
  String get fundListRetry => '重試';

  @override
  String get fundListEmpty => '當前篩選條件下沒有基金。';

  @override
  String get fundListStatusOperating => '運用中';

  @override
  String get fundListStatusOperatingEnded => '運用結束';

  @override
  String get fundListStatusOpen => '募集中';

  @override
  String get fundListStatusUpcoming => '募集前';

  @override
  String get fundListStatusClosed => '募集結束';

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
  String get hotelHeroTitle => '讓投資連結更真實的價值。';

  @override
  String get hotelHeroSubtitle => '可預訂由 TJ BROTHERS 營運的旅宿。';

  @override
  String get hotelTabHeadline => '京都町家與精選民宿';

  @override
  String get hotelTabSubtitle => '從投資人的城市資產，到可預訂的真實旅宿體驗。';

  @override
  String get hotelDestinationLabel => '目的地';

  @override
  String get hotelDefaultDestination => '所有地區';

  @override
  String get hotelAreaOsaka => '大阪';

  @override
  String get hotelAreaKyoto => '京都';

  @override
  String get hotelAreaHakuba => '白馬';

  @override
  String get hotelPropertyTypeLabel => '房源類型';

  @override
  String get hotelCheckInDateLabel => '入住日期';

  @override
  String get hotelGuestFieldLabel => '入住人數';

  @override
  String get hotelSearchKeywordHint => '酒店名、區域或車站';

  @override
  String get hotelSearchAction => '查詢空房';

  @override
  String hotelSearchNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count晚',
      one: '1晚',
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
  String get hotelSearchConditionsTitle => '搜索條件';

  @override
  String get hotelSearchConditionsHint => '點擊摘要條後彈出';

  @override
  String get hotelQuickActionUserInfo => '用戶資訊';

  @override
  String get hotelQuickActionStayBenefits => '宿泊特典';

  @override
  String get hotelQuickActionOrders => '我的訂單';

  @override
  String get hotelQuickActionCheckIn => '入住';

  @override
  String get hotelQuickActionContacts => '常用住宿人';

  @override
  String get hotelQuickActionCoupons => '優惠券';

  @override
  String get hotelQuickActionContact => '聯絡我們';

  @override
  String get hotelTodayCheckInTitle => '入住';

  @override
  String get hotelTodayCheckInEmpty => '沒有可辦理入住的訂單。';

  @override
  String get hotelTodayCheckInAction => '辦理入住';

  @override
  String get hotelTodayCheckOutAction => 'Check out';

  @override
  String get hotelTodayCheckInDialogTitle => '辦理入住';

  @override
  String get hotelTodayCheckInDialogMessage => '您已抵達酒店並正在辦理入住手續嗎？';

  @override
  String get hotelTodayCheckOutDialogTitle => '退房';

  @override
  String get hotelTodayCheckOutDialogMessage => '要辦理退房手續嗎？';

  @override
  String get hotelTodayCheckInSuccess => '入住辦理成功。';

  @override
  String get hotelTodayCheckInFailed => '入住辦理失敗。';

  @override
  String get hotelTodayCheckOutSuccess => '退房辦理成功。';

  @override
  String get hotelTodayCheckOutFailed => '退房辦理失敗。';

  @override
  String get hotelTodayCheckInCompleted => '已入住';

  @override
  String get hotelTodayCheckInWaiting => '待辦理入住';

  @override
  String get hotelTodayCheckInStaying => '住宿中';

  @override
  String get hotelTodayCheckOutCompleted => '已退房';

  @override
  String get hotelTodayCheckInTimeLabel => '入住時間：';

  @override
  String get hotelTodayCheckOutTimeLabel => '退房時間：';

  @override
  String get hotelTodayCheckInRoomTypeLabel => '房間類型：';

  @override
  String get hotelTodayCheckInRoomNoLabel => '房間號：';

  @override
  String get hotelTodayCheckInGuestLabel => '住宿人：';

  @override
  String get hotelTodayCheckInGuestCountLabel => '人數：';

  @override
  String get hotelTodayCheckInStatusLabel => '入住狀態：';

  @override
  String get hotelTodayCheckInRoomPasswordLabel => '房間密碼：';

  @override
  String get hotelTodayCheckInNoData => '無資料';

  @override
  String get hotelTodayCheckInWifiLabel => 'Wi-Fi：';

  @override
  String get hotelTodayCheckInWifiValue => 'ID: Tanimachikun\nPW: 12345678';

  @override
  String hotelTodayCheckInWifiPassword(Object password) {
    return '密碼：$password';
  }

  @override
  String hotelTodayCheckInRoomNo(Object roomNo) {
    return '房間 $roomNo';
  }

  @override
  String get hotelMemberProfileTitle => '用戶資訊';

  @override
  String get hotelStayBenefitsTitle => '宿泊特典';

  @override
  String get hotelStayBenefitSingleNightOnly => '宿泊特典僅支援選擇一天';

  @override
  String get hotelStayBenefitUnavailableForDate => '目前日期無宿泊特典';

  @override
  String get hotelMemberProfileNickname => '暱稱';

  @override
  String get hotelMemberProfileEmail => '電子郵件';

  @override
  String get hotelMemberProfilePhone => '電話號碼';

  @override
  String get hotelMemberProfileGender => '性別';

  @override
  String get hotelMemberProfileBirthday => '生日';

  @override
  String get hotelMemberProfileMemberLevel => '會員等級';

  @override
  String get hotelMemberProfileAboutLevel => '會員說明';

  @override
  String get hotelMemberProfileEdit => '編輯';

  @override
  String get hotelMemberProfileUnset => '待完善';

  @override
  String get hotelMemberProfileGenderMale => '男';

  @override
  String get hotelMemberProfileGenderFemale => '女';

  @override
  String get hotelMemberProfileSave => '保存';

  @override
  String get hotelMemberProfilePhoneCountryCode => '區號';

  @override
  String get hotelMemberProfilePhoneNumber => '手機號碼';

  @override
  String get hotelMemberProfileSaveSuccess => '用戶資訊已更新。';

  @override
  String get hotelMemberProfileSaveFailed => '用戶資訊更新失敗，請重試。';

  @override
  String hotelMemberProfileLevelWithDiscount(Object level, int discount) {
    return '$level · $discount% OFF';
  }

  @override
  String get hotelFilterAllTypes => '全部旅宿';

  @override
  String get hotelSortRecommended => '精選推薦';

  @override
  String get hotelSortPriceLow => '價格排序';

  @override
  String get hotelSortPriceHigh => '價格排序';

  @override
  String get hotelSortMiles => '里程';

  @override
  String get hotelSortMilesAscending => '里程從少到多';

  @override
  String get hotelSortMilesDescending => '里程從多到少';

  @override
  String get hotelSortPriceAscending => '價格從低到高';

  @override
  String get hotelSortPriceDescending => '價格從高到低';

  @override
  String get hotelToolbarSort => '排序';

  @override
  String get hotelToolbarFilter => '篩選';

  @override
  String get hotelToolbarMap => '地圖';

  @override
  String get hotelMapListButton => '列表';

  @override
  String get hotelMapNearbyButton => '附近';

  @override
  String get hotelGuestAdults => '成人';

  @override
  String get hotelGuestChildren => '兒童';

  @override
  String get hotelGuestAdultAge => '13歲以上';

  @override
  String get hotelGuestChildAge => '12歲以下';

  @override
  String get hotelGuestRooms => '入住房間數';

  @override
  String get hotelNoRoomsCount => '搜尋結果（有空房的飯店）　0家';

  @override
  String get hotelNoRoomsTitle => '沒有符合條件的空房';

  @override
  String get hotelNoRoomsHint => '請調整日期、人數或房間數後重新搜尋。';

  @override
  String get hotelChangeCriteria => '修改搜尋條件';

  @override
  String get hotelQuotaTitle => '超出同時可預約房間數';

  @override
  String get hotelQuotaBody => '本次搜尋超出同時預約上限，無法預訂。請前往宿主里程管理頁面查看。';

  @override
  String get hotelQuotaCriteria => '搜尋條件';

  @override
  String hotelQuotaRequest(String nights, String rooms, int total) {
    return '$nights × $rooms（共 $total 間夜）';
  }

  @override
  String hotelQuotaMaximum(int count) {
    return '最多 $count 間';
  }

  @override
  String get hotelQuotaBooked => '已預約';

  @override
  String get hotelQuotaNote => '退房後將恢復同時可預約的房間額度。請修改入住日期、晚數或房間數後重新搜尋。';

  @override
  String get hotelQuotaManagement => '前往宿主里程管理';

  @override
  String hotelGuestRoomQuota(int count) {
    return '還可同時預訂 $count 間';
  }

  @override
  String hotelGuestSummary(int guests, int rooms) {
    return '$guests位成人 · $rooms間';
  }

  @override
  String hotelSummaryAdults(int count) {
    return '$count位成人';
  }

  @override
  String hotelSummaryChildren(int count) {
    return '$count名兒童';
  }

  @override
  String hotelSummaryRooms(int count) {
    return '$count間客房';
  }

  @override
  String hotelSearchGuestCounts(int adults, int children) {
    return '$adults位成人・$children名兒童';
  }

  @override
  String hotelGuestDetailedSummary(int adults, int children, int rooms) {
    return '$adults位成人・$children名兒童・$rooms間客房';
  }

  @override
  String get hotelDetailStayDateLabel => '入住日期 · 退房日期';

  @override
  String get hotelDetailGuestRoomLabel => '入住人數 · 客房';

  @override
  String get hotelDetailAvailableRooms => '可選房型';

  @override
  String hotelDetailRemainingRoomsShort(int count) {
    return '剩餘 $count 間';
  }

  @override
  String hotelDetailMinimumStay(int count) {
    return '最低入住天數$count天';
  }

  @override
  String hotelDetailRoomCapacity(int count) {
    return '可住 $count 人';
  }

  @override
  String hotelDetailRoomBaseOccupancy(int count) {
    return '基礎人數 $count 人';
  }

  @override
  String hotelDetailRoomArea(Object size) {
    return '面積 $size㎡';
  }

  @override
  String hotelDetailBedrooms(int count) {
    return '臥室 $count 間';
  }

  @override
  String hotelDetailBathrooms(int count) {
    return '浴室 $count 間';
  }

  @override
  String hotelDetailBedSummary(Object name, int quantity, Object width) {
    return '$name：$quantity張$width';
  }

  @override
  String get hotelRoomBedUnitDefault => '張';

  @override
  String get hotelRoomBedUnitFuton => '張';

  @override
  String hotelRoomBedSummary(Object name, int quantity, Object unit) {
    return '$name：$quantity$unit';
  }

  @override
  String hotelRoomBedSummaryWithWidth(Object summary, Object width) {
    return '$summary（$width）';
  }

  @override
  String hotelRoomBedWidth(Object width) {
    return '寬${width}cm';
  }

  @override
  String get hotelRoomFacilitiesTitle => '房間設施';

  @override
  String get hotelRoomDescriptionTitle => '房間詳情';

  @override
  String get hotelRoomFacilityGuestRoom => '客房';

  @override
  String get hotelRoomFacilityBathroomAmenities => '浴室設備';

  @override
  String get hotelRoomFacilitySupplies => '備品';

  @override
  String get hotelRoomFacilityLending => '借用品';

  @override
  String get hotelDetailPayableAmount => '應付金額';

  @override
  String hotelDetailTaxNote(int nights, int rooms) {
    return '$nights天 · $rooms間';
  }

  @override
  String get hotelDetailBookNow => '立即預訂';

  @override
  String get hotelDetailUseStayBenefitBookNow => '使用宿泊特典預訂';

  @override
  String get hotelMilesTabLabel => '里程預約';

  @override
  String get hotelDetailOrdinaryBookNow => '普通預訂';

  @override
  String hotelStayBenefitStatusAvailable(Object amount) {
    return '宿泊特典券可用 · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitStatusChecking => '正在確認宿泊特典券可用性';

  @override
  String get hotelStayBenefitStatusInfoUnavailable => '無法確認宿泊特典券可用性';

  @override
  String get hotelStayBenefitStatusDateUnavailable => '目前日期不支援宿泊特典';

  @override
  String get hotelStayBenefitStatusOneNightOnly => '宿泊特典券僅支援 1 晚住宿';

  @override
  String get hotelStayBenefitStatusOneRoomOnly => '宿泊特典券僅支援預訂 1 個房間';

  @override
  String get hotelStayBenefitStatusNoTicket => '暫無可用宿泊特典券';

  @override
  String hotelStayBenefitStatusAmountInsufficient(Object amount) {
    return '宿泊特典券額度不足，目前訂單不可使用 · 最高 ¥$amount';
  }

  @override
  String get hotelStayBenefitOrdinaryBookingTitle => '按普通預訂繼續';

  @override
  String get hotelStayBenefitOrdinaryBookingMessage =>
      '目前條件不可使用宿泊特典券，本次將按普通預訂繼續。';

  @override
  String get hotelStayBenefitOrdinaryBookingConfirm => '繼續普通預訂';

  @override
  String get hotelStayBenefitTicketConfirmTitle => '宿泊特典券';

  @override
  String get hotelStayBenefitTicketChecking => '正在確認可用券';

  @override
  String get hotelStayBenefitTicketNotSelected => '未選擇';

  @override
  String hotelStayBenefitTicketSelected(Object amount, Object ticketNo) {
    return '¥$amount日圓 · $ticketNo';
  }

  @override
  String get hotelStayBenefitNoSuitableTicketTitle => '暫無適合的宿泊特典券';

  @override
  String get hotelStayBenefitNoSuitableTicketMessage =>
      '目前沒有額度大於訂單金額的宿泊特典券，是否繼續預約？';

  @override
  String get hotelStayBenefitNoSuitableTicketConfirm => '繼續預約';

  @override
  String get hotelDetailSelectRoomFirst => '請先選擇房型';

  @override
  String get hotelAssignOccupancyFailed => '房間數量更新失敗，請稍後再試。';

  @override
  String get hotelAssignOccupancyDialogTitle => '提示';

  @override
  String get hotelAssignOccupancyDialogConfirm => '確定';

  @override
  String hotelDetailExtraGuestCount(int count) {
    return '追加料金人數：$count人';
  }

  @override
  String hotelDetailExtraGuestPrice(Object price) {
    return '追加料金：$price';
  }

  @override
  String get hotelDetailBookingComingSoon => '預訂流程稍後接入';

  @override
  String get hotelCurrencyCode => '日圓';

  @override
  String get hotelBookingConfirmTitle => '預訂確認';

  @override
  String get hotelBookingCheckInDate => '入住日期';

  @override
  String get hotelBookingCheckOutDate => '退房日期';

  @override
  String get hotelBookingOfficialBooking => '公寓式酒店 · 按房間預訂';

  @override
  String get hotelBookingSelectedRooms => '已選擇的房型：';

  @override
  String get hotelBookingEditContent => '更改預約內容';

  @override
  String get hotelBookingCouponOff => '優惠券可用';

  @override
  String get hotelBookingCoupons => '優惠券';

  @override
  String hotelBookingCouponsAvailable(int count) {
    return '$count張可用';
  }

  @override
  String get hotelBookingNoCoupons => '暫無可用';

  @override
  String get hotelCouponsTitle => '優惠券';

  @override
  String hotelCouponsOrdinarySegment(int count) {
    return '優惠券 $count';
  }

  @override
  String hotelFundBenefitTicketsSegment(int count) {
    return '宿泊特典 $count';
  }

  @override
  String get hotelCouponsEmpty => '暫無優惠券';

  @override
  String get hotelFundBenefitTicketsEmpty => '暫無宿泊特典券';

  @override
  String get hotelMemberContactsTitle => '常用住宿人';

  @override
  String get hotelMemberContactsEmpty => '暫無常用住宿人。';

  @override
  String get hotelMemberContactsDefault => '預設';

  @override
  String get hotelMemberContactsAddAction => '添加聯絡人';

  @override
  String get hotelMemberContactsEditTitle => '編輯聯絡人';

  @override
  String get hotelMemberContactsSaveAction => '保存';

  @override
  String get hotelMemberContactsRequiredMessage => '請填寫必填項目。';

  @override
  String get hotelMemberContactsSavedMessage => '聯絡人已保存。';

  @override
  String get hotelMemberContactsSaveFailedMessage => '聯絡人保存失敗。';

  @override
  String get hotelMemberContactsCountryLoading => '正在載入國家/地區';

  @override
  String get hotelMemberContactsDeleteAction => '刪除';

  @override
  String get hotelMemberContactsDeleteConfirmTitle => '刪除聯絡人？';

  @override
  String get hotelMemberContactsDeleteConfirmMessage => '刪除後無法恢復此聯絡人。';

  @override
  String get hotelMemberContactsDeletedMessage => '聯絡人已刪除。';

  @override
  String get hotelMemberContactsDeleteFailedMessage => '聯絡人刪除失敗。';

  @override
  String get hotelBookingUseSavedContactAction => '已錄入住客';

  @override
  String get hotelCouponsSelectTitle => '選擇優惠券';

  @override
  String get hotelCouponsClearSelection => '不使用';

  @override
  String hotelCouponsAvailableSegment(int count) {
    return '可用 $count';
  }

  @override
  String hotelCouponsUnavailableSegment(int count) {
    return '不可用 $count';
  }

  @override
  String get hotelCouponTypeDiscount => '折扣券';

  @override
  String get hotelCouponTypeVoucher => '代金券';

  @override
  String get hotelCouponTypeSpecial => '特殊券';

  @override
  String hotelCouponsQuantity(int count) {
    return '$count張';
  }

  @override
  String hotelCouponsValidPeriod(Object begin, Object end) {
    return '$begin - $end';
  }

  @override
  String get hotelCouponSpecialPrimarySuffix => '天';

  @override
  String get hotelCouponSpecialSecondary => '晚';

  @override
  String get hotelFundBenefitTicketAmountCaption => '我的基金宿泊特典';

  @override
  String get hotelFundBenefitTicketNoLabel => '券編號';

  @override
  String get hotelFundBenefitTicketGrantMethodLabel => '發放方式';

  @override
  String get hotelFundBenefitTicketGrantDateLabel => '發放時間';

  @override
  String get hotelFundBenefitTicketUsedDateLabel => '使用時間';

  @override
  String get hotelFundBenefitTicketOrderLabel => '訂單ID';

  @override
  String get hotelFundBenefitTicketGrantMethodSystem => '系統發放';

  @override
  String get hotelFundBenefitTicketGrantMethodManual => '人工發放';

  @override
  String get hotelFundBenefitTicketStatusUnused => '未使用';

  @override
  String get hotelFundBenefitTicketStatusUsed => '已使用';

  @override
  String get hotelFundBenefitTicketStatusVoided => '已作廢';

  @override
  String get hotelFundBenefitTicketStatusUnknown => '未知';

  @override
  String get hotelBookingPaymentTitle => '請選擇付款方式';

  @override
  String get hotelBookingCreditCardPay => '信用卡付款';

  @override
  String get hotelBookingAccountBalancePay => '待機資金付款';

  @override
  String get hotelBookingAccountBalanceLoading => '正在讀取可用餘額';

  @override
  String hotelBookingAccountBalanceAvailable(num balance) {
    return '可用餘額：$balance 日圓';
  }

  @override
  String hotelBookingRegisteredCards(int count) {
    return '$count張已綁定信用卡';
  }

  @override
  String get hotelBookingAddCreditCard => '新增信用卡';

  @override
  String get hotelBookingAlipay => 'Alipay';

  @override
  String get hotelBookingWechatPay => 'WechatPay';

  @override
  String get hotelBookingBookerInfoTitle => '請填寫預約人的資訊';

  @override
  String get hotelBookingRoomGuestInfoTitle => '請填寫房間入住人的資訊';

  @override
  String get hotelBookingGuestName => '入住人姓名';

  @override
  String get hotelBookingLastName => '姓氏';

  @override
  String get hotelBookingFirstName => '名字';

  @override
  String get hotelBookingCountryRegion => '國家/地區';

  @override
  String get hotelBookingEmail => '電子郵件';

  @override
  String get hotelBookingPhoneNumber => '手機號碼';

  @override
  String get hotelBookingAdults => '成人數量';

  @override
  String get hotelBookingChildren => '兒童數量';

  @override
  String get hotelBookingInvoice => '發票';

  @override
  String get hotelBookingUseGuestName => '預設使用預訂人姓名';

  @override
  String get hotelBookingUseBookerInfoForGuest => '使用預訂人資訊';

  @override
  String get hotelBookingInvoiceTitle => '抬頭';

  @override
  String get hotelBookingMessageTitle => '預訂留言';

  @override
  String get hotelBookingMessageHint => '無法保證滿足您的特殊要求，但我們將盡力滿足您的要求';

  @override
  String get hotelBookingConfirmAction => '確認預訂';

  @override
  String get hotelBookingRequiredFieldsMissing => '請填寫預約人的必填資訊。';

  @override
  String get hotelBookingRoomGuestRequiredFieldsMissing => '請填寫每個房間入住人的必填資訊。';

  @override
  String get hotelBookingCreateFailed => '預下單失敗，請稍後再試。';

  @override
  String get hotelPaymentComingSoon => '支付流程稍後接入';

  @override
  String get hotelPaymentPageTitle => '支付';

  @override
  String get hotelPaymentOrderIdLabel => '訂單號';

  @override
  String get hotelPaymentSelectCreditCardTitle => '選擇信用卡';

  @override
  String get hotelPaymentSecureTitle => '信用卡認證';

  @override
  String get hotelPaymentNoCreditCard => '請先新增信用卡。';

  @override
  String get hotelPaymentCreditCardFailed => '信用卡支付失敗，請稍後再試。';

  @override
  String get hotelPaymentCreditCardSuccess => '支付成功，請查看訂單。';

  @override
  String get hotelPaymentNativeConfigMissing => '支付 App 配置缺失。';

  @override
  String get hotelPaymentWechatNotInstalled => '未安裝微信。';

  @override
  String get hotelPaymentAlipayNotInstalled => '未安裝支付寶。';

  @override
  String get hotelPaymentNativePayloadMissing => '無法發起支付，請稍後再試。';

  @override
  String get hotelPaymentNativeFailed => '支付失敗，請稍後再試。';

  @override
  String get hotelPaymentNativeCancelled => '支付已取消。';

  @override
  String get hotelPaymentNativeSuccess => '支付成功，請查看訂單。';

  @override
  String get hotelPaymentAccountBalanceInsufficient => '待機資金餘額小於待支付金額。';

  @override
  String get hotelPaymentAddCreditCardAndPay => '新增信用卡並支付';

  @override
  String get hotelPaymentExitTitle => '支付尚未完成';

  @override
  String get hotelPaymentExitMessage => '關閉此頁面可能會中斷目前支付流程。確定要退出嗎？';

  @override
  String get hotelPaymentExitConfirm => '退出';

  @override
  String get hotelBookingResultAppBarTitle => '預訂結果';

  @override
  String get hotelBookingResultTitle => '您的預訂尚未完成';

  @override
  String get hotelBookingResultSuccessTitle => '預訂成功';

  @override
  String get hotelBookingResultOrderNumber => '預約編號';

  @override
  String get hotelBookingResultPaymentMethod => '支付方式';

  @override
  String get hotelBookingResultPaymentAmount => '支付金額';

  @override
  String get hotelBookingResultNoticeTitle => '請在15分鐘內完成支付';

  @override
  String get hotelBookingResultNotice =>
      '本頁面會從 MR.T Travel 跳轉到支付資訊輸入頁面。點擊下方按鈕後將進入支付資訊輸入流程。若15分鐘內未完成支付，訂單將被取消。';

  @override
  String get hotelBookingServiceProviderFooter => '住宿預訂服務由 MR.T Travel 株式會社提供。';

  @override
  String get hotelBookingResultBackToOrders => '訂單履歷';

  @override
  String get hotelBookingResultPay => '去支付';

  @override
  String get hotelOrdersTitle => '我的訂單';

  @override
  String get hotelOrdersFilterAll => '全部';

  @override
  String get hotelOrdersFilterAwaitingPayment => '待支付';

  @override
  String get hotelOrdersFilterBooked => '已預約';

  @override
  String get hotelOrdersFilterCancelled => '已取消';

  @override
  String get hotelOrdersEmpty => '暫無訂單';

  @override
  String get hotelOrdersLoadMore => '載入更多';

  @override
  String get hotelOrdersOrderNoPrefix => '訂單號 #';

  @override
  String get hotelOrdersAmountLabel => '訂單金額';

  @override
  String get hotelOrdersCheckInLabel => '入住';

  @override
  String get hotelOrdersCheckOutLabel => '退房';

  @override
  String get hotelOrdersRebookAction => '再次預訂';

  @override
  String get hotelOrdersCancelAction => '取消';

  @override
  String get hotelOrdersDetailAction => '查看詳情';

  @override
  String get hotelOrdersRebookComingSoon => '再次預訂流程稍後接入';

  @override
  String get hotelOrdersCancelComingSoon => '取消功能稍後接入';

  @override
  String get hotelOrdersCancelSuccess => '取消成功';

  @override
  String get hotelOrdersCancelFailed => '取消訂單失敗，請稍後再試。';

  @override
  String get hotelOrdersDetailComingSoon => '訂單詳情稍後接入';

  @override
  String get hotelOrderDetailTitle => '訂單詳情';

  @override
  String get hotelOrderDetailBookingTypeRoom => '按房間預訂';

  @override
  String get hotelOrderDetailGuestCountLabel => '住宿人數';

  @override
  String get hotelOrderDetailTotalAmount => '合計金額';

  @override
  String get hotelOrderDetailCheckInGuide => '入住指南';

  @override
  String get hotelOrderDetailNoGuide => '暫無入住指南';

  @override
  String get hotelOrderDetailGatePassword => '大門密碼';

  @override
  String get hotelOrderDetailCopy => '複製';

  @override
  String get hotelOrderDetailCopied => '已複製';

  @override
  String get hotelOrderDetailBookerInfo => '預約者資訊';

  @override
  String get hotelOrderDetailGuestInfo => '入住者資訊';

  @override
  String hotelOrderDetailGuestBadge(Object count) {
    return '$count名';
  }

  @override
  String get hotelOrderDetailCustomerName => '顧客名';

  @override
  String get hotelOrderDetailNationality => '國家/地區';

  @override
  String get hotelOrderDetailEmail => '信箱';

  @override
  String get hotelOrderDetailPhone => '電話號碼';

  @override
  String get hotelOrderDetailCreatedAt => '建立時間';

  @override
  String get hotelOrderDetailAdult => '成人';

  @override
  String get hotelOrderDetailRoomNumber => '房間號';

  @override
  String get hotelOrderDetailLocation => '位置';

  @override
  String get hotelOrderDetailCancelPolicy => '取消政策';

  @override
  String get hotelOrderDetailPayNow => '立即支付';

  @override
  String get hotelOrderDetailRefundRequest => '申請退款';

  @override
  String get hotelOrderDetailNotCheckedIn => '未入住';

  @override
  String get hotelOrderDetailCheckedIn => '已入住';

  @override
  String get hotelOrderDetailMoreComingSoon => '更多操作稍後接入';

  @override
  String get hotelOrderDetailMoreMenuTitle => '更多操作';

  @override
  String get hotelOrderDetailPaymentComingSoon => '支付流程稍後接入';

  @override
  String get hotelOrderDetailRefundComingSoon => '退款流程稍後接入';

  @override
  String get hotelOrderDetailPaymentInfo => '訂單支付資訊';

  @override
  String get hotelOrderDetailOrderTime => '下單時間';

  @override
  String get hotelOrderDetailOrderStatus => '訂單狀態';

  @override
  String get hotelOrderDetailCouponDiscount => '優惠金額';

  @override
  String get hotelOrderDetailCouponUnused => '未使用優惠券';

  @override
  String hotelOrderDetailStayBenefitDiscount(Object amount, Object ticketNo) {
    return '宿泊特典・$amount（$ticketNo）';
  }

  @override
  String get hotelOrderDetailPaidAmount => '支付金額';

  @override
  String get hotelOrderDetailPaymentStatus => '支付狀態';

  @override
  String get hotelOrderDetailReceiptTitle => '領收書';

  @override
  String get hotelOrderInvoiceReceiptTitleLabel => '領收書・宛名';

  @override
  String get hotelOrderInvoiceEmailLabel => '請輸入信箱地址';

  @override
  String get hotelOrderInvoiceDownloadAction => '下載';

  @override
  String get hotelOrderInvoiceValidationMessage => '請填寫領收書宛名和信箱地址。';

  @override
  String get hotelOrderInvoiceRequested => '領收書請求已提交。';

  @override
  String get hotelOrderInvoiceFailed => '領收書下載失敗，請稍後再試。';

  @override
  String get hotelOrderDetailBookingComment => '預訂留言資訊';

  @override
  String get hotelOrderDetailRoomGuestCount => '房間入住人數';

  @override
  String get hotelPaymentStatusNotPaid => '待支付';

  @override
  String get hotelPaymentStatusInvalidPaid => '支付無效';

  @override
  String get hotelPaymentStatusPartialPay => '部分付款';

  @override
  String get hotelPaymentStatusPaid => '支付完成';

  @override
  String get hotelPaymentStatusOverpaid => '超額付款';

  @override
  String get hotelPaymentStatusNotRefunded => '未退款';

  @override
  String get hotelPaymentStatusRefunding => '退款中';

  @override
  String get hotelPaymentStatusPartialRefunded => '部分退款處理中';

  @override
  String get hotelPaymentStatusRefunded => '退款完成';

  @override
  String get hotelDetailNoRooms => '暫無可訂房型';

  @override
  String get hotelDetailFacilities => '設施設備';

  @override
  String get hotelFeatureDetailsLink => '詳情';

  @override
  String get hotelDetailDescription => '房源詳情';

  @override
  String get hotelDetailSurrounding => '周邊環境';

  @override
  String get hotelDetailTravel => '出行資訊';

  @override
  String get hotelDetailCheckInGuide => '入住指南';

  @override
  String get hotelDetailPolicy => '房屋守則';

  @override
  String get hotelDetailRefundPolicy => '取消政策';

  @override
  String get hotelDetailCheckInTime => '入住/退房時間';

  @override
  String hotelDetailCheckInAfter(Object time) {
    return '$time 後入住';
  }

  @override
  String hotelDetailCheckOutBefore(Object time) {
    return '$time 前退房';
  }

  @override
  String get hotelDetailContact => '聯絡電話';

  @override
  String get hotelDetailShowMoreAction => '查看更多';

  @override
  String get hotelDetailAddress => '位置';

  @override
  String get hotelMapAppPickerTitle => '請選擇';

  @override
  String get hotelMapAppNotInstalled => '未安裝該應用程式。';

  @override
  String hotelDetailPerStay(int nights) {
    return ' / $nights晚';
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
  String get hotelDiscountDetailTitle => '折扣詳情';

  @override
  String get hotelDiscountDetailOriginalPrice => '原價';

  @override
  String get hotelDiscountDetailDiscount => '折扣';

  @override
  String get hotelDiscountDetailFinalPrice => '折扣後價格';

  @override
  String get hotelDiscountDetailBookAction => '預訂';

  @override
  String get hotelDiscountDetailLoadFailed => '折扣詳情載入失敗。';

  @override
  String hotelResultsCount(int count) {
    return '$count個住宿';
  }

  @override
  String get hotelUnnamedProperty => '酒店';

  @override
  String get hotelUnavailable => '暫不可訂';

  @override
  String get hotelPriceAsk => '價格待確認';

  @override
  String get hotelPricePerNight => ' 起 / 晚';

  @override
  String hotelCardMeta(Object location, int count) {
    return '$location · 最大住宿人數 $count';
  }

  @override
  String hotelRemainingRooms(int count) {
    return '剩餘 $count 間';
  }

  @override
  String hotelRemainingRoomsFew(int count) {
    return '僅剩餘：$count間';
  }

  @override
  String get hotelRemainingRoomsMany => '剩餘4間房以上';

  @override
  String hotelRemainingBuildingsFew(int count) {
    return '剩餘 $count 棟';
  }

  @override
  String get hotelRemainingBuildingsMany => '剩餘4棟以上';

  @override
  String get hotelBuildingTypeApartment => '公寓型';

  @override
  String get hotelBuildingTypeMachiya => '町屋';

  @override
  String get hotelBuildingTypeTownhouse => '聯排別墅';

  @override
  String get hotelNoRooms => '無空房';

  @override
  String get hotelRefreshFailed => '重新整理失敗，已保留上次結果。';

  @override
  String get hotelLoadFailed => '酒店列表載入失敗。';

  @override
  String get hotelEmptyResults => '目前條件下沒有可顯示的酒店。';

  @override
  String get discussionTabHeadline => '投資討論板塊（框架）';

  @override
  String get discussionTabSubtitle => '類似留言板的互動區，後續支援回覆、按讚、置頂與審核。';

  @override
  String get discussionTabReplyAction => '回覆';

  @override
  String get kizunarkSubtitle => '投資者社群';

  @override
  String get kizunarkInvestorOnlyNotice => '僅限投資者發文及留言';

  @override
  String get kizunarkComposePlaceholder => '分享你的投資觀點...';

  @override
  String get kizunarkAssociateFundAction => '關聯基金';

  @override
  String get kizunarkAssociateFundSheetTitle => '選擇關聯的基金';

  @override
  String get kizunarkAssociateFundEmpty => '目前沒有可關聯的運用中基金。';

  @override
  String get kizunarkPostAction => '發佈';

  @override
  String get kizunarkReplyPlaceholder => '輸入留言...';

  @override
  String get kizunarkReplySendAction => '送出';

  @override
  String get kizunarkJustNow => '剛剛';

  @override
  String kizunarkTimeMinutesAgo(int count) {
    return '$count分鐘前';
  }

  @override
  String kizunarkTimeHoursAgo(int count) {
    return '$count小時前';
  }

  @override
  String get kizunarkFallbackDisplayName => '投資者**';

  @override
  String get kizunarkFallbackHandle => 'user***@';

  @override
  String get kizunarkInvestorBadge => '投資者';

  @override
  String get kizunarkPostSuccessNotice => '發佈成功！';

  @override
  String get kizunarkReplySuccessNotice => '留言已送出！';

  @override
  String get kizunarkSendFailedDialogTitle => '發送失敗';

  @override
  String get kizunarkSendFailedDraftSavedMessage => '發送失敗，已經保存到草稿箱。';

  @override
  String get kizunarkSendFailedRetryAction => '再次發送';

  @override
  String kizunarkSendingQueueTitle(int count) {
    return '正在發送 $count 個帖子...';
  }

  @override
  String get kizunarkDeleteAction => '刪除';

  @override
  String get kizunarkDeleteConfirmTitle => '確認刪除這則留言？';

  @override
  String get kizunarkDeleteConfirmBody => '刪除後無法復原。';

  @override
  String get kizunarkDeleteCancelAction => '取消';

  @override
  String get kizunarkDeleteConfirmAction => '刪除';

  @override
  String get kizunarkDeleteSuccessNotice => '留言已刪除。';

  @override
  String get kizunarkDeleteFailedNotice => '刪除留言失敗，請稍後再試。';

  @override
  String get kizunarkCopyAction => '複製';

  @override
  String get kizunarkCopySuccessNotice => '訊息已複製。';

  @override
  String get kizunarkMenuCancelAction => '取消';

  @override
  String get kizunarkLoginRequiredToPost => '發文與留言需要先登入';

  @override
  String get kizunarkGuestLoginPrompt => '如需留言，請登入或註冊。';

  @override
  String get kizunarkEmptyState => '還沒有貼文，來發起第一則討論吧。';

  @override
  String get kizunarkEntryTitle => '分享投資話題';

  @override
  String get kizunarkEntrySubtitle => '可以附加關聯基金和圖片';

  @override
  String get kizunarkComposeSheetTitle => '建立貼文';

  @override
  String get kizunarkComposeCloseAction => '取消';

  @override
  String get kizunarkComposeAuthorLabel => '你的投資話題';

  @override
  String get kizunarkComposeDraftAction => '草稿';

  @override
  String get kizunarkComposeDeleteDraftAction => '刪除';

  @override
  String get kizunarkComposeSaveDraftAction => '儲存草稿';

  @override
  String get kizunarkDraftListTitle => '草稿';

  @override
  String get kizunarkDraftEmptyState => '暫無草稿';

  @override
  String get kizunarkDraftLoadError => '草稿讀取失敗';

  @override
  String get kizunarkDraftDeleteAction => '刪除';

  @override
  String get kizunarkDraftDeleteConfirmTitle => '刪除草稿？';

  @override
  String get kizunarkDraftDeleteConfirmBody => '刪除後無法復原。';

  @override
  String get kizunarkDraftImageOnlyLabel => '圖片草稿';

  @override
  String get kizunarkDraftPostTypeLabel => '留言';

  @override
  String get kizunarkDraftReplyTypeLabel => '回覆';

  @override
  String get kizunarkDraftThreadUnavailableNotice => '原留言暫時無法開啟，請重新整理後重試。';

  @override
  String get kizunarkComposeAudienceEveryone => '每個人';

  @override
  String get kizunarkComposeReplyPermissionEveryone => '所有人可以回覆';

  @override
  String get kizunarkAddImageAction => '新增圖片';

  @override
  String kizunarkImageCounter(int count) {
    return '$count / 4';
  }

  @override
  String get kizunarkReplySheetTitle => '建立回覆';

  @override
  String kizunarkReplyAuthorLabel(String name) {
    return '回覆 $name';
  }

  @override
  String get kizunarkReplyTargetLabel => '回覆對象';

  @override
  String kizunarkRepliesTitle(int count) {
    return '$count 則回覆';
  }

  @override
  String get kizunarkRepliesSectionTitle => '回覆';

  @override
  String get kizunarkWriteReplyAction => '寫回覆';

  @override
  String get investmentTabHeadline => '投資相關模組（框架）';

  @override
  String get investmentTabSubtitle => '後續承接產品列表、持倉、申購贖回、帳單等能力。';

  @override
  String get investmentTabPortfolioLabel => '持倉项目';

  @override
  String get investmentTabWatchlistLabel => '關注列表';

  @override
  String get profileTabHeadline => '個人中心（框架）';

  @override
  String get profileTabSubtitle => '管理帳號資料、詳細資訊錄入、偏好設定與會員狀態。';

  @override
  String get settingsTabHeadline => '設定';

  @override
  String get settingsTabSubtitle => '帳號、安全、法定文件與偏好設定將在此統一管理。';

  @override
  String get homeMenuNews => '新聞 / 專欄';

  @override
  String get homeMenuAbout => '關於我們';

  @override
  String get homeMenuRegister => '註冊會員';

  @override
  String get homeMenuJapanese => 'JP';

  @override
  String get homeMenuEnglish => 'EN';

  @override
  String get menuTitle => '選單';

  @override
  String get menuSectionAccount => '帳戶';

  @override
  String get menuSectionSecurity => '安全性';

  @override
  String get menuSectionDocsTax => '文件・稅務';

  @override
  String get menuSectionPreferences => '設定';

  @override
  String get menuSectionSupport => '客服支援';

  @override
  String get menuItemTheme => '主題';

  @override
  String get menuItemEditProfile => '會員資訊';

  @override
  String get memberProfileBankAccounts => '提領帳戶';

  @override
  String get memberProfileOverviewTitle => '會員基本情報';

  @override
  String get memberProfileOverviewStatusEmailUnbound => '未綁定電子郵件';

  @override
  String get memberProfileOverviewStatusIncomplete => '未完成';

  @override
  String get memberProfileOverviewStatusUnverified => '未驗證';

  @override
  String get memberProfileOverviewStatusPending => '待審核';

  @override
  String get memberProfileOverviewStatusFailed => '驗證失敗';

  @override
  String get memberProfileOverviewStatusVerified => '已驗證';

  @override
  String get memberProfileOverviewUnverifiedTitle => '立即完成本人驗證（約3分鐘）';

  @override
  String get memberProfileOverviewUnverifiedMessage =>
      '完成本人驗證後，即可使用3,000 日圓投資金開始投資。';

  @override
  String get memberProfileOverviewFailedTitle => '驗證失敗';

  @override
  String get memberProfileOverviewFailedMessage => '請重新進入會員資料填寫流程並再次驗證。';

  @override
  String get memberProfileOverviewStartIntakeAction => '前往資料填寫';

  @override
  String get commonEditText => '編輯';

  @override
  String get commonReplaceText => '更換';

  @override
  String get menuItemBankSettings => '提領帳戶管理';

  @override
  String get menuItemCreditCardSettings => '信用卡管理';

  @override
  String get creditCardListTitle => '信用卡管理';

  @override
  String get creditCardManagementSubtitle => '管理用於住宿預訂付款的信用卡';

  @override
  String get creditCardSettingsTitle => '新增信用卡';

  @override
  String get creditCardAddAction => '新增信用卡';

  @override
  String get creditCardRegisteredSectionTitle => '已綁定信用卡';

  @override
  String get creditCardAddSectionTitle => '卡片資訊';

  @override
  String get creditCardNoRegistered => '暫無已綁定的信用卡。';

  @override
  String get creditCardMaskedCardFallback => '信用卡資訊';

  @override
  String get creditCardDefaultChip => '預設';

  @override
  String get creditCardNumberLabel => '卡號';

  @override
  String get creditCardHolderLabel => '持卡人';

  @override
  String get creditCardExpiryLabel => '有效期限';

  @override
  String get creditCardMonthHint => 'Month';

  @override
  String get creditCardYearHint => 'Year';

  @override
  String get creditCardCvvLabel => 'CVV';

  @override
  String get creditCardBankContactHint => '請輸入銀行登記電子郵件或電話號碼';

  @override
  String get creditCardBankEmailLabel => '銀行登記電子郵件';

  @override
  String get creditCardIntlCodeLabel => '國際區號';

  @override
  String get creditCardMobileLabel => '銀行登記手機號碼';

  @override
  String get creditCardDefaultPaymentLabel => '預設付款方式，將用於之後的訂單付款。';

  @override
  String get creditCardBackAction => '返回';

  @override
  String get creditCardSaveAction => '儲存卡片資訊';

  @override
  String get creditCardSaved => '卡片資訊已儲存。';

  @override
  String get creditCardDeleteAction => '刪除';

  @override
  String get creditCardDeleteConfirmTitle => '刪除信用卡？';

  @override
  String get creditCardDeleteConfirmBody => '此卡片將從已儲存的付款方式中移除。';

  @override
  String get creditCardDeleted => '卡片資訊已刪除。';

  @override
  String get creditCardDeleteFailed => '卡片資訊刪除失敗。';

  @override
  String get creditCardValidationRequired => '請填寫卡片資訊和聯絡方式。';

  @override
  String get creditCardTokenKeyMissing => '卡片驗證 Key 尚未設定。';

  @override
  String get creditCardTokenFailed => '無法驗證卡片資訊。';

  @override
  String get creditCardPreviewCardHolder => 'Card Holder';

  @override
  String get creditCardPreviewFullName => 'FULL NAME';

  @override
  String get creditCardPreviewExpires => 'Expires';

  @override
  String get creditCardPreviewUnknown => 'Unknown';

  @override
  String get menuItemChangePassword => '變更密碼';

  @override
  String get menuItemTwoFactor => '雙重驗證';

  @override
  String get settingsTwoFactorDescription => '管理電子郵件和手機號碼的驗證狀態。';

  @override
  String get settingsEmailVerificationTitle => '電子郵件驗證';

  @override
  String get settingsPhoneVerificationTitle => '手機號碼驗證';

  @override
  String get settingsFaceVerificationTitle => '人臉驗證';

  @override
  String get settingsVerificationStatusVerified => '已驗證';

  @override
  String get settingsVerificationStatusUnverified => '未驗證';

  @override
  String get settingsVerificationEmailLabel => '已驗證電子郵件';

  @override
  String get settingsVerificationPhoneLabel => '已驗證號碼';

  @override
  String get settingsVerificationLastUpdatedLabel => '最近驗證';

  @override
  String get settingsEmailVerificationDescription =>
      '向目前電子郵件發送驗證碼，並更新電子郵件驗證狀態。';

  @override
  String get settingsCurrentEmailLabel => '目前電子郵件';

  @override
  String get settingsEmailUnavailable => '尚未登記電子郵件。';

  @override
  String get settingsEmailVerificationInputDescription =>
      '請輸入用於驗證的電子郵件，並發送驗證碼。';

  @override
  String get settingsEmailAutoFillHint => '請輸入電子郵件中的驗證碼以完成驗證。';

  @override
  String get settingsEmailVerifyAction => '驗證電子郵件';

  @override
  String get settingsEmailCodeRequired => '請先輸入驗證碼。';

  @override
  String get settingsEmailCodeSent => '驗證碼已發送。';

  @override
  String get settingsEmailVerificationSuccess => '電子郵件驗證完成。';

  @override
  String get settingsEmailVerifiedReadonlyDescription => '已驗證的電子郵件無法在此頁面修改。';

  @override
  String get settingsPhoneVerificationDescription =>
      '向目前已登記的手機號碼發送一次性驗證碼，並在本裝置更新驗證狀態。';

  @override
  String get settingsCurrentPhoneLabel => '目前手機號碼';

  @override
  String get settingsPhoneUnavailable => '尚未登記手機號碼。';

  @override
  String get settingsPhoneVerificationPhoneMissing => '請先到會員資料中登記手機號碼。';

  @override
  String get settingsPhoneVerificationInputDescription =>
      '請輸入用於驗證的手機號碼，並發送一次性驗證碼。';

  @override
  String get settingsPhoneAutoFillHint => '在支援的裝置上，簡訊驗證碼會作為自動填寫候選顯示。';

  @override
  String get settingsPhoneVerifyAction => '驗證手機號碼';

  @override
  String get settingsPhoneCodeRequired => '請先輸入驗證碼。';

  @override
  String get settingsPhoneCodeSent => '驗證碼已發送。';

  @override
  String get settingsPhoneVerificationSuccess => '手機號碼驗證完成。';

  @override
  String get settingsFaceVerificationDescription =>
      '作為安全中心的人臉驗證設定，會在目前裝置啟用人臉驗證。設定完成後，可用於敏感操作時的身分確認。';

  @override
  String get settingsFaceVerificationUploadTitle => '上傳自拍照';

  @override
  String get settingsFaceVerificationUploadDescription =>
      '上傳用於本人確認的自拍照後，會自動啟動人臉辨識，也可以在本頁手動再次執行。';

  @override
  String get settingsFaceVerificationSelfieTitle => '本人確認自拍照';

  @override
  String get settingsFaceVerificationSelfieDescription =>
      '請正對鏡頭拍攝，並確保完整臉部清晰可見。';

  @override
  String get settingsFaceVerificationReverifyAction => '重新驗證';

  @override
  String get menuItemAnnualReport => '年度交易報告';

  @override
  String get menuItemContractList => '契約書面一覽';

  @override
  String get menuItemMyNumber => 'My Number 管理';

  @override
  String get menuItemLanguage => '語言';

  @override
  String get settingsFontSizeTitle => '字體大小';

  @override
  String get settingsFontSizeNormal => '普通';

  @override
  String get settingsFontSizeLarge => '大';

  @override
  String get menuThemeSystem => '跟隨系統';

  @override
  String get menuThemeLight => '淺色';

  @override
  String get menuThemeDark => '深色';

  @override
  String get menuItemFaqHelp => '常見問題';

  @override
  String get menuItemChatSupport => '線上客服';

  @override
  String get menuItemContactUs => '聯絡我們';

  @override
  String get menuItemOperatingCompany => '關於營運公司';

  @override
  String get settingsContactTitle => '聯絡我們';

  @override
  String get settingsContactDescription => '如果您有任何問題或意見，歡迎透過以下表單與我們聯絡。';

  @override
  String get settingsContactNameLabel => '姓名';

  @override
  String get settingsContactKanaLabel => '片假名';

  @override
  String get settingsContactKanaFamilySegment => '姓';

  @override
  String get settingsContactKanaGivenSegment => '名';

  @override
  String get settingsContactEmailLabel => '電子郵件地址';

  @override
  String get settingsContactEmailHint => 'example@mail.com';

  @override
  String get settingsContactCategoryLabel => '諮詢類別';

  @override
  String get settingsContactCategoryPlaceholder => '請選擇';

  @override
  String get settingsContactCategoryInvestment => '關於出資與投資';

  @override
  String get settingsContactCategoryAccount => '關於帳號與登入';

  @override
  String get settingsContactCategoryWallet => '關於分配金與入出金';

  @override
  String get settingsContactCategoryEkyc => '關於身分驗證（eKYC）';

  @override
  String get settingsContactCategoryOther => '其他';

  @override
  String get settingsContactMessageLabel => '諮詢內容';

  @override
  String get settingsContactMessageHint => '請輸入您的諮詢內容';

  @override
  String get settingsContactConfirmAction => '確認';

  @override
  String get settingsContactConfirmTitle => '確認送出內容';

  @override
  String get settingsContactSubmitAction => '送出';

  @override
  String get settingsContactSubmitSuccess => '已收到您的諮詢。';

  @override
  String get settingsContactSuccessTitle => '已收到您的諮詢';

  @override
  String get settingsContactSuccessBody =>
      '感謝您的聯絡。\n我們已發送確認郵件，請留意查收。\n確認內容後，原則上會在3個工作日內回覆。';

  @override
  String get settingsContactSuccessBackAction => '返回首頁';

  @override
  String get settingsContactPhoneSectionTitle => '電話諮詢';

  @override
  String get settingsContactPhoneHours => '受理時間：平日 10:00～18:00（週末及國定假日除外）';

  @override
  String get settingsContactCallFailed => '無法開啟電話應用程式。';

  @override
  String get settingsCompanyMailFailed => '無法開啟郵件應用程式。';

  @override
  String get settingsContactValidationName => '請輸入姓與名。';

  @override
  String get settingsContactValidationKana => '請輸入片假名姓名。';

  @override
  String get settingsContactValidationEmail => '請輸入有效的電子郵件地址。';

  @override
  String get settingsContactValidationCategory => '請選擇諮詢類別。';

  @override
  String get settingsContactValidationMessage => '請輸入諮詢內容。';

  @override
  String get settingsOperatingCompanyTitle => '營運公司';

  @override
  String get settingsContractListDescription => '可查看已出資專案對應的契約書面與報告書。';

  @override
  String get settingsContractListEmptyState => '暫無可顯示的契約書面。';

  @override
  String settingsContractListPdfCount(Object count) {
    return 'PDF $count件';
  }

  @override
  String settingsContractListDocumentTypeCount(Object count) {
    return '書面 $count類';
  }

  @override
  String get settingsContractListLatestUpdatedLabel => '最近更新';

  @override
  String get settingsContractListPendingLabel => 'PDF 準備中';

  @override
  String get settingsContractDetailTitle => '契約書面';

  @override
  String get settingsContractDetailRelatedFilesTitle => '相關 PDF';

  @override
  String get settingsContractDetailMissingProject => '找不到此契約書面資訊。';

  @override
  String get settingsContractProjectFilesTitle => '專案文件';

  @override
  String get settingsContractApplicationFilesTitle => '申請紀錄文件';

  @override
  String settingsContractApplicationStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      's0': '已提交申請',
      's1': '購買遭拒',
      's2': '已通過，待財務確認入帳',
      's3': '已確認入帳',
      's4': '已失效',
      's5': '使用者已撤銷',
      'other': '狀態未知',
    });
    return '$_temp0';
  }

  @override
  String get settingsContractDetailNoPdfAvailable => '目前沒有可查看的 PDF。';

  @override
  String get settingsCompanyTradeNameLabel => '商號';

  @override
  String get settingsCompanyLicenseNumberLabel => '許可編號';

  @override
  String get settingsCompanyLicenseTypeLabel => '許可類型';

  @override
  String get settingsCompanyRepresentativeLabel => '代表者';

  @override
  String get settingsCompanyHeadOfficeLabel => '總公司';

  @override
  String get settingsCompanyTelLabel => '電話';

  @override
  String get settingsCompanyEmailLabel => '電子郵件';

  @override
  String get settingsCompanyEstablishedLabel => '成立時間';

  @override
  String get settingsCompanyBusinessLabel => '主要業務';

  @override
  String get settingsCompanyManagerLabel => '業務管理者';

  @override
  String get settingsCompanyRelatedLinksTitle => '相關連結';

  @override
  String get settingsCompanyLinkMileageTerms => '宿主優待與宿主里程服務使用條款';

  @override
  String get settingsCompanyLinkTerms => '使用條款';

  @override
  String get settingsCompanyLinkPrivacy => '隱私權政策';

  @override
  String get settingsCompanyLinkSolicitation => '招攬方針';

  @override
  String get settingsCompanyLinkAntiSocial => '反社會勢力對應';

  @override
  String get menuVersionFootnote => 'StellaVia v1.0.0 ・ 不動產特定共同事業 第XXX號';

  @override
  String get menuDeleteAccountAction => '刪除帳戶（退會）';

  @override
  String get settingsDeleteAccountSupportTitle => '刪除帳戶';

  @override
  String get settingsDeleteAccountSupportMessage =>
      '如需註銷帳戶，請在「聯絡我們」頁面傳送訊息，說明您希望註銷帳戶。';

  @override
  String get menuDeleteAccountConfirmTitle => '確認刪除帳戶？';

  @override
  String get menuDeleteAccountConfirmBody => '此操作不可撤銷。實際退會申請功能會在後續接入。';

  @override
  String get menuDeleteAccountComingSoon => '退會申請功能會在後續實作中接入。';

  @override
  String menuFeatureComingSoon(Object feature) {
    return '$feature 會在後續實作中接入。';
  }

  @override
  String get settingsLogoutConfirmTitle => '確認登出？';

  @override
  String get settingsLogoutConfirmBody => '登出後需要重新登入才能繼續使用目前帳戶。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsLotteryTitle => '抽籤結果';

  @override
  String get notificationsLotterySubtitle => '接入 API 後，抽籤結果與入金提醒會顯示在這裡。';

  @override
  String get notificationsSystemTitle => '系統通知';

  @override
  String get notificationsSystemSubtitle => '維護、報表與法規相關通知。';

  @override
  String get notificationsTabImportant => '重要';

  @override
  String get notificationsTabGeneral => '通知';

  @override
  String get notificationsMarkAllRead => '全部已讀';

  @override
  String get notificationsNewsPushLabel => '接收新聞通知';

  @override
  String notificationsMarkAllReadDone(int count) {
    return '已將 $count 則設為已讀。';
  }

  @override
  String get notificationsAllReadAlreadyDone => '沒有未讀通知。';

  @override
  String get notificationsEmptyImportant => '暫無重要通知。';

  @override
  String get notificationsEmptyGeneral => '暫無通知。';

  @override
  String get notificationsEmptyGuest => '登入後可查看通知。';

  @override
  String get notificationsLoginRequired => '需要先登入。';

  @override
  String get notificationsDetailNoContent => '暫無詳細內容。';

  @override
  String get notificationsDetailClose => '關閉';

  @override
  String get homeLogout => '登出';

  @override
  String get uiErrorRequestFailed => '請求失敗，請稍後重試';

  @override
  String get uiErrorNetworkUnavailable => '網路連線異常，請稍後重試';

  @override
  String get uiErrorNetworkAccessDenied => '無法存取網路，請檢查網路連線或系統設定。';

  @override
  String get uiErrorAuthExpired => '登入狀態已失效，請重新登入';

  @override
  String get uiErrorForbidden => '暫無權限存取該資源';

  @override
  String get uiErrorServerUnavailable => '服務暫時不可用，請稍後重試';

  @override
  String get languageFollowSystem => '跟隨系統';

  @override
  String get languageChinese => '簡體中文';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageJapanese => '日本語';

  @override
  String get fundDetailEstimatedYieldAnnualLabel => '預計收益率（年化）';

  @override
  String get fundDetailYieldDisclaimer => '※ 為預估值，不保證收益';

  @override
  String get fundDetailKeyFactsTitle => '基本資訊';

  @override
  String get fundDetailScheduleTitle => '募集・運用日程';

  @override
  String get fundDetailTargetAmountLabel => '目標金額';

  @override
  String get fundDetailInvestmentUnitLabel => '投資單位';

  @override
  String get fundDetailMaximumInvestmentPerPersonLabel => '每人可投資上限金額';

  @override
  String get fundDetailFundTotalLabel => '募集金額';

  @override
  String get fundDetailOfferCategoryLabel => '募集種別';

  @override
  String get fundDetailRemainingDaysLabel => '剩餘日數';

  @override
  String get fundDetailMinimumInvestmentLabel => '最低投資額';

  @override
  String get fundDetailDividendLabel => '分配';

  @override
  String get fundDetailDistributionDateLabel => '配當日';

  @override
  String get fundDetailLotteryDateLabel => '抽籤日';

  @override
  String get fundDetailOfferingTargetsLabel => '募集對象';

  @override
  String get fundDetailPreferredStructureTitle => '優先/劣後結構';

  @override
  String get fundDetailSeniorInvestmentLabel => '優先出資';

  @override
  String get fundDetailJuniorInvestmentLabel => '劣後出資';

  @override
  String get fundDetailPropertyInfoTitle => '物件資訊';

  @override
  String get fundDetailLocationLabel => '所在地';

  @override
  String get fundDetailPropertyTypeLabel => '類型';

  @override
  String get fundDetailStructureLabel => '結構';

  @override
  String get fundDetailBuiltYearLabel => '竣工';

  @override
  String get fundDetailCoolingOffLabel => '冷靜期';

  @override
  String get fundDetailCoolingOffDefault => '自書面交付次日起8日內';

  @override
  String get fundDetailMapClose => '關閉';

  @override
  String get fundDetailMapDestination => '目的地';

  @override
  String get fundDetailMapCurrentLocation => '現在地';

  @override
  String get fundDetailMapDirections => '路線';

  @override
  String get fundDetailMapOpenMapApp => '開啟地圖 App';

  @override
  String get fundDetailMapCancel => '取消';

  @override
  String get fundDetailMapPermissionDenied => '未授予定位權限。';

  @override
  String get fundDetailMapUnavailable => '無法取得地圖資訊。';

  @override
  String get fundDetailContractOverviewTitle => '契約概要（法定記載事項）';

  @override
  String get fundDetailContractTypeLabel => '契約形式';

  @override
  String get fundDetailContractTypeValue => '匿名組合型';

  @override
  String get fundDetailTargetPropertyTypeLabel => '目標不動產種類';

  @override
  String get fundDetailAppraisalValueLabel => '不動產估價';

  @override
  String get fundDetailAcquisitionPriceLabel => '預計取得價格';

  @override
  String get fundDetailOfferPeriodLabel => '募集期間';

  @override
  String get fundDetailOperationStartLabel => '預計運用開始日';

  @override
  String get fundDetailOperationEndLabel => '預計運用結束日';

  @override
  String get fundDetailOperatorInfoTitle => '營運方資訊';

  @override
  String get fundDetailOperatorCompanyLabel => '營運公司';

  @override
  String get fundDetailPermitNumberLabel => '許可編號';

  @override
  String get fundDetailRepresentativeLabel => '代表人';

  @override
  String get fundDetailCompanyAddressLabel => '所在地';

  @override
  String get fundDetailOperatorCapitalLabel => '資本金';

  @override
  String get fundDetailOperatorEstablishedLabel => '設立';

  @override
  String get fundDetailOperatorBusinessStartLabel => '事業開始申報';

  @override
  String get fundDetailDocumentsTitle => '相關書面';

  @override
  String get fundDetailDocumentReady => '點擊查看';

  @override
  String fundDetailDocumentMultipleReady(int count) {
    return '$count份PDF';
  }

  @override
  String get fundDetailDocumentSelectTitle => '選擇書面';

  @override
  String fundDetailDocumentPickerItem(int index) {
    return '書面 $index';
  }

  @override
  String get fundDetailDocumentUnavailable => '未配置書面連結';

  @override
  String get fundDetailPropertyPreviewBadge => '物件預覽';

  @override
  String get fundDetailCommentsTitle => '投資者聲音（KIZUNARK）';

  @override
  String get fundDetailCommentsPlaceholder => '評論功能本次暫不實作，後續只接 UI 行為。';

  @override
  String get fundDetailCommentsPreviewAvatar => '佐';

  @override
  String get fundDetailCommentsPreviewUser => '佐藤**';

  @override
  String get fundDetailCommentsPreviewTime => '2小時前';

  @override
  String get fundDetailCommentsPreviewBody =>
      '白馬專案看起來需求穩定。預計分配率 1.5%～14.6% 區間較大，但若出售收益理想，回報空間也會更高。';

  @override
  String get fundDetailCommentsPreviewReplyCount => '3';

  @override
  String get fundDetailCommentsMoreAction => '在 KIZUNARK 查看更多';

  @override
  String get fundDetailFinancialStatusAction => '查看營運方財務狀況 →';

  @override
  String get fundDetailFinancialStatusToast => '財務狀況頁面會在後續實作中接入。';

  @override
  String get fundDetailInvestAction => '投資';

  @override
  String get fundDetailDemoAction => '模擬投資';

  @override
  String get fundDetailWaitNotice => '請等待募集開始。';

  @override
  String fundDetailWaitUntil(String start) {
    return '請等待募集開始。\n募集開始時間：$start';
  }

  @override
  String get fundDetailUnavailableAction => '當前不可申請';

  @override
  String get fundDetailApplyComingSoonToast => '申購流程會在下一步實作中接入。';

  @override
  String get fundApplyPreviewHint => '目前為範例預覽，不會提交實際投資申請。';

  @override
  String get fundApplyTitle => '投資申請';

  @override
  String get fundApplyDocs => '確認文件';

  @override
  String get fundApplyUnits => '份數';

  @override
  String get fundApplyReview => '確認';

  @override
  String get fundApplyDone => '完成';

  @override
  String get fundApplyReadTitle => '請確認以下文件';

  @override
  String get fundApplyReadBody => '申請前請閱讀並確認以下所有文件，然後勾選同意。';

  @override
  String get fundApplyRead => '已確認';

  @override
  String get fundApplyUnread => '未確認';

  @override
  String get fundApplyReviewed => '已閱讀並確認';

  @override
  String get fundApplyRisk => '主要風險';

  @override
  String get fundApplyRiskBody => '存在本金損失風險，收益會隨房地產市場等因素波動。提前出售需有買家接手。';

  @override
  String get fundApplyRiskConsent => '我已瞭解並接受上述風險。';

  @override
  String get fundApplyAgree => '我已理解並同意上述文件內容。';

  @override
  String get fundApplyToUnits => '下一步（輸入份數）';

  @override
  String get fundApplyToReview => '確認申請內容';

  @override
  String fundApplyEstimate(String period) {
    return '$period的預計收益';
  }

  @override
  String get fundApplyEstimateNote =>
      '僅為估算，不保證未來收益，可能損失本金。宿主里程不可兌換現金，1里程不等於1日圓。';

  @override
  String get fundApplyReviewTitle => '確認申請內容';

  @override
  String get fundApplyAmount => '申請金額';

  @override
  String get fundApplyFirstCome => '先到先得';

  @override
  String get fundApplyDue => '中籤通知後，在指定期限內';

  @override
  String get fundApplyFirstDue => '在通知指定的期限內';

  @override
  String get fundApplyNote => '結果將透過郵件和應用程式通知。存在本金損失風險。';

  @override
  String get fundApplySubmit => '確認並提交申請';

  @override
  String get fundApplySuccess => '申請已提交';

  @override
  String get fundApplySuccessBody => '請查看註冊信箱。中籤後請確認收款帳戶資訊再進行匯款。';

  @override
  String get fundApplyFirstSuccess => '請在註冊信箱及宿主基金管理中確認付款方式和期限。';

  @override
  String get fundApplyReward => '開始運作後，根據運作餘額每月累計宿主里程。';

  @override
  String get fundApplyManage => '前往宿主基金管理';

  @override
  String get fundApplyDocsTag => 'DOCUMENTS';

  @override
  String get fundApplyReviewTag => 'INVEST';

  @override
  String get lotteryApplyFlowTitle => '抽籤申請';

  @override
  String get lotteryApplyStep1Title => '1. 輸入申購口數';

  @override
  String get lotteryApplyStep1BalanceLabel => '待機資金餘額';

  @override
  String get lotteryApplyStep1DepositAction => '去入金';

  @override
  String get lotteryApplyStep1AmountLabel => '申購口數（1口 = 10萬日圓）';

  @override
  String lotteryApplyStep1AmountLabelWithRules(
    Object unitAmount,
    Object maxAmount,
  ) {
    return '申購口數（1口 = $unitAmount / 上限 $maxAmount）';
  }

  @override
  String get lotteryApplyStep1UnitPriceLabel => '每口金額';

  @override
  String get lotteryApplyStep1UnitCountLabel => '申購口數';

  @override
  String get lotteryApplyStep1UnitSuffix => '口';

  @override
  String get lotteryApplyStep1TotalAmountLabel => '申購總額';

  @override
  String lotteryApplyStep1MaximumUnitsNotice(Object maxUnits) {
    return '最多只能申購 $maxUnits 口。';
  }

  @override
  String lotteryApplyStep1MinimumUnitsNotice(Object minUnits) {
    return '最少申購 $minUnits 口。';
  }

  @override
  String get lotteryApplyStep1BalanceWarningTitle => '待機資金不足';

  @override
  String get lotteryApplyStep1BalanceWarningBody =>
      '目前餘額不足以覆蓋申請金額，請先完成入金後再繼續申請。';

  @override
  String get lotteryApplyStep1BalanceWarningAction => '前往入金頁';

  @override
  String get lotteryApplyStep1MaximumWarningTitle => '超過可申請上限';

  @override
  String get lotteryApplyStep1MaximumWarningBody =>
      '目前金額已超過該專案的單人上限，請減少口數後重新輸入。';

  @override
  String get lotteryApplyStep1EstimatedDistributionLabel => '預估分配金（稅前）';

  @override
  String get lotteryApplyStep1EstimatedDistributionSuffix => '/年';

  @override
  String get lotteryApplyStep1NextAction => '下一步：確認書面';

  @override
  String get lotteryApplyStep2Title => '2. 確認合約書面';

  @override
  String get lotteryApplyStep2Description => '以下書面為投資判斷所需內容，請全部確認後再勾選。';

  @override
  String get lotteryApplyStep2OpenDocumentFirstNotice => '請先開啟並查看文件。';

  @override
  String get lotteryApplyDocumentPreContractTitle => '締約前交付書面';

  @override
  String get lotteryApplyDocumentPreContractSubtitle => 'PDF 12頁｜包含重要事項與風險說明';

  @override
  String get lotteryApplyDocumentAgreementTitle => '匿名組合契約條款';

  @override
  String get lotteryApplyDocumentAgreementSubtitle => 'PDF 8頁｜契約條件與分配方式詳情';

  @override
  String get lotteryApplyStep2InfoBody => '電子交付同意已於註冊時取得，可隨時於設定頁撤回或變更。';

  @override
  String get lotteryApplyStep2NextAction => '確認全部後繼續';

  @override
  String get lotteryApplyStep3Title => '3. 確認申請內容';

  @override
  String get lotteryApplyFundNameLabel => '基金名稱';

  @override
  String get lotteryApplyInvestmentAmountLabel => '出資金額';

  @override
  String get lotteryApplyAnnualYieldPrefix => '年化';

  @override
  String get lotteryApplyNoticeTitle => '注意事項';

  @override
  String get lotteryApplyNoticeBody => '本投資不保證本金。若抽籤中選，需於指定期限內完成入金。';

  @override
  String get lotteryApplyAgreementLabel => '我已確認以上內容，並同意進行抽籤申請。';

  @override
  String get lotteryApplySubmitAction => '申請抽籤';

  @override
  String get lotteryApplySubmitFailedFallback => '抽籤申請失敗，請稍後再試。';

  @override
  String get lotteryApplyStep4Headline => '抽籤申請已完成！';

  @override
  String lotteryApplyStep4Body(Object projectName) {
    return '你已成功申請「$projectName」抽籤。結果將透過 App 通知告知。';
  }

  @override
  String get lotteryApplyResultAnnouncementDateLabel => '結果公布日';

  @override
  String get lotteryApplyApplicationNumberLabel => '申請編號';

  @override
  String get lotteryApplyStep4HintBody =>
      '若中選，請於8日內完成入金（含冷靜期）。未中選則無需操作。若募集未達人數也會進行審查與抽籤。';

  @override
  String get lotteryApplyBackHomeAction => '返回首頁';

  @override
  String get lotteryApplyDemoCheckResultAction => '查看抽籤結果 →';

  @override
  String get lotteryApplyStep5Headline => '中選通知';

  @override
  String lotteryApplyStep5Body(Object projectName) {
    return '恭喜，你已中選「$projectName」。請匯款至指定帳戶。';
  }

  @override
  String get lotteryApplyDeadlineLabel => '入金期限（含8天冷靜期）';

  @override
  String get lotteryApplyCoolingOffTitle => '關於冷靜期';

  @override
  String get lotteryApplyCoolingOffBody =>
      '自契約書面交付次日起8日內可無條件解除。即使已入金，在冷靜期內仍可解約。';

  @override
  String get lotteryApplyDepositAmountLabel => '入金金額';

  @override
  String get lotteryApplyBankNameLabel => '收款銀行';

  @override
  String get lotteryApplyBankBranchLabel => '分行';

  @override
  String get lotteryApplyBankAccountLabel => '帳號';

  @override
  String get lotteryApplyBankHolderLabel => '帳戶名義';

  @override
  String get lotteryApplyMockBankName => 'GMO青空網路銀行';

  @override
  String get lotteryApplyMockBankBranch => '法人第一支店（101）';

  @override
  String get lotteryApplyMockBankAccount => '普通 1234567';

  @override
  String get lotteryApplyMockBankHolder => 'FUNDEX株式會社';

  @override
  String get lotteryApplyReportDepositAction => '回報已完成入金';

  @override
  String get lotteryApplyReportDepositSuccess => '發送成功';

  @override
  String get lotteryApplyReportDepositFailure => '發送失敗，請稍後重試。';

  @override
  String get lotteryApplyStandbyBalanceLabel => '待機資金餘額';

  @override
  String get lotteryApplyStandbyPurchaseAction => '使用待機資金購買';

  @override
  String get lotteryApplyStandbyPurchaseConfirmTitle => '確認使用待機資金購買？';

  @override
  String lotteryApplyStandbyPurchaseConfirmBody(
    Object projectName,
    Object amount,
  ) {
    return '項目：$projectName\n交易金額：$amount';
  }

  @override
  String get lotteryApplyStandbyPurchaseConfirmAction => '確認購買';

  @override
  String get lotteryApplyStandbyPurchaseMissingProcess =>
      '無法確認購買資訊，請重新整理頁面後再試。';

  @override
  String get lotteryApplyStandbyShortageLabel => '不足額';

  @override
  String get lotteryApplyStandbyPurchaseSuccess => '已使用待機資金購買。';

  @override
  String get lotteryApplyStandbyPurchaseFailure => '使用待機資金購買失敗。';

  @override
  String get lotteryApplyDepositReportConfirmedTitle => '已確認您的入金完成通知。';

  @override
  String get lotteryApplyDepositReportConfirmedBody =>
      '感謝您的配合。\n我們會確認內容，並儘快繼續處理。';

  @override
  String get lotteryApplyDepositReportBackAction => '返回';

  @override
  String get lotteryApplyLaterDepositAction => '稍後入金';

  @override
  String get lotteryApplyCopyAction => '複製';

  @override
  String get lotteryApplyCopyAccountInfoAction => '複製帳戶資訊';

  @override
  String get lotteryApplyCopyDoneToast => '已複製';

  @override
  String get walletDepositTransferNameCopyAction => '複製匯款名義';

  @override
  String get lotteryApplyStep6Headline => '出資流程已完成';

  @override
  String get lotteryApplyStep6Body => '我們已確認你的入金。\n分配排程將透過通知告知。';

  @override
  String get lotteryApplyReceiptLabel => '受理商品：';

  @override
  String get corporateInvestmentVerificationRequired =>
      '完成法人認證後才能申購或購買基金。請前往會員資料查看認證進度。';

  @override
  String get fundApplySoldOut => '該基金的申請名額已滿。';

  @override
  String get fundApplyVerificationRequiredTitle => '未認證';

  @override
  String get fundApplyVerificationRequiredMessage => '基金申請僅限已認證用戶。請先完成認證。';

  @override
  String get fundDetailUnknownValue => '--';

  @override
  String get fundDetailProductSummaryTitle => '商品概要';

  @override
  String get fundDetailFeaturesTitle => '特徵';

  @override
  String get fundDetailReferenceVideoTitle => '參考影片';

  @override
  String get fundDetailReferenceVideoLoadError => '影片載入失敗。';

  @override
  String get fundDetailReferenceVideoOpenInBrowser => '在瀏覽器中播放';

  @override
  String get fundDetailReferenceVideoExternalHint => '將開啟外部頁面播放影片。';

  @override
  String get fundDetailReferenceVideoOpenFailed => '無法開啟影片頁面。';

  @override
  String get fundDetailReferenceVideoPlayAction => '播放';

  @override
  String fundDetailInvestmentUnitValue(Object amount) {
    return '$amount円/1口';
  }

  @override
  String fundDetailMaximumInvestmentPerPersonValue(
    Object amount,
    Object units,
  ) {
    return '$amount円/$units口';
  }

  @override
  String get fundDetailOneUnitSuffix => '（1口）';

  @override
  String get fundDetailMonthlyDistribution => '每月';

  @override
  String get fundDetailQuarterlyDistribution => '每季度';

  @override
  String get fundDetailSemiAnnualDistribution => '每半年';

  @override
  String get fundDetailAnnualDistribution => '每年';

  @override
  String get fundDetailPlannedDistributionRateLabel => '預計分配率（稅前）';

  @override
  String get fundDetailAchievementRateLabel => '募集達成率';

  @override
  String get fundDetailGainTypeTitle => '收益的類型';

  @override
  String get fundDetailSubordinatedRatioLabel => '劣後出資比例';

  @override
  String get fundDetailDistributionInfoTitle => '分配相關';

  @override
  String get fundDetailDistributionCalculationPeriodLabel => '分配計算時間';

  @override
  String get fundDetailDistributionCalculationPeriodMonth =>
      '按每月計算。每月是指每月1日至月末日的期間。';

  @override
  String get fundDetailDistributionCalculationPeriodSeason =>
      '按自然季度計算。自然季度是指每年1月1日至3月31日、4月1日至6月30日、7月1日至9月30日、10月1日至12月31日的各期間。';

  @override
  String get fundDetailDistributionCalculationPeriodYear =>
      '按自然年計算。自然年是指每年1月1日至12月31日的期間。';

  @override
  String get fundDetailDistributionScheduleLabel => '分配預定';

  @override
  String get fundDetailDistributionScheduleDefault =>
      '各計算期間結束後2個月的對應月份最後一個營業日前';

  @override
  String get fundDetailGainTypeDescriptionTitle => '收益種類說明';

  @override
  String get fundDetailGainTypeIncomeGainTitle => '1. 穩定收益型（Income Gain）';

  @override
  String get fundDetailGainTypeIncomeGainBody =>
      '意義：從持有資產中獲得的定期性收入\n\n特徵：每月或每季可穩定取得現金流\n\n例：不動產租金收入、民宿／飯店營運收益';

  @override
  String get fundDetailGainTypeCapitalGainTitle => '2. 資本利得型（Capital Gain）';

  @override
  String get fundDetailGainTypeCapitalGainBody =>
      '意義：因資產價格上漲所帶來的出售利潤\n\n特徵：在資產出售時取得的一次性收益\n\n例：不動產出售收益';

  @override
  String get fundDetailGainTypeMixedTitle => '3. 混合型（Income + Capital）';

  @override
  String get fundDetailGainTypeMixedBody =>
      '意義：同時追求穩定收益與資本利得的運用方式\n\n特徵：可同時期待配息／利息等穩定收入與價格上漲收益\n\n例：租金收入＋物件出售收益';

  @override
  String get fundDetailTabPropertyOverview => '物件概要';

  @override
  String get fundDetailTabIncomeScheme => '預計收支方案';

  @override
  String fundDetailPropertyCountHint(int count) {
    return '本基金由 $count 棟物件構成。';
  }

  @override
  String fundDetailPropertyItemPrefix(int index) {
    return '物件$index';
  }

  @override
  String get fundDetailPropertyNameLabel => '物件名稱';

  @override
  String get fundDetailTransportationLabel => '交通';

  @override
  String get fundDetailLandSectionTitle => '土地';

  @override
  String get fundDetailLandCategoryLabel => '地目';

  @override
  String get fundDetailAreaLabel => '面積';

  @override
  String get fundDetailRightsLabel => '權利';

  @override
  String get fundDetailBuildingSectionTitle => '建物';

  @override
  String get fundDetailFloorAreaLabel => '樓地板面積';

  @override
  String get fundDetailBuiltYearMonthLabel => '建成年月';

  @override
  String get fundDetailRegulationSectionTitle => '法令';

  @override
  String get fundDetailLandUseZoneLabel => '用途地域';

  @override
  String get fundDetailBuildingCoverageRatioLabel => '建蔽率';

  @override
  String get fundDetailFloorAreaRatioLabel => '容積率';

  @override
  String get fundDetailOperationContractSectionTitle => '營運委託契約概要';

  @override
  String get fundDetailOperationTypeLabel => '營運類型';

  @override
  String get fundDetailLandlordLabel => '出租方/委託方';

  @override
  String get fundDetailTenantLabel => '承租方/受託方';

  @override
  String get fundDetailContractPeriodLabel => '契約期間';

  @override
  String get fundDetailMonthlyRentLabel => '年度營運收益';

  @override
  String get fundDetailContractAmendmentMethodLabel => '契約更新方式';

  @override
  String get fundDetailOtherImportantMattersLabel => '其他重要事項';

  @override
  String get fundDetailOperationTypeLeaseValue => '租賃契約';

  @override
  String get fundDetailOperationTypeHotelValue => '飯店/民宿營運';

  @override
  String get fundDetailSchemeMarketEstimateNote => '※ 為市場估算數值。';

  @override
  String get fundDetailSchemeBreakdownTitle => '出資金額構成';

  @override
  String get fundDetailSchemeIncomeTitle => '收入';

  @override
  String get fundDetailSchemeExpenseTitle => '支出';

  @override
  String get fundDetailSchemePropertyPriceLabel => '物件價格';

  @override
  String get fundDetailSchemeTotalInvestmentLabel => '出資總額';

  @override
  String get fundDetailSchemeEstimatedAmountLabel => '預計出售收益';

  @override
  String get fundDetailSchemeRentalIncomeLabel => '營運收益';

  @override
  String get fundDetailSchemeIncomeTotalLabel => '收入合計 ①';

  @override
  String get fundDetailSchemeLandMiscLabel => '土地成本+雜費';

  @override
  String get fundDetailSchemeDesignCostLabel => '設計費與建築費';

  @override
  String get fundDetailSchemeBuildingCostLabel => '建物原價';

  @override
  String get fundDetailSchemeMaintenanceFeeLabel => '維持管理費';

  @override
  String get fundDetailSchemePublicUtilitiesTaxesLabel => '公租公課';

  @override
  String get fundDetailSchemeFireInsurancePremiumLabel => '火災保險費';

  @override
  String get fundDetailSchemeBrokerageFeeLabel => '仲介手續費';

  @override
  String get fundDetailSchemeAmFeeLabel => 'AM 費用';

  @override
  String get fundDetailSchemeAmFeeYear1Label => 'AM 費用（第一年）';

  @override
  String get fundDetailSchemeAmFeeYear2Label => 'AM 費用（第二年）';

  @override
  String get fundDetailSchemeAmCommissionLabel => 'AM 手續費';

  @override
  String get fundDetailSchemePublicOfferingFeeLabel => '公募募集手續費等';

  @override
  String get fundDetailSchemeMarketingCostsLabel => '行銷費用';

  @override
  String get fundDetailSchemeAccountantFeeLabel => '稅理士報酬';

  @override
  String get fundDetailSchemeConsignmentFeeLabel => '委託管理費';

  @override
  String get fundDetailSchemeNormalConsignmentFeeLabel => '專屬委託管理費';

  @override
  String get fundDetailSchemeFundAdministratorFeeLabel => '基金管理人 FEE';

  @override
  String get fundDetailSchemeMiscExpensesLabel => '雜費';

  @override
  String get fundDetailSchemeSellExpensesLabel => '出售費用';

  @override
  String get fundDetailSchemeOtherLabel => '其他';

  @override
  String get fundDetailSchemeExpenseTotalLabel => '支出合計 ②';

  @override
  String get fundDetailSchemeDistributedCapitalFormula => '收入① − 支出②';

  @override
  String get fundDetailSchemeDistributedCapitalTitle => '可分配原資';

  @override
  String get fundDetailSchemeCurrencyUnit => '日圓';

  @override
  String get myPageTitle => '個人中心';

  @override
  String get myPageTotalAssetsLabel => '總資產';

  @override
  String get myPageWelcomeBack => '歡迎回來';

  @override
  String get myPageShareCardTitle => '我的投資旅程';

  @override
  String get myPageShareCardSubtitle => '每一筆投資，都在連接更好的未來';

  @override
  String get myPageShareInvestedLabel => '累計投資';

  @override
  String get myPageShareProfitLabel => '累計盈利';

  @override
  String get myPageShareProfitRateLabel => '盈利比例';

  @override
  String get myPageShareSendToAction => '發送到';

  @override
  String get myPageShareText => '分享我在 STE//AVIA 的投資狀況';

  @override
  String get myPageShareFailedNotice => '暫時無法分享圖片。';

  @override
  String get myPageTotalAssetsCaption => '運用中 + 待機資金';

  @override
  String get myPageMetricOperating => '運用中';

  @override
  String get myPageMetricStandby => '待機資金';

  @override
  String get myPageMetricAccumulatedDistribution => '累計分配';

  @override
  String get myPageMetricLoanType => '借貸型';

  @override
  String get myPageAssetTrendTitle => '資產推移';

  @override
  String get myPageDepositAction => '入金';

  @override
  String get myPageWithdrawAction => '出金';

  @override
  String get myPagePendingApplicationsTitle => '申請中・抽籤等待中';

  @override
  String get myPageApplyHistoryTitle => '申購記錄';

  @override
  String get myPageCoolingOffTitle => '冷靜期中（合約已成立）';

  @override
  String get myPageOrderInquirySectionTitle => '賣卻訂單照會';

  @override
  String get myPageOrderInquiryListTitle => '訂單照會';

  @override
  String get myPageOperatingFundsTitle => '運用中基金';

  @override
  String get myPageInvestmentStatusTitle => '運用狀況';

  @override
  String get myPageLicenseNotice => '大阪府知事許可 第22號（正式許可）\n 第1號、第2號及電子交易業務';

  @override
  String get myPageActiveFundHeroEyebrow => '我的基金';

  @override
  String get myPageTransactionHistoryAction => '查看交易紀錄';

  @override
  String get myPageApplyAmountLabel => '申請金額';

  @override
  String get myPageApplyUnitsAmountLabel => '申請口數/金額';

  @override
  String get myPageResultAnnouncementLabel => '結果公布';

  @override
  String get myPageResultAnnouncementTbd => '待定';

  @override
  String get myPageApplySubmittedAtLabel => '申請時間';

  @override
  String get myPageApplyReviewedAtLabel => '審核時間';

  @override
  String get myPageApplyPaymentNoticeLabel => '入金通知';

  @override
  String get myPageApplyPaidAtLabel => '入金時間';

  @override
  String get myPageApplyCancellationRequestedAtLabel => '取消申請';

  @override
  String get myPageApplyCancelledAtLabel => '取消完成';

  @override
  String get myPageInvestmentAmountLabel => '投資金額';

  @override
  String get myPageOrderTimeLabel => '訂單時間';

  @override
  String get myPageOrderInvestorTypeLabel => '出資者種別';

  @override
  String get myPageOrderUnitsLabel => '訂單數量 / 約定數量';

  @override
  String get myPageOrderUnitPriceLabel => '訂單單價';

  @override
  String get myPageOrderInquiryStatusExecuting => '執行中';

  @override
  String get myPageOrderInquiryStatusPending => '待確認';

  @override
  String get myPageAccumulatedDistributionLabel => '累計分配金';

  @override
  String get myPageDocumentDeliveryDateLabel => '書面交付日';

  @override
  String get myPageCancelDeadlineLabel => '取消期限';

  @override
  String get myPageCoolingOffFootnote => '※ 自收到契約成立時交付書面的次日起 8 日內，可無條件解除契約。';

  @override
  String get myPageCancelRequestAction => '取消合約';

  @override
  String get myPageCancelOrderAction => '取消訂單';

  @override
  String get myPageCancelRequestComingSoon => '取消申請流程會在後續實作中接入。';

  @override
  String get myPageWithdrawConfirmTitle => '確認撤回？';

  @override
  String get myPageWithdrawApplyConfirmBody => '將撤回這筆申請，是否繼續？';

  @override
  String get myPageWithdrawOrderConfirmBody => '將撤回這筆轉賣訂單，是否繼續？';

  @override
  String get myPageWithdrawConfirmAction => '確認撤回';

  @override
  String get myPageWithdrawSuccess => '已受理撤回申請。';

  @override
  String get myPageWithdrawFailure => '撤回失敗，請稍後重試。';

  @override
  String get myPageDepositComingSoon => '入金頁面會在後續實作中接入。';

  @override
  String get myPageWithdrawComingSoon => '出金頁面會在後續實作中接入。';

  @override
  String get myPageHistoryComingSoon => '交易紀錄頁面會在後續實作中接入。';

  @override
  String get walletDepositTitle => '入金';

  @override
  String get walletDepositDetailTitle => '入金詳情';

  @override
  String get walletHistoryTitle => '入金紀錄';

  @override
  String get walletTransactionHistoryTitle => '交易紀錄';

  @override
  String get walletHistoryFilterAll => '全部';

  @override
  String get walletHistoryFilterDeposit => '入金';

  @override
  String get walletHistoryFilterWithdraw => '出金';

  @override
  String get walletDedicatedAccountTitle => '您的專用入金帳戶';

  @override
  String get walletProjectDepositAccountTitle => '日本國內入金帳戶';

  @override
  String get walletProjectOverseasDepositAccountTitle => '海外入金帳戶';

  @override
  String get walletProjectDomesticDepositSegment => '日本國內入金';

  @override
  String get walletProjectOverseasDepositSegment => '海外入金';

  @override
  String get walletProjectDepositBankInfoSection => '銀行資訊';

  @override
  String get walletProjectDepositRecipientInfoSection => '收款人資訊';

  @override
  String get walletProjectDepositSwiftCodeLabel => 'SWIFT代碼';

  @override
  String get walletProjectDepositBranchAddressLabel => '銀行所在地';

  @override
  String get walletProjectDepositAccountHolderAddressLabel => '地址';

  @override
  String get walletPaymentConfirmationSentNotice =>
      '正在進行入金處理。我們已受理您的入金報告，將依序確認款項到帳情況，請稍候。';

  @override
  String get walletPaymentConfirmationSentAtLabel => '通知時間';

  @override
  String get walletDedicatedAccountDescription =>
      '此帳戶為您的專用入金帳戶。入金會自動反映到帳戶（最低入金額：¥10,000）。\n若連續3個月未使用，入金帳戶可能會變更。';

  @override
  String walletDepositTransferNotice(Object accountId) {
    return '出資金入金時產生的轉帳手續費由客戶承擔。非本人名義的轉帳入金無法受理。\n※轉帳時，請在匯款人名義或備註中填寫\n【$accountId】。';
  }

  @override
  String get walletBankNameLabel => '銀行名稱';

  @override
  String get walletBranchNameLabel => '分行名稱';

  @override
  String get walletAccountTypeLabel => '帳戶類型';

  @override
  String get walletAccountNumberLabel => '帳戶號碼';

  @override
  String get walletAccountHolderLabel => '帳戶名義';

  @override
  String get walletStandbyBalanceLabel => '待機資金餘額';

  @override
  String get walletStandbyBalanceHistoryTitle => '待機資金交易紀錄';

  @override
  String get walletHistorySectionTitle => '最新紀錄';

  @override
  String get walletHistoryMoreAction => '查看全部';

  @override
  String get walletHistoryEmpty => '暫無紀錄。';

  @override
  String get walletHistoryUnknownType => '交易';

  @override
  String get walletHistoryBalanceLabel => '餘額';

  @override
  String get walletBankAccountMissingDescription => '目前尚未取得專用入金帳戶，請先申請帳戶後再入金。';

  @override
  String get walletBankAccountApplyAction => '申請帳戶';

  @override
  String get walletBankAccountApplySuccess => '已送出入金帳戶申請，正在更新帳戶資訊。';

  @override
  String get walletBankAccountApplyFailure => '帳戶申請失敗，請稍後再試。';

  @override
  String get walletBankSettingsRegisteredTitle => '已登記帳戶';

  @override
  String get walletBankSettingsSubtitle => '管理用於提領款項的銀行帳戶';

  @override
  String get walletBankSettingsEmptyMessage => '目前尚未登記銀行帳戶，請先新增。';

  @override
  String get walletBankSettingsAddAction => '新增帳戶';

  @override
  String get walletBankSettingsAddSheetTitle => '新增銀行帳戶';

  @override
  String get walletBankSettingsAddSheetDescription => '請輸入用於收付款的銀行帳戶資訊。';

  @override
  String get walletBankSettingsAddEntrySheetTitle => '請選擇帳戶類型';

  @override
  String get walletBankSettingsAddDomesticOption => '日本國內銀行';

  @override
  String get walletBankSettingsAddOverseasOption => '日本以外的銀行';

  @override
  String get walletBankSettingsOverseasAddTitle => '新增海外銀行帳戶';

  @override
  String get walletBankSettingsOverseasAddDescription => '請輸入日本以外銀行帳戶的資訊。';

  @override
  String get walletBankSettingsCancelAction => '取消';

  @override
  String get walletBankSettingsAddSuccess => '銀行帳戶已新增。';

  @override
  String get walletBankSettingsAddFailure => '銀行帳戶新增失敗，請稍後再試。';

  @override
  String get walletBankSettingsRequiredError => '請填寫所有欄位。';

  @override
  String get walletBankSettingsAccountHolderMismatchError =>
      '口座名義與本人認證資訊中的姓名不一致。';

  @override
  String get walletBankSettingsOverseasBankNameHint => 'Example National Bank';

  @override
  String get walletBankSettingsOverseasBranchNameHint => 'New York Main Branch';

  @override
  String get walletBankSettingsBranchNumberLabel => '分行編號';

  @override
  String get walletBankSettingsBranchNumberHint => '001';

  @override
  String get walletBankSettingsOverseasBranchNumberHint => '102';

  @override
  String get walletBankSettingsOverseasAccountNumberHint => '1234567890';

  @override
  String get walletBankSettingsOverseasAccountHolderLabel => '帳戶名義';

  @override
  String get walletBankSettingsOverseasAccountHolderHint => 'JOHN SMITH';

  @override
  String get walletBankSettingsOwnerAddressLabel => '帳戶名義人地址';

  @override
  String get walletBankSettingsOwnerAddressHint =>
      '123 Example Avenue, New York, NY 10001, USA';

  @override
  String get walletBankSettingsOwnerNationalityLabel => '帳戶名義人國籍';

  @override
  String get walletBankSettingsOwnerNationalityHint => 'United States';

  @override
  String get walletBankSettingsSwiftCodeLabel => 'SWIFT / BIC';

  @override
  String get walletBankSettingsSwiftCodeHint => 'EXNBUS33XXX';

  @override
  String get walletBankSettingsBankCountryLabel => '銀行所在國';

  @override
  String get walletBankSettingsBankCountryHint => 'United States';

  @override
  String get walletBankSettingsBranchAddressLabel => '分行地址';

  @override
  String get walletBankSettingsBranchAddressHint =>
      '456 Sample Street, New York, NY 10005, USA';

  @override
  String get walletBankSettingsDomesticChipLabel => '日本國內';

  @override
  String get walletBankSettingsOverseasChipLabel => '海外';

  @override
  String get walletBankSettingsDeleteAction => '刪除';

  @override
  String get walletBankSettingsDeleteConfirmTitle => '刪除帳戶';

  @override
  String get walletBankSettingsDeleteConfirmBody => '確定要刪除這個出金帳戶嗎？此操作無法復原。';

  @override
  String get walletBankSettingsDeleteSuccess => '出金帳戶已刪除。';

  @override
  String get walletBankSettingsDeleteFailure => '出金帳戶刪除失敗。';

  @override
  String walletBankAccountExpireNotice(Object date) {
    return '請在 $date 前完成匯款';
  }

  @override
  String get walletHistoryPendingStatus => '未完成';

  @override
  String get walletHistoryInflowLabel => '收入';

  @override
  String get walletHistoryOutflowLabel => '支出';

  @override
  String get walletAutoReflectedSuffix => '（自動反映）';

  @override
  String get walletDataLoadError => '入金資訊讀取失敗。';

  @override
  String get walletPendingDepositEmptyMessage =>
      '目前沒有申請中且等待入金的基金。本公司不接受在申購前預先存放出資金。請務必在完成投資商品申購並中選後再進行入金。';

  @override
  String get walletPendingDepositEmptyAction => '查看基金列表';

  @override
  String get walletPendingDepositUnavailableMessage => '找不到需要入金的申請資訊。';

  @override
  String get walletProjectDepositAccountUnavailableMessage => '無法取得該項目的入金帳戶資訊。';

  @override
  String get walletWithdrawTitle => '出金申請';

  @override
  String get walletWithdrawAvailableAmountLabel => '可出金額';

  @override
  String get walletWithdrawLockedAmountTitle => '不可出金額';

  @override
  String get walletWithdrawLockedBreakdownTitle => '不可出金明細';

  @override
  String get walletWithdrawLockedReasonPrefix => '備註：';

  @override
  String get walletWithdrawLockedStartLabel => '鎖定開始';

  @override
  String get walletWithdrawLockedReleaseLabel => '預計解鎖';

  @override
  String get walletWithdrawAmountLabel => '出金金額';

  @override
  String get walletWithdrawAmountHint => '¥100,000';

  @override
  String get walletWithdrawDestinationLabel => '匯款帳戶';

  @override
  String get walletWithdrawFeeLabel => '手續費';

  @override
  String walletWithdrawMaxAfterFee(String amount) {
    return '扣除手續費後，本次最多可提領 $amount。';
  }

  @override
  String get walletWithdrawSelectDestination => '請選擇匯款帳戶';

  @override
  String get walletWithdrawNeedAccountMessage => '尚未登記出金帳戶，請先新增。';

  @override
  String get walletWithdrawNeedAccountAction => '新增出金帳戶';

  @override
  String get walletWithdrawProfileVerificationRequiredTitle => '需要本人認證';

  @override
  String get walletWithdrawProfileVerificationRequiredMessage =>
      '提交出金申請前，請先完成本人認證。';

  @override
  String get walletWithdrawProfileVerificationRequiredAction => '前往本人認證';

  @override
  String get walletWithdrawProfileVerificationPendingTitle => '本人認證審核中';

  @override
  String get walletWithdrawProfileVerificationPendingMessage => '請在審核完成後再操作提現。';

  @override
  String get walletWithdrawPhoneVerificationRequiredMessage => '出金前需要先完成手機號認證。';

  @override
  String get walletWithdrawPhoneVerificationRequiredAction => '前往手機號認證';

  @override
  String get walletWithdrawSelectSheetTitle => '選擇匯款帳戶';

  @override
  String get walletWithdrawSubmitAction => '提交出金申請';

  @override
  String get walletWithdrawConfirmTitle => '確認提現資訊';

  @override
  String get walletWithdrawEstimatedArrivalLabel => '預計到帳日';

  @override
  String get walletWithdrawEstimatedArrivalValue => '1-3個工作日';

  @override
  String get walletWithdrawNetAmountLabel => '實際到帳';

  @override
  String get walletWithdrawCodeSentTargetLabel => '驗證碼將發送至';

  @override
  String get walletWithdrawConfirmHint => '點擊確認後將向您的手機發送驗證碼，請完成身分驗證。';

  @override
  String get walletWithdrawConfirmSendCodeAction => '確認，發送驗證碼';

  @override
  String get walletWithdrawBackEditAction => '返回修改';

  @override
  String get walletWithdrawVerificationHint => '驗證碼驗證通過後，將依目前內容送出本次提現申請。';

  @override
  String get walletWithdrawCodeSent => '驗證碼已發送。';

  @override
  String get walletWithdrawCodeRequired => '請輸入6位驗證碼。';

  @override
  String get walletWithdrawVerifyTitle => '身分驗證';

  @override
  String walletWithdrawCountdownLabel(Object seconds) {
    return '$seconds秒後可重新發送';
  }

  @override
  String get walletWithdrawResendReady => '現在可以重新發送驗證碼';

  @override
  String walletWithdrawVerifyAmountHint(Object amount) {
    return '驗證成功後，將提交 $amount 提現申請。';
  }

  @override
  String get walletWithdrawVerifySubmitAction => '驗證並提交';

  @override
  String get walletWithdrawSubmitPending => '出金功能將於後續接入。';

  @override
  String get walletWithdrawAmountInvalid => '請輸入有效的出金金額。';

  @override
  String get walletWithdrawAmountExceedsAvailable => '出金金額超出可出金額。';

  @override
  String get walletWithdrawInsufficientBalance => '目前餘額不足以覆蓋出金金額與手續費。';

  @override
  String get walletWithdrawSelectAccountFirst => '請先選擇出金帳戶。';

  @override
  String get walletWithdrawSubmitSuccess => '出金申請已送出。';

  @override
  String get walletWithdrawSubmitFailure => '出金申請送出失敗，請稍後再試。';

  @override
  String get walletWithdrawCancelAction => '取消';

  @override
  String get walletWithdrawCancelConfirmTitle => '確定取消提現嗎？';

  @override
  String get walletWithdrawCancelConfirmBody => '將取消這筆未打款的出金申請，是否繼續？';

  @override
  String get walletWithdrawCancelConfirmAction => '確認取消';

  @override
  String get walletWithdrawCancelSuccess => '出金申請已取消。';

  @override
  String get walletWithdrawCancelFailure => '取消出金申請失敗，請稍後再試。';

  @override
  String get walletWithdrawingAction => '出金中';

  @override
  String get walletWithdrawHistoryAction => '出金紀錄';

  @override
  String get walletWithdrawingPageTitle => '出金中列表';

  @override
  String get walletWithdrawHistoryPageTitle => '出金紀錄';

  @override
  String get walletWithdrawHistoryFilterAll => '全部';

  @override
  String get walletWithdrawRecordEmpty => '目前沒有可顯示的出金紀錄。';

  @override
  String get walletWithdrawRecordFeeLabel => '手續費';

  @override
  String get walletWithdrawRecordApplyTimeLabel => '申請時間';

  @override
  String get walletWithdrawRecordPaidTimeLabel => '入帳時間';

  @override
  String get walletWithdrawRecordBookedTimeLabel => '預約時間';

  @override
  String get walletWithdrawRecordBankNumberLabel => '收款帳戶';

  @override
  String get walletWithdrawRecordTypeBankTransfer => '銀行轉帳';

  @override
  String get walletWithdrawRecordTypeCash => '現金提領';

  @override
  String get walletWithdrawRecordTypeGentlePay => '提現到 GentlePay';

  @override
  String get walletWithdrawRecordStatusPending => '處理中';

  @override
  String get walletWithdrawRecordStatusDone => '已完成';

  @override
  String get walletWithdrawRecordStatusUnpaid => '打款中';

  @override
  String get walletWithdrawRecordStatusPaid => '已打款';

  @override
  String get walletWithdrawRecordStatusFailedUnconfirmed => '打款失敗未確認';

  @override
  String get walletWithdrawRecordStatusFailedConfirmed => '打款失敗已確認';

  @override
  String get walletWithdrawRecordStatusRevoked => '已取消';

  @override
  String get walletWithdrawRecordStatusUnknown => '狀態未知';

  @override
  String get myPagePendingEmptyState => '目前沒有申請中或等待抽籤的項目。';

  @override
  String get myPageOrderInquiryEmptyState => '目前沒有訂單照會。';

  @override
  String get myPageApplyHistoryEmptyState => '目前暫無申購記錄。';

  @override
  String get myPageCoolingOffEmptyState => '目前沒有處於冷靜期中的項目。';

  @override
  String get myPageInvestmentStatusEmptyState => '暫無運用狀況。';

  @override
  String get myPageOperatingFundsEmptyState => '目前沒有運用中的基金。';

  @override
  String get myPageOperatingEndedFundsEmptyState => '目前沒有運用結束的基金。';

  @override
  String get myPageOperatingFundsEmptyAction => '去申請';

  @override
  String get myPageSectionLoadError => '該區塊載入失敗，請重試。';

  @override
  String get myPageApplyHistoryListTitle => '申購記錄列表';

  @override
  String get myPageApplyFilterAll => '全部';

  @override
  String get myPageApplyFilterApplying => '申請中';

  @override
  String get myPageApplyFilterPendingConfirmation => '待確認';

  @override
  String get myPageApplyFilterCompleted => '購買成功';

  @override
  String get myPageApplyFilterInvalid => '已失效';

  @override
  String get myPageApplyStatusApplying => '申請中';

  @override
  String get myPageApplyStatusPendingConfirmation => '待確認';

  @override
  String get myPageApplyStatusCompleted => '購買成功';

  @override
  String get myPageApplyStatusInvalid => '已失效';

  @override
  String get myPageApplyInvalidToast => '該申請已失效';

  @override
  String get myPageApplyConfirmationPendingAtLabel => '待確認時間';

  @override
  String get myPageApplyCompletedAtLabel => '完成時間';

  @override
  String get myPageApplyInvalidAtLabel => '失效時間';

  @override
  String get myPageApplyStatusUnderReview => '審查中';

  @override
  String get myPageApplyStatusReviewed => '審查完成';

  @override
  String get myPageApplyStatusAwaitingPayment => '待入金';

  @override
  String get myPageApplyStatusPaid => '已入金';

  @override
  String get myPageApplyStatusCancellationReview => '取消審查中';

  @override
  String get myPageApplyStatusCancelled => '已取消';

  @override
  String myPageApplyWinningUnitsDetail(String count) {
    return '中籤口數: $count';
  }

  @override
  String myPageApplyInvestmentUnitsDetail(String count) {
    return '投資口數: $count';
  }

  @override
  String myPageApplyInvestmentAmountDetail(String amount) {
    return '投資金額: $amount';
  }

  @override
  String myPageApplyPurchaseSucceededAtDetail(String dateTime) {
    return '購買成功時間: $dateTime';
  }

  @override
  String myPageCoolingOffDeadlineRemaining(Object date, int days) {
    return '截止 $date（剩余 $days 天）';
  }

  @override
  String myPageCoolingOffDeadlineExpired(Object date) {
    return '$date 已截止';
  }

  @override
  String get myPageActiveFundDetailTitle => '運用中基金詳情';

  @override
  String get myPageHiwariPreOpExplain =>
      '若在運用開始日前完成購買及入金，從完成後至運用開始日前一天期間，也會依照本基金的預期收益率按日產生收益。';

  @override
  String get myPageHiwariTransfer => '轉讓日割';

  @override
  String get myPageHiwariDeposit => '入金日割';

  @override
  String get myPageHiwariContract => '成交日割';

  @override
  String get myPageHiwariCalculationPeriod => '計算期間';

  @override
  String get myPageHiwariDistributionPeriod => '合併支付的分配期間';

  @override
  String get myPageHiwariPaymentExplanation => '日割收益將與對應分配期間的常規收益一併支付。';

  @override
  String get myPageHiwariContractDate => '成交日';

  @override
  String get myPageHiwariInfoTitle => '按日收益資訊';

  @override
  String get myPageHiwariRevenueBaseDate => '收益基準日';

  @override
  String get myPageHiwariContractUnits => '成交口數';

  @override
  String get myPageHiwariPreOpProRataBadge => '運用開始前的按日收益';

  @override
  String get myPageHiwariReturnPeriod => '收益期間';

  @override
  String get myPageHiwariEligibleUnits => '適用份數';

  @override
  String get myPageHiwariMissingValue => '—';

  @override
  String myPageHiwariPeriodRange(Object start, Object end) {
    return '$start～$end';
  }

  @override
  String get myPageActiveFundMetaTitle => '合約資訊';

  @override
  String get myPageActiveFundValidInvestmentAmountLabel => '有效投資額';

  @override
  String get myPageActiveFundInvestUnitsLabel => '投資口數';

  @override
  String get myPageActiveFundValidUnitsLabel => '有效口數';

  @override
  String get myPageActiveFundSellingUnitsLabel => '賣出執行中';

  @override
  String get myPageActiveFundRemainingUnitsLabel => '剩餘口數';

  @override
  String get myPageActiveFundRedeemedStatus => '已償還';

  @override
  String get myPageActiveFundFloatingYieldLabel => '浮動';

  @override
  String get myPageInvestorTypeInvestment => '投資';

  @override
  String get myPageInvestorTypeBorrowing => '貸付';

  @override
  String myPageInvestorReturnFixedYield(Object pct) {
    return '预期收益率 $pct%';
  }

  @override
  String get myPageInvestorReturnFloating => '浮動';

  @override
  String myPageInvestorReturnFixedFloating(Object pct) {
    return '固定$pct%+浮動';
  }

  @override
  String myPageInvestorReturnBorrowRate(Object pct) {
    return '利率 $pct%';
  }

  @override
  String get myPageActiveFundProcessIdLabel => '流程ID';

  @override
  String get myPageActiveFundInvestorCodeLabel => '投資者區分';

  @override
  String get myPageActiveFundAppliedAtLabel => '申請時間';

  @override
  String get myPageActiveFundWithdrawnAtLabel => '出金時間';

  @override
  String get myPageActiveFundTotalBenefitLabel => '總收益';

  @override
  String get myPageActiveFundBenefitHistoryTitle => '收益紀錄';

  @override
  String get myPageActiveFundBenefitAmountLabel => '分配金';

  @override
  String get myPageActiveFundTaxLabel => '稅額';

  @override
  String get myPageActiveFundNetBenefitLabel => '稅後收益';

  @override
  String get myPageActiveFundReportAction => '報告';

  @override
  String get myPageActiveFundReportTitle => '收益報告';

  @override
  String get myPageActiveFundReportUnavailableNotice => '暫時沒有相關文件';

  @override
  String get myPageActiveFundWithdrawAction => '出金申請';

  @override
  String get myPageActiveFundWithdrawDone => '已出金';

  @override
  String get myPageActiveFundCoolingPeriod => '冷卻期間';

  @override
  String get myPageActiveFundWithdrawConfirmTitle => '確認提交出金申請？';

  @override
  String get myPageActiveFundWithdrawConfirmBody => '將為此筆收益提交出金申請。';

  @override
  String get myPageActiveFundWithdrawConfirmAction => '確認提交';

  @override
  String get myPageActiveFundWithdrawSuccess => '出金申請已送出。';

  @override
  String get myPageActiveFundWithdrawFailure => '出金申請送出失敗，請稍後再試。';

  @override
  String get myPageActiveFundResaleAction => '轉賣申請';

  @override
  String get myPageActiveFundResaleComingSoon => '轉賣申請功能會在後續實作中接入。';

  @override
  String get myPageActiveFundBenefitEmptyState => '尚無收益紀錄。';

  @override
  String get myPageActiveFundBenefitLoadError => '收益紀錄取得失敗。';

  @override
  String myPageActiveFundBenefitSeq(int seq) {
    return '第 $seq 次分配';
  }

  @override
  String myPageActiveFundBenefitPeriodRange(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String get myPageResaleOrderTitle => '賣出委託';

  @override
  String get myPageResaleTabOrder => '賣出';

  @override
  String get myPageResaleTabConfirm => '訂單內容';

  @override
  String get myPageResaleFundNameLabel => '基金名';

  @override
  String get myPageResaleInvestorTypeLabel => '出資者類別';

  @override
  String get myPageResaleOrderMethodLabel => '委託方式';

  @override
  String get myPageResaleOrderMethodValue => '賣出委託';

  @override
  String get myPageResaleAvailableUnitsLabel => '可售口數';

  @override
  String get myPageResaleSellUnitsLabel => '賣出口數';

  @override
  String get myPageResaleUnitPriceLabel => '賣出單價';

  @override
  String get myPageResaleFeeLabel => '賣出手續費';

  @override
  String get myPageResaleFeeValue => '成交金額的1.65%';

  @override
  String get myPageResaleAgreementLabel => '文件確認';

  @override
  String get myPageResaleAgreementBody => '我已同意以下文件並確認其內容，申請一般賣出委託。';

  @override
  String get myPageResaleAgreementSampleLabel => '契約上地位轉讓契約書（樣本）';

  @override
  String get myPageResaleTotalAmountLabel => '賣出總額';

  @override
  String get myPageResaleFeeAmountLabel => '手續費金額';

  @override
  String get myPageResaleNetAmountLabel => '預計入帳金額';

  @override
  String get myPageResaleValidationMessage => '請輸入可賣範圍內的口數。';

  @override
  String get myPageResalePriceUnavailable => '暫時無法取得賣出單價。';

  @override
  String get myPageResaleConfirmButton => '確認';

  @override
  String get myPageResaleBackButton => '返回修改';

  @override
  String get myPageResaleSubmitButton => '提交申請';

  @override
  String get myPageResaleUnitsSuffix => '口';

  @override
  String get myPageResaleYenSuffix => '円';

  @override
  String get myPageResaleFlowOrderTitle => '填寫賣出內容';

  @override
  String get myPageResaleFlowOrderSubtitle => '請核對賣出口數及單價。';

  @override
  String get myPageResaleFlowConfirmTitle => '最終確認賣出內容';

  @override
  String get myPageResaleFlowConfirmSubtitle => '確認無誤後，即可從此頁提交賣出委託。';

  @override
  String get myPageResaleQuantityHint => '請輸入想賣出的口數與賣出單價。';

  @override
  String get myPageResaleQuickMax => 'MAX';

  @override
  String get myPageResaleLiveEstimateFormulaLabel => '目前委託試算';

  @override
  String get myPageResaleAgreementSectionTitle => '書面與確認事項';

  @override
  String get myPageResaleReviewSectionTitle => '訂單內容';

  @override
  String get myPageResaleReviewHint => '請確認掛牌條件與預計入帳金額，確認無誤後再送出。';

  @override
  String get myPageResaleSummarySectionTitle => '預計入帳';

  @override
  String get myPageResaleFinalNoticeTitle => '最終確認後將送出賣出委託';

  @override
  String get myPageResaleFinalNoticeBody =>
      '送出後將依目前內容進入掛牌流程。請再次確認口數、單價與預計入帳金額。';

  @override
  String myPageResaleFixedYieldLabel(Object ratio) {
    return '固定$ratio收益率';
  }

  @override
  String myPageResaleInvestorTypeFallback(Object ratio) {
    return '固定$ratio收益率';
  }

  @override
  String get myPageResaleHintTitle => 'ヒント';

  @override
  String myPageResaleFinalConfirmMessage(Object price, Object units) {
    return '單價$price円でこのプロジェクトの持分$units口を売却することを確認しますか？';
  }

  @override
  String get myPageResaleSubmitSuccess => '賣出申請已送出。';

  @override
  String get myPageResaleSubmitFailure => '賣出申請送出失敗，請稍後再試。';

  @override
  String get secondaryMarketListLoadError => '自由市場列表載入失敗。';

  @override
  String get secondaryMarketDetailLoadError => '自由市場詳情載入失敗。';

  @override
  String get secondaryMarketDetailUnavailable => '找不到此掛牌資訊。';

  @override
  String get secondaryMarketDetailSoldOutMessage => '此掛牌已售罄。';

  @override
  String get secondaryMarketBuyAction => '購入';

  @override
  String get secondaryMarketOrderTimeLabel => '訂單時間';

  @override
  String get secondaryMarketInvestorTypeLabel => '出資者類型';

  @override
  String get secondaryMarketSellUnitsLabel => '掛牌口數';

  @override
  String get secondaryMarketSoldUnitsLabel => '成交口數';

  @override
  String get secondaryMarketRemainingUnitsLabel => '剩餘口數';

  @override
  String get secondaryMarketCompletionRateLabel => '成交率';

  @override
  String get secondaryMarketPricePerUnitCaption => '每1口';

  @override
  String get secondaryMarketOverviewTitle => '交易概覽';

  @override
  String get secondaryMarketUpdateTimeLabel => '更新時間';

  @override
  String get secondaryMarketOrderIdLabel => '訂單ID';

  @override
  String get secondaryMarketActivityTitle => '市場動態';

  @override
  String get secondaryMarketApplicationsCountLabel => '申請件數';

  @override
  String get secondaryMarketDealsCountLabel => '成交件數';

  @override
  String get secondaryMarketLatestApplicationLabel => '最新申請';

  @override
  String get secondaryMarketLatestDealLabel => '最新成交';

  @override
  String get secondaryMarketDocumentsTitle => '相關文件';

  @override
  String get secondaryMarketDocumentPending => '資料準備中';

  @override
  String get secondaryMarketDocumentOpenAction => '查看文件';

  @override
  String get secondaryMarketBuyOrderTitle => '購入訂單';

  @override
  String get secondaryMarketTradeTabBuy => '購入';

  @override
  String get secondaryMarketTradeTabConfirm => '確認';

  @override
  String get secondaryMarketBuyOrderMethodLabel => '訂單方式';

  @override
  String get secondaryMarketBuyOrderMethodValue => '購入訂單';

  @override
  String get secondaryMarketBuyAvailableUnitsLabel => '可購入口數';

  @override
  String get secondaryMarketBuyUnitsLabel => '購入口數';

  @override
  String get secondaryMarketBuyUnitPriceLabel => '購入單價';

  @override
  String get secondaryMarketBuyFeeLabel => '購入手續費';

  @override
  String get secondaryMarketBuyFeeValue => '交易金額的1.65%';

  @override
  String get secondaryMarketElectronicTradeDocument => '電子交易重要事項說明書';

  @override
  String get secondaryMarketBuyAgreementLabel => '文件確認';

  @override
  String get secondaryMarketBuyAgreementBody => '我已同意以下文件並確認內容後發起購入申請。';

  @override
  String get secondaryMarketBuyAgreementSampleLabel => '查看相關文件';

  @override
  String get secondaryMarketBuyConfirmButton => '前往確認';

  @override
  String get secondaryMarketBuyBackButton => '返回';

  @override
  String get secondaryMarketBuySubmitButton => '提交購入';

  @override
  String get secondaryMarketBuyValidationMessage => '請輸入購入口數並同意文件確認。';

  @override
  String get secondaryMarketBuyFlowInputTitle => '填寫購入內容';

  @override
  String get secondaryMarketBuyFlowInputSubtitle => '先完成數量選擇與文件確認，再進入下一步確認。';

  @override
  String get secondaryMarketBuyFlowConfirmTitle => '最終確認購入內容';

  @override
  String get secondaryMarketBuyFlowConfirmSubtitle => '確認內容無誤後，可直接在本頁提交購入申請。';

  @override
  String get secondaryMarketBuyQuantityHint => '請選擇想要購入的口數。';

  @override
  String get secondaryMarketBuyQuickMax => 'MAX';

  @override
  String get secondaryMarketBuyLiveEstimateTitle => '金額試算';

  @override
  String get secondaryMarketBuyLiveEstimateFormulaLabel => '目前訂單內容';

  @override
  String get secondaryMarketBuySummarySectionTitle => '預計支付';

  @override
  String get secondaryMarketBuyAgreementSectionTitle => '文件與確認事項';

  @override
  String get secondaryMarketBuyStickyAmountLabel => '預計支付額';

  @override
  String get secondaryMarketBuyReviewSectionTitle => '訂單內容';

  @override
  String get secondaryMarketBuyReviewHint => '請再次確認訂單細節，確認無誤後再提交購入申請。';

  @override
  String get secondaryMarketBuyFinalNoticeTitle => '完成最終確認後將送出購入申請';

  @override
  String get secondaryMarketBuyFinalNoticeBody =>
      '提交後會依照本次訂單內容進入購入處理，請再次確認口數與預計支付金額。';

  @override
  String get secondaryMarketBuyTotalAmountLabel => '購入總額';

  @override
  String get secondaryMarketBuyFeeAmountLabel => '手續費';

  @override
  String get secondaryMarketBuyPaymentAmountLabel => '支付總額';

  @override
  String get secondaryMarketBuyFinalConfirmTitle => '提示';

  @override
  String secondaryMarketBuyFinalConfirmMessage(Object price, Object units) {
    return '確認以單價$price円購入此專案$units口份額嗎？';
  }

  @override
  String get secondaryMarketBuySubmitSuccess => '已送出購入申請。';

  @override
  String get secondaryMarketBuySubmitFailure => '購入申請送出失敗，請稍後再試。';

  @override
  String get commonNext => '下一步';

  @override
  String get commonSkipChevron => '略過 ›';

  @override
  String get commonOther => '其他';

  @override
  String get verificationPreviewLiveness => '體驗活體偵測（真實 SDK）';

  @override
  String get verificationPreviewNoSubmit => 'App 不會將照片提交到業務後台核驗身分。';

  @override
  String get verificationPreviewCaptured => '活體採集成功';

  @override
  String get verificationPreviewSimulateSuccess => '模擬成功';

  @override
  String get verificationPreviewSimulateFailure => '模擬失敗';

  @override
  String get verificationPreviewTitle => '個人認證預覽';

  @override
  String get verificationPreviewHint => '使用模擬資料，相片和申請不會提交至後台。請勿使用真實證件。';

  @override
  String get verificationPreviewFailOnce => '模擬首次提交失敗';

  @override
  String get documentCameraTitle => '拍攝身分證件';

  @override
  String get documentCameraFront => '正面';

  @override
  String get documentCameraBack => '背面';

  @override
  String get documentCameraTilt => '斜面';

  @override
  String get documentCameraFace => '臉部';

  @override
  String get documentCameraAlign => '請將證件完整放入取景框內。';

  @override
  String get documentCameraHint => '請避開反光和陰影，確認文字清晰後按下快門。';

  @override
  String get documentCameraReview => '請確認整張證件都在畫面內，且文字清晰可讀。';

  @override
  String get documentCameraRetake => '重新拍攝';

  @override
  String get documentCameraUse => '使用照片';

  @override
  String get documentCameraFallback => '開啟系統相機';

  @override
  String get personalBankEyebrow => 'BANK ACCOUNT';

  @override
  String get personalBankTitle => '登記提領帳戶';

  @override
  String get personalBankBody => '請登記本人名下的帳戶，用於收取分紅、贖回款及出售所得。';

  @override
  String get personalReviewNext => '確認填寫內容';

  @override
  String get personalReviewTitle => '確認填寫內容';

  @override
  String get personalReviewEdit => '修改';

  @override
  String get personalReviewName => '姓名';

  @override
  String get personalReviewDocument => '證件';

  @override
  String get personalReviewPhotos => '拍攝';

  @override
  String get personalReviewExperience => '投資經驗';

  @override
  String get personalReviewAccount => '帳戶';

  @override
  String get personalReviewSkipped => '未登記';

  @override
  String get personalReviewSubmit => '提交認證申請';

  @override
  String get personalAuditPendingTitle => '審核中';

  @override
  String get personalAuditPendingBody => '已收到您的認證申請。審核結果將透過推播與電子郵件通知您。';

  @override
  String get personalAuditRegistered => '會員註冊';

  @override
  String get personalAuditApplied => '提交認證申請';

  @override
  String get personalAuditReviewing => '審核';

  @override
  String get personalAuditApproved => '認證完成，開始投資';

  @override
  String get personalAuditWaiting => '等待審核期間';

  @override
  String get personalAuditFunds => '查看宿主基金';

  @override
  String get personalAuditSimulation => '模擬分紅與宿主里程';

  @override
  String get personalAuditHotels => '查看可用宿主里程入住的飯店';

  @override
  String get personalAuditRetryTitle => '請重新提交認證申請';

  @override
  String get personalAuditRetryBody => '我們未能確認您提交的資料。請核對以下資訊後重新申請。';

  @override
  String get personalAuditReasons => '未能確認的原因';

  @override
  String get personalAuditReasonNotice => '請查看審核結果通知。如需了解詳情，請聯絡我們。';

  @override
  String get personalAuditRetryNote => '請核對已儲存的內容，修改相關資訊後重新申請。';

  @override
  String get personalAuditRetryAction => '修改並重新申請';

  @override
  String get personalAuditSamplePhoto => '證件相片不清晰';

  @override
  String get personalAuditSampleAddress => '填寫的地址與證件地址不一致';

  @override
  String get personalApprovedTitle => '正式認證已完成';

  @override
  String get personalApprovedBody => '現在可以投資宿主基金了。';

  @override
  String get personalApprovedReward => '認證獎勵';

  @override
  String get personalApprovedCredited => '已計入宿主里程餘額';

  @override
  String get personalApprovedNote => '宿主里程並非現金分配，使用價值會變動，1 里程不等於 1 日圓。';

  @override
  String get personalApprovedFunds => '查看宿主基金';

  @override
  String get personalApprovedSampleCampaign =>
      '首次投資基金最高可獲 40,000 宿主里程（活動期間 2026.12.14–12.21）';

  @override
  String get personalReceivedTitle => '已收到您的認證申請';

  @override
  String get personalReceivedBody => '審核結果將透過推播與電子郵件通知您。審核期間仍可瀏覽基金與飯店。';

  @override
  String get personalReceivedStatus => '目前會員狀態';

  @override
  String get personalReceivedPending => '認證申請（待審核）';

  @override
  String get personalReceivedCheck => '查看審核狀態';

  @override
  String get personalReceivedHome => '返回首頁';

  @override
  String get personalIdentityEyebrow => 'IDENTITY';

  @override
  String get personalDocumentSelect => '請選擇身分證件';

  @override
  String get personalDocumentFrame => '將證件正面對準框內拍攝';

  @override
  String get personalDocumentLighting => '請在光線充足的地方拍攝，避免反光。';

  @override
  String get personalDocumentStart => '開始拍攝';

  @override
  String get personalSuitabilityEyebrow => 'SUITABILITY';

  @override
  String get personalExperienceHint => '請選擇投資經驗';

  @override
  String get personalContactEyebrow => 'CONTACT INFO';

  @override
  String get personalContactTitle => '聯絡方式與地址';

  @override
  String get personalMobileLabel => '手機號碼';

  @override
  String get personalSmsAction => '簡訊驗證';

  @override
  String get personalSmsVerified => '已完成簡訊驗證';

  @override
  String get personalBuildingLabel => '大樓名稱及房號';

  @override
  String get personalBasicEyebrow => 'PROFILE';

  @override
  String get personalStageBasic => '基本資訊';

  @override
  String get personalStageSuitability => '適合度評估';

  @override
  String get personalFacePhotoStage => '拍攝自拍照';

  @override
  String get personalFaceVerifyStage => '人臉驗證';

  @override
  String get personalFaceReview => '請確認自拍照';

  @override
  String get personalFaceReady => '自拍照已上傳';

  @override
  String get personalFaceNext => '接下來將透過人臉驗證確認您的身分。';

  @override
  String get personalFaceStart => '開始人臉驗證';

  @override
  String get personalFaceRetake => '重新拍攝自拍照';

  @override
  String get personalFaceTurn => '請將臉部對準框內，緩慢向左右轉頭';

  @override
  String get personalFaceAccessories => '請取下帽子、口罩和太陽眼鏡。';

  @override
  String get personalStageIdentity => '身分驗證';

  @override
  String get personalStageBank => '提領帳戶';

  @override
  String get personalFamilyKana => '姓（片假名）';

  @override
  String get personalGivenKana => '名（片假名）';

  @override
  String get personalGuideNav => '正式註冊指南';

  @override
  String get personalGuideEyebrow => 'REGISTRATION';

  @override
  String get personalGuideTitle => '完成正式註冊，開始投資';

  @override
  String get personalGuideBody => '投資宿主基金前，需依法完成身分驗證。填寫申請約需 5 分鐘。';

  @override
  String get personalGuideBasicDetail => '姓名、出生日期及地址';

  @override
  String get personalGuideExperience => '職業與投資經驗';

  @override
  String get personalGuideSuitability => '投資人適合度評估';

  @override
  String get personalGuidePhotos => '拍攝身分證件';

  @override
  String get personalGuideBank => '提領帳戶';

  @override
  String get personalGuideBankDetail => '用於收取分配款與償還金的帳戶';

  @override
  String get personalGuideMinute => '約 1 分鐘';

  @override
  String get personalGuideTwoMinutes => '約 2 分鐘';

  @override
  String get personalGuideCamera => '具備相機的智慧型手機';

  @override
  String get personalGuideSave => '可暫存已填寫的內容，稍後繼續申請。';

  @override
  String get memberProfileFlowTitle => '個人資料填寫';

  @override
  String get memberProfileStep1Title => 'Step 1：基本資訊';

  @override
  String get memberProfileStep1Description => '請輸入姓、名、片假名、羅馬字姓名與聯絡方式';

  @override
  String get memberProfileNameKanjiLabel => '姓名（漢字）';

  @override
  String get memberProfileNameKanjiHint => '田中 太郎';

  @override
  String get memberProfileNameKanaLabel => '姓名（片假名）';

  @override
  String get memberProfileNameKanaHint => 'タナカ タロウ';

  @override
  String get memberProfileFamilyNameLabel => '姓';

  @override
  String get memberProfileFamilyNameHint => '田中';

  @override
  String get memberProfileGivenNameLabel => '名';

  @override
  String get memberProfileGivenNameHint => '太郎';

  @override
  String get memberProfileFamilyNameKanaLabel => '姓（片假名）';

  @override
  String get memberProfileFamilyNameKanaHint => 'タナカ';

  @override
  String get memberProfileGivenNameKanaLabel => '名（片假名）';

  @override
  String get memberProfileGivenNameKanaHint => 'タロウ';

  @override
  String get memberProfileFullNameRomanLabel => '姓名（羅馬字/大寫）';

  @override
  String get memberProfileFamilyNameRomanLabel => '姓（羅馬字/大寫）';

  @override
  String get memberProfileFamilyNameRomanHint => 'TANAKA';

  @override
  String get memberProfileGivenNameRomanLabel => '名（羅馬字/大寫）';

  @override
  String get memberProfileGivenNameRomanHint => 'TARO';

  @override
  String get memberProfileBirthdayLabel => '出生日期';

  @override
  String get memberProfileBirthdayHint => '請選擇出生日期';

  @override
  String get memberProfileSexLabel => '性別';

  @override
  String get memberProfileSexFemale => '女';

  @override
  String get memberProfileSexMale => '男';

  @override
  String get memberProfileSexOther => '其他';

  @override
  String get memberCountryJapan => '日本';

  @override
  String get memberCountryUnitedStates => '美國';

  @override
  String get memberCountryCanada => '加拿大';

  @override
  String get memberCountrySingapore => '新加坡';

  @override
  String get memberCountryUnitedKingdom => '英國';

  @override
  String get memberCountryChina => '中國';

  @override
  String get memberCountryHongKong => '香港';

  @override
  String get memberCountryTaiwan => '台灣';

  @override
  String get memberCountrySouthKorea => '韓國';

  @override
  String get memberCountryTurkey => '土耳其';

  @override
  String get memberCountryGermany => '德國';

  @override
  String get memberCountryFrance => '法國';

  @override
  String get memberCountryThailand => '泰國';

  @override
  String get memberCountryMalaysia => '馬來西亞';

  @override
  String get memberCountryAustralia => '澳洲';

  @override
  String get memberCountryRussia => '俄羅斯';

  @override
  String get memberCountryPhilippines => '菲律賓';

  @override
  String get memberCountryOther => '其他';

  @override
  String get memberProfileNationalityLabel => '國籍';

  @override
  String get memberProfileDocumentExample => '拍攝範例';

  @override
  String get memberProfileTaxCountryLabel => '納稅國';

  @override
  String get memberProfileTaxCountryHint => '日本';

  @override
  String get memberProfileUnderageTitle => '本服務僅限18歲以上人士使用。';

  @override
  String get memberProfileUnderageBody => '根據不動產特定共同事業法，本平台不接受未成年人的投資申請。';

  @override
  String get memberProfilePhoneLabel => '電話號碼';

  @override
  String get memberProfilePhoneHint => '090-1234-5678';

  @override
  String get memberProfileStep2Title => 'Step 2：地址資訊';

  @override
  String get memberProfileStep2Description => '身分驗證所需';

  @override
  String get memberProfilePostalCodeLabel => '郵遞區號';

  @override
  String get memberProfilePostalCodeHint => '1000001';

  @override
  String get memberProfileAddressSearch => '搜尋地址';

  @override
  String get memberProfileAddressSearchPending => '地址檢索會在後續實作中接入。';

  @override
  String get memberProfileAddressSearchZipError => '請輸入7位郵遞區號。';

  @override
  String get memberProfileAddressSearchEmpty => '未找到對應地址。';

  @override
  String get memberProfileAddressSearchSelectTitle => '請選擇地址';

  @override
  String get memberProfilePrefectureLabel => '都道府縣';

  @override
  String get memberProfileCityAddressLabel => '市區町村・地址';

  @override
  String get memberProfileCityAddressHint => '千代田區丸之內1-1-1';

  @override
  String get memberProfileStep3Title => 'Step 3：投資適性評估';

  @override
  String get memberProfileStep3Description =>
      '根據不動產特定共同事業法第25條，我們將確認您的投資經驗等資訊。';

  @override
  String get memberIndustryLabel => '行業';

  @override
  String get memberEmployerLabel => '工作單位';

  @override
  String get memberIndustryIt => '資訊科技與通訊';

  @override
  String get memberIndustryFinance => '金融與保險';

  @override
  String get memberIndustryManufacturing => '製造業';

  @override
  String get memberIndustryRetail => '零售與服務';

  @override
  String get memberIndustryRealEstate => '房地產';

  @override
  String get memberIndustryMedical => '醫療與社會福利';

  @override
  String get memberIndustryPublic => '政府機關與團體';

  @override
  String get memberIndustryEducation => '教育';

  @override
  String get memberIndustryOther => '其他';

  @override
  String get memberProfileOccupationLabel => '職業';

  @override
  String get memberProfileAnnualIncomeLabel => '年收入';

  @override
  String get memberProfileFinancialAssetsLabel => '金融資產';

  @override
  String get memberProfileInvestmentExperienceLabel => '投資經驗（可複選）';

  @override
  String get memberProfileInvestmentPurposeLabel => '投資目的';

  @override
  String get memberProfileFundSourceLabel => '資金來源';

  @override
  String get memberProfileFundSourceWarningTitle => '請注意';

  @override
  String get memberProfileFundSourceWarningStandard =>
      '本商品不保證本金，有可能損失全部出資金。請在閒置資金範圍內進行投資。';

  @override
  String get memberProfileFundSourceWarningHighRisk =>
      '本商品不保證本金，有可能損失全部出資金。不建議使用生活費或借款進行投資，請在閒置資金範圍內進行投資。';

  @override
  String get memberProfileRiskToleranceLabel => '風險承受度';

  @override
  String get memberProfileStep4Title => 'Step 4：身分驗證（eKYC）';

  @override
  String get memberProfileStep4Description => '請拍攝身分證件';

  @override
  String get memberProfileDocumentGuideTitle => '上傳證件說明';

  @override
  String get memberProfileDocumentGuideBody =>
      '請提交以下任一本人驗證文件。\n\n① 居住者\n・個人編號卡（My Number 卡，僅正面）\n・在留卡\n・特別永住者證明書\n・駕照\n\n② 非居住者\n・母國政府核發之附照片身分證明文件\n・護照（照片頁及持有人資料頁）';

  @override
  String get memberProfileDocumentTypeLabel => '選擇文件';

  @override
  String get memberProfilePhotoDocumentTitle => '拍攝文件（正・反面）';

  @override
  String get memberProfilePhotoDocumentDescription => '點擊開啟相機';

  @override
  String get memberProfilePhotoDocumentFrontTitle => '拍攝文件正面';

  @override
  String get memberProfilePhotoDocumentFrontDescription => '點擊上傳正面照片';

  @override
  String get memberProfilePhotoDocumentObliqueTitle => '拍攝證件斜面';

  @override
  String get memberProfilePhotoDocumentObliqueDescription =>
      '請傾斜證件，讓正面與邊緣厚度同時入鏡。';

  @override
  String get memberProfilePhotoDocumentBackTitle => '拍攝文件反面';

  @override
  String get memberProfilePhotoDocumentBackDescription => '點擊上傳反面照片';

  @override
  String get memberProfileSelfieTitle => '拍攝自拍照';

  @override
  String get memberProfileSelfieDescription => '請正面拍攝';

  @override
  String get memberProfileUploadDocumentPending => '證件拍攝功能會在後續實作中接入。';

  @override
  String get memberProfileUploadSelfiePending => '自拍拍攝功能會在後續實作中接入。';

  @override
  String get memberProfileStep5RealPersonTitle => 'Step 5：真人認證（活體）';

  @override
  String get memberProfileStep5RealPersonDescription => '請使用相機完成人臉活體辨識。';

  @override
  String get memberProfileStep5RealPersonSelfieRequired => '請先完成自拍照上傳。';

  @override
  String get memberProfileStep5Title => 'Step 5：銀行帳戶登記';

  @override
  String get memberProfileStep5Description => '請登記配息入帳帳戶';

  @override
  String get memberProfileBankRegionLabel => '銀行所在地區';

  @override
  String get memberProfileBankNameLabel => '金融機構名稱';

  @override
  String get jpBankSearch => '依銀行名稱、代碼或假名搜尋';

  @override
  String get jpBranchSearch => '依分行名稱、代碼或假名搜尋';

  @override
  String get jpBankNoMatch => '找不到相符的銀行。';

  @override
  String get jpBranchManual => '找不到相符的分行，請輸入分行名稱和三位數分行代碼。';

  @override
  String get jpSelectBankFirst => '請先選擇銀行';

  @override
  String get memberProfileBankNameHint => '三菱UFJ銀行';

  @override
  String get memberProfileBranchLabel => '分行名稱';

  @override
  String get memberProfileBranchHint => '丸之内支店';

  @override
  String get memberProfileAccountTypeLabel => '帳戶類型';

  @override
  String get memberProfileAccountNumberLabel => '帳號';

  @override
  String get memberProfileAccountNumberHint => '1234567';

  @override
  String get memberProfileAccountHolderLabel => '帳戶名義（片假名）';

  @override
  String get memberProfileAccountHolderHint => 'タナカ タロウ';

  @override
  String get memberProfileNextConsent => '下一步：確認同意事項';

  @override
  String get memberProfileStep6Title => 'Step 6：同意事項確認';

  @override
  String get memberProfileStep6Description => '請確認以下事項，並全部同意。';

  @override
  String get memberProfileElectronicDeliveryTitle => '關於書面的電子交付';

  @override
  String get memberProfileElectronicDeliveryBody =>
      '本公司將依不動產特定共同事業法，以電子方式（透過App內PDF檔案）而非紙本方式交付以下書面。';

  @override
  String get memberProfileElectronicDeliveryItem1 => '簽約前交付書面';

  @override
  String get memberProfileElectronicDeliveryItem2 => '簽約時交付書面';

  @override
  String get memberProfileElectronicDeliveryItem3 => '財產管理相關報告書';

  @override
  String get memberProfileElectronicDeliveryItem4 => '業務及財產狀況相關書類';

  @override
  String get memberProfileElectronicDeliveryFootnote =>
      '※ 您可隨時從設定畫面撤回電子交付同意。撤回後將以郵寄紙本方式交付。';

  @override
  String get memberProfileElectronicDeliveryConsent => '我同意以上電子交付方式';

  @override
  String get memberProfileAntiSocialTitle => '確認不屬於反社會勢力';

  @override
  String get memberProfileAntiSocialBody =>
      '本人聲明並承諾，現在及將來均不屬於暴力團、暴力團成員、準成員、關聯企業、總會屋及其他反社會勢力。';

  @override
  String get memberProfileAntiSocialConsent => '我確認自己不屬於反社會勢力';

  @override
  String get memberProfilePrivacyConsent => '我同意個人資料處理及隱私政策';

  @override
  String get memberProfileAgreeAndComplete => '全部同意並完成註冊';

  @override
  String get memberProfileCompletedToast => '本人資訊登記已完成。';

  @override
  String get memberProfileSavingProgressMessage => '上傳保存中...';

  @override
  String get memberProfilePhotoUploadSuccess => '上傳成功。';

  @override
  String get memberProfileSelfieUploadBypassedNotice =>
      '測試環境暫不支援自拍上傳，目前可直接繼續下一步。';

  @override
  String get occupationEmployee => '公司職員';

  @override
  String get occupationSelfEmployed => '個體經營';

  @override
  String get occupationPublicServant => '公務員';

  @override
  String get occupationHomemaker => '主婦/主夫';

  @override
  String get occupationStudent => '學生';

  @override
  String get occupationPensioner => '領取年金';

  @override
  String get incomeUnder3m => '300萬日圓以下';

  @override
  String get income3to5m => '300萬日圓～500萬日圓以下';

  @override
  String get income5to7m => '500萬日圓～700萬日圓以下';

  @override
  String get income7to10m => '700萬日圓～1000萬日圓以下';

  @override
  String get income5to10m => '500萬日圓～1000萬日圓以下';

  @override
  String get incomeOver10m => '1000萬日圓以上';

  @override
  String get assetsUnder1m => '100萬日圓以下';

  @override
  String get assets1to3m => '100萬日圓～300萬日圓以下';

  @override
  String get assets3to5m => '300萬日圓～500萬日圓以下';

  @override
  String get assets1to5m => '100萬日圓～500萬日圓以下';

  @override
  String get assets5to10m => '500萬日圓～1000萬日圓以下';

  @override
  String get assets10to30m => '1000萬日圓～3000萬日圓以下';

  @override
  String get assetsOver10m => '1000萬日圓以上';

  @override
  String get assetsOver30m => '3000萬日圓以上';

  @override
  String get purposeAssetGrowth => '長期資產增值';

  @override
  String get purposeDividendIncome => '透過分配金取得定期收入';

  @override
  String get purposeIdleFunds => '運用閒置資金';

  @override
  String get purposeDiversification => '分散投資組合';

  @override
  String get fundSourceSurplus => '閒置資金（不影響生活）';

  @override
  String get fundSourceLivingFunds => '部分生活資金';

  @override
  String get fundSourceBorrowed => '借入資金';

  @override
  String get riskToleranceAcceptLoss => '理解並能承受本金損失風險';

  @override
  String get riskToleranceLowRisk => '只希望低風險投資';

  @override
  String get riskToleranceHighRisk => '可接受高風險高回報投資';

  @override
  String get documentTypeDriversLicense => '駕駛證';

  @override
  String get documentTypeMyNumber => 'My Number 卡';

  @override
  String get documentTypeResidenceCard => '在留卡';

  @override
  String get documentTypePassport => '護照';

  @override
  String get documentTypeOther => '其他個人證件';

  @override
  String get accountTypeOrdinary => '普通';

  @override
  String get accountTypeChecking => '當座';

  @override
  String get prefectureTokyo => '東京都';

  @override
  String get prefectureOsaka => '大阪府';

  @override
  String get prefectureKanagawa => '神奈川縣';

  @override
  String get prefectureAichi => '愛知縣';

  @override
  String get prefectureFukuoka => '福岡縣';

  @override
  String get memberProfileExperienceStocks => '股票・ETF';

  @override
  String get memberProfileExperienceMutualFunds => '投資信托';

  @override
  String get memberProfileExperienceRealEstate => '不動產投資';

  @override
  String get memberProfileExperienceRealEstateCrowdfunding => '不動產眾籌 / FTK';

  @override
  String get memberProfileExperienceBonds => '債券';

  @override
  String get memberProfileExperienceFxCrypto => '外汇・加密資產';

  @override
  String get memberProfileExperienceNone => '無投資經驗';

  @override
  String get identityAuthPageTitle => '真人認證';

  @override
  String get identityAuthPageDescription => '請透過人臉核驗完成真人認證，用於保護高敏感操作安全。';

  @override
  String get identityAuthStartAction => '開始認證';

  @override
  String get identityAuthAlreadyVerified => '真人認證已完成。';

  @override
  String get identityAuthVerifySuccess => '真人認證成功。';

  @override
  String get identityAuthVerifyFailed => '真人認證失敗，請稍後再試。';

  @override
  String get identityAuthCollectFailed => '人臉採集失敗，請重試。';

  @override
  String get identityAuthLivenessNotConfigured => '人臉採集能力尚未配置。';

  @override
  String get identityAuthBiometricNotConfigured => '系統生物識別能力尚未配置。';

  @override
  String get identityAuthSensitiveBlocked => '目前無法繼續此敏感操作。';

  @override
  String get identityAuthCameraPermissionRequired => '請先允許相機權限後再進行人臉認證。';

  @override
  String get identityAuthCameraPermissionSettingsRequired =>
      '繼續進行人臉認證前，請前往系統設定開啟相機權限。';

  @override
  String get permissionSettingsTitle => '需要權限設定';

  @override
  String get permissionSettingsCameraMessage => '相機權限已被關閉，請前往系統設定開啟相機權限。';

  @override
  String get permissionSettingsPhotosMessage => '照片權限已被關閉，請前往系統設定開啟照片存取權限。';

  @override
  String get permissionSettingsLocationMessage => '定位權限已被關閉，請前往系統設定開啟定位權限。';

  @override
  String get identityAuthBaiduLicenseMissing => '尚未配置百度人臉SDK授權。';

  @override
  String get xAccountServiceName => 'X 帳戶';

  @override
  String get xAccountSettingsTitle => 'X 帳戶連結';

  @override
  String get xAccountStatusDisconnected => '未連結';

  @override
  String get xAccountStatusConnecting => '等待授權';

  @override
  String get xAccountStatusConnected => '已連結';

  @override
  String get xAccountConnectAction => '連結 X 帳戶';

  @override
  String get xAccountSecurityDescription =>
      '授權流程在 X 完成。StellaVia 不會取得您的 X 密碼，授權權杖由伺服器安全管理。';

  @override
  String get xAccountAuthorizationOpenFailed => '無法開啟 X 授權頁面。';

  @override
  String get xAccountConnectionFailed => '無法更新 X 帳戶連結狀態。';

  @override
  String get xAccountConnectedNotice => 'X 帳戶連結成功。';

  @override
  String get xAccountDisconnectAction => '解除綁定';

  @override
  String get xAccountDisconnectConfirmTitle => '解除 X 帳戶綁定？';

  @override
  String get xAccountDisconnectConfirmBody =>
      '解除後，KIZUNARK 發布內容將無法同步到 X。之後仍可重新連結。';

  @override
  String get xAccountDisconnectedNotice => '已解除 X 帳戶綁定。';

  @override
  String get xAccountDisconnectFailed => '無法解除 X 帳戶綁定。';

  @override
  String get kizunarkXConnectionPromptTitle => '是否連結 X 帳戶？';

  @override
  String get kizunarkXConnectionPromptBody =>
      '連結後，可選擇將 StellaVia App 內 KIZUNARK 發佈的內容同步到 X。每次發文時都可以單獨選擇是否同步。';

  @override
  String get kizunarkXConnectionLaterAction => '暫不連結';

  @override
  String get kizunarkXConnectionAction => '連結 X';

  @override
  String get kizunarkXSyncLabel => '同步到 X';

  @override
  String get kizunarkXSyncConnectedDescription => '本次發佈同時同步到已連結的 X 帳戶。';

  @override
  String get kizunarkXSyncDisconnectedDescription => '連結 X 帳戶後即可使用同步功能。';

  @override
  String get commonCopy => '複製';

  @override
  String get inviteFriendsTitle => '邀請好友';

  @override
  String get inviteFriendsHeroTitle => '邀請好友加入 StellaVia';

  @override
  String get inviteFriendsHeroDescription => '邀請好友，一起開啟精彩的投資之旅。';

  @override
  String get inviteFriendsCountLabel => '已邀請好友';

  @override
  String get inviteFriendsCodeLabel => '邀請碼';

  @override
  String get inviteFriendsCodeDescription => '這是註冊會員時輸入的邀請碼。';

  @override
  String get inviteFriendsLinkLabel => '邀請連結';

  @override
  String get inviteFriendsLinkDescription => '可透過此連結註冊會員。';

  @override
  String get inviteFriendsCodeCopied => '已複製邀請碼。';

  @override
  String get inviteFriendsLinkCopied => '已複製邀請連結。';

  @override
  String get inviteFriendsShareAction => '分享給好友';

  @override
  String get inviteFriendsShareHint => '選擇一個應用程式，將邀請傳送給好友。';

  @override
  String get inviteFriendsShareTitle => 'StellaVia 好友邀請';

  @override
  String inviteFriendsShareMessage(String inviteCode, String inviteLink) {
    return '和我一起在 StellaVia 開啟全新體驗吧！\n\n邀請碼：$inviteCode（使用 StellaVia App 註冊時輸入）\n註冊連結：$inviteLink';
  }

  @override
  String get inviteFriendsShareUnavailable => '目前裝置無法使用系統分享功能。';

  @override
  String get inviteFriendsLoadErrorTitle => '無法載入邀請資訊';

  @override
  String get inviteFriendsLoadErrorDescription => '請檢查網路連線後重試。';

  @override
  String get inviteFriendsForbiddenTitle => '無法使用好友邀請';

  @override
  String get inviteFriendsForbiddenDescription => '目前帳戶沒有使用好友邀請功能的權限。';

  @override
  String get inviteFriendsReturnToSettings => '返回設定';

  @override
  String get inviteFriendsRequestErrorTitle => '無法顯示邀請資訊';

  @override
  String get inviteFriendsRequestErrorDescription => '邀請服務暫時無法使用，請稍後重試。';

  @override
  String homeMemberGreeting(String name) {
    return '$name，你好';
  }

  @override
  String get homeMemberIntro => '在這裡查看投資情況與宿主里程。';

  @override
  String get homeMemberHeroTitle => '讓投資成為旅程。';

  @override
  String get homeMemberHeroBody => '用宿主里程，讓下一次旅行更近一步。';

  @override
  String get homeQuickActionsTitle => '快捷入口';

  @override
  String get homeFindFunds => '尋找基金';

  @override
  String get homeFindHotels => '尋找飯店';

  @override
  String get homeHostMiles => '宿主里程';

  @override
  String get homeMembershipExample => '以下會員資訊及數值為範例';

  @override
  String get homeViewReservations => '查看預訂';

  @override
  String get homeViewHeldFunds => '查看持有基金';

  @override
  String get homeBookWithMiles => '使用宿主里程預約';

  @override
  String get homeGuestBenefitsTitle => '宿主優待';

  @override
  String get homeGuestBenefitsBody => '未來的安心，當下的樂趣。';

  @override
  String get bannerFeatures => '服務特色';

  @override
  String get featuresInvestmentKicker => 'Why STELLAVIA — Investment';

  @override
  String get featuresStayKicker => 'Why STELLAVIA — Hotel Stay';

  @override
  String get featuresFaqEyebrow => 'FAQ';

  @override
  String get featuresDetailTitle => 'STELLAVIA 服務特色';

  @override
  String get featuresFuture1Title => '每份1萬日圓起，\n成為飯店宿主';

  @override
  String get featuresFuture1Body => '每份1萬日圓起即可投資宿主基金。無需大額資金，也能從小額開始投資飯店。';

  @override
  String get featuresFuture2Title => '不必受日常買賣判斷束縛，\n培育未來資產';

  @override
  String get featuresFuture2Body =>
      '預期收益率與運用期間在募集時明確告知，因此無需盯著行情判斷買賣，可邁向中長期資產形成。';

  @override
  String get featuresFuture3Title => '手續費免費，\n亦可中途出售';

  @override
  String get featuresFuture3Body => '一邊領取每月分紅，一邊可免費手續費中途出售。可隨人生規劃變化，靈活制定投資計畫。';

  @override
  String get featuresFutureNote =>
      '※ 收益率與運用期間均為預估，不保證未來的運用成果。\n※ 受不動產市場等因素影響，損益可能波動。\n※ 每月分紅僅限收入增益型適用基金。分配僅在基金產生利益時進行。\n※ 僅在找到買方時才能出售，不保證變現。\n※ 免費對象為我們公司收取的轉讓手續費。';

  @override
  String get featuresNow1Title => '持有投資，\n每月累積宿主里程';

  @override
  String get featuresNow1Body => '依宿主基金的運用餘額，每月獲得可用於住宿的「宿主里程」。獲取率與預約期間因等級而異。';

  @override
  String get featuresNow2Title => '使用宿主里程，\n預約飯店';

  @override
  String get featuresNow2Body => '使用累積的宿主里程預訂 STELLAVIA 飯店。除了投資回報，也能在當下享受旅行體驗。';

  @override
  String get featuresNow3Title => '入住預約的飯店，\n親身體驗';

  @override
  String get featuresNow3Body => '親自入住所投資或預約的飯店，切身感受數字與照片無法傳達的魅力。';

  @override
  String get featuresNowNote => '※ 宿主里程制度日後可能有所變更。\n※ 目前等級及里程獲取率請至我的頁面確認。';

  @override
  String get featuresFaqTitle => '常見問題';

  @override
  String get featuresFaqCta => '查看全部 FAQ';

  @override
  String get featuresFaq1Q => 'STELLAVIA 是什麼樣的服務？';

  @override
  String get featuresFaq1A =>
      '可從每份1萬日圓起投資飯店類宿主基金。除分配收益外，還可依運用餘額累積用於住宿的「宿主里程」，「宿主禮遇」是其最大特色。';

  @override
  String get featuresFaq2Q => '宿主註冊（會員註冊）需要費用嗎？';

  @override
  String get featuresFaq2A => '宿主註冊免費。';

  @override
  String get featuresFaq3Q => '最低可以投資多少？';

  @override
  String get featuresFaq3A => '每份1萬日圓起即可投資。';

  @override
  String get featuresFaq4Q => '如何累積宿主里程？';

  @override
  String get featuresFaq4A => '每月將全部基金的運用餘額乘以對應宿主等級的獲取率（月0.5～0.6%），即可獲得宿主里程。';

  @override
  String get featuresFaq5Q => '如何使用宿主里程預約？';

  @override
  String get featuresFaq5A =>
      '請在我的頁面的「可住宿飯店」中選擇有空房的日期、人數與客房。扣除宿主里程後預約即成立，並會立即收到確認郵件。';

  @override
  String get featuresReturnsFutureH => '追求投資回報';

  @override
  String get featuresReturnsFutureBody =>
      '投資預期年化 6〜10% 的宿主基金。\n無需盯著行情判斷買賣，邁向中長期資產形成。';

  @override
  String get featuresReturnsFutureNote =>
      '※預期年化收益因募集的宿主基金而異，不保證未來運用成果。\n※受不動產市況等因素影響，損益可能發生變動。';

  @override
  String get featuresReturnsNowH => '用宿主里程開啟旅程';

  @override
  String get featuresReturnsNowBody => '使用累積的宿主里程預訂 STELLAVIA 飯店，在當下享受旅行體驗。';

  @override
  String get benefitsStoriesEn => 'EARNING MILEAGE';

  @override
  String get benefitsStory1Label => 'STORY 01';

  @override
  String get benefitsStory1TagAmount => '投資額 10萬日圓';

  @override
  String get benefitsStoryTerm => '運用期間 12個月';

  @override
  String get benefitsStory1Step2Sub => '運用中';

  @override
  String get benefitsStory2Label => 'STORY 02';

  @override
  String get benefitsStory2TagAmount => '投資額 10萬＋100萬日圓';

  @override
  String get benefitsStory2RankUp => 'RANK UP ↑';

  @override
  String get benefitsStepEndSub => '運用結束';

  @override
  String get benefitsResultRankLabel => '等級';

  @override
  String get benefitsAssetLabel => '運用資產';

  @override
  String get benefitsMilesUnit => '里程';

  @override
  String get benefitsFundA => '基金A';

  @override
  String get benefitsFundB => '基金B';

  @override
  String get benefitsSimEyebrow => 'SIMULATION';

  @override
  String get benefitsSimLead => '輸入投資金額，即可估算可獲得的分配收益與宿主里程。';

  @override
  String get benefitsStoriesJp => '宿主里程獲取示例';

  @override
  String get benefitsStoriesLead => '投資方式不同，宿主里程與等級會如何變化？用兩個例子說明。';

  @override
  String get benefitsStoriesNote => '※ 獲得里程為參考值。等級與獲取率隨運用餘額變化。';

  @override
  String get benefitsTotalMilesLabel => '累計獲得里程';

  @override
  String get benefitsMonth1Full => '第1個月';

  @override
  String get benefitsMonth6Full => '第6個月';

  @override
  String get benefitsMonth12Full => '第12個月';

  @override
  String get benefitsMilesPerMonth => '里程／月';

  @override
  String get benefitsStory1Title => '從10萬日圓開始嘗試';

  @override
  String get benefitsStory2Title => '追加投資，等級升級';

  @override
  String get benefitsStory1Step1Action => '投資10萬日圓';

  @override
  String get benefitsStory1Step2Action => '每月累積里程';

  @override
  String get benefitsStory1Step3Action => '10萬日圓＋運用收益';

  @override
  String get benefitsStory2Step2Action => '追加投資100萬日圓';

  @override
  String get benefitsStory2Step3Action => '110萬日圓＋運用收益';

  @override
  String get benefitsAfter12Months => 'AFTER 12 MONTHS';

  @override
  String get homeLearnService => '查看服務詳情';

  @override
  String get homeSimulationTitle => '投資多少，可以住幾晚？';

  @override
  String get homeRankTitle => '投資越多，旅程越廣。';

  @override
  String get homeRankDetails => '了解等級制度';

  @override
  String get homeRegisterFree => '免費註冊會員';

  @override
  String get homeFeaturePreparing => '準備中，敬請期待。';

  @override
  String get homeMilesUnavailable => '暫時無法取得里程餘額。';

  @override
  String get homeMemberEyebrow => 'YADONUSHI MEMBER';

  @override
  String get homeGuestEyebrow => 'やどぬし';

  @override
  String get homeSimulationEyebrow => 'MILE SIMULATION';

  @override
  String get homeRankEyebrow => 'RANK';

  @override
  String get homeServiceTitle => '宿主禮遇';

  @override
  String get homeServiceAboutEyebrow => 'WHY STELLAVIA';

  @override
  String get homeServiceAboutTitle => '培養未來的安心，也讓當下的人生更豐盛。';

  @override
  String get homeServiceVideoPending => '影片準備中';

  @override
  String get homeServiceAboutBody =>
      '無需為了未來而犧牲當下，在培育資產的同時，也享受與家人、伴侶及重要之人共度的此刻。投資宿主基金，除了獲得投資回報，還可透過「宿主禮遇」累積可用於飯店住宿的「宿主里程」。這就是 STELLAVIA 提出的全新投資方式。';

  @override
  String get homeServiceBenefitsEyebrow => 'HOST BENEFITS';

  @override
  String get homeServiceBenefitsTitle => '透過宿主禮遇，開啟旅程';

  @override
  String get homeServiceBenefitsBody =>
      '「宿主禮遇」是宿主專屬權益，會依宿主基金的運用餘額每月累積「宿主里程」。使用累積的宿主里程預訂 STELLAVIA 飯店，開啟旅程。投資越持久，旅行的選擇與自由度越高。這就是 STELLAVIA 提出的「宿主禮遇」。';

  @override
  String get homeServiceReturnsEyebrow => 'TWO RETURNS';

  @override
  String get homeServiceReturnsTitle => '一次投資，兩種回報。';

  @override
  String get homeServiceFutureEyebrow => 'FUTURE';

  @override
  String get homeServiceFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get homeServiceFinancialTitle => '投資，培育未來';

  @override
  String get homeServiceFinancialBody =>
      '宿主基金每單位 1 萬日圓起投。可依各基金的預估收益率與運用期間選擇，實際收益不受保證。';

  @override
  String get homeServiceNowEyebrow => 'NOW';

  @override
  String get homeServiceExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get homeServiceExperienceTitle => '旅行豐盈當下';

  @override
  String get homeServiceExperienceBody =>
      '使用累積的宿主里程預訂 STELLAVIA 飯店。除了投資回報，也能在當下享受旅行體驗。';

  @override
  String get homeRankDetailTitle => '投資越多，旅行越廣。';

  @override
  String get homeRankDetailBody =>
      '依運用餘額分為5個等級。等級越高，宿主里程獲取率越高，可預約住宿的期間越長，里程有效期限也會延長。持續投資，讓旅行更加自由。';

  @override
  String get homeRankEligibilityNote =>
      '※頁面顯示的投資運用額為全部持有基金合計。等級判定與宿主里程發放，僅按《宿主里程服務規約》施行日（2026年12月1日）及之後開始募集的基金投資額計算（施行日前開始募集的基金不在對象內）。';

  @override
  String get homeRankDraftNotice =>
      '內部討論用草案｜獲取率尚未公開。制度及條款將在法規等確認後確定，數值和條件可能調整。';

  @override
  String get homeRankProvisionalLabel => '宿主等級（暫定）';

  @override
  String get homeRankInvestmentLabel => '運用餘額';

  @override
  String get homeRankRegularRange => '不足50萬日圓';

  @override
  String get homeRankBronzeRange => '50萬至不足200萬日圓';

  @override
  String get homeRankSilverRange => '200萬至不足500萬日圓';

  @override
  String get homeRankGoldRange => '500萬至不足1,000萬日圓';

  @override
  String get homeRankMasterRange => '1,000萬日圓及以上';

  @override
  String get homeRankRateLabel => '宿主里程獲取率（每月）';

  @override
  String get homeRankValidityLabel => '宿主里程有效期';

  @override
  String get homeRankBookingLabel => '住宿預約';

  @override
  String get homeRankAdvanceLabel => '住宿預約時間（入住日）';

  @override
  String get homeRankRoomsLabel => '可同時保有的預約數量';

  @override
  String homeRankMonths(int count) {
    return '$count個月';
  }

  @override
  String homeRankAdvanceMonths(int count) {
    return '入住前$count個月起';
  }

  @override
  String homeRankRooms(int count) {
    return '最多$count間';
  }

  @override
  String get homeServiceStartEyebrow => 'HOW TO START';

  @override
  String get homeServiceStartTitle => 'STELLAVIA 入門方式';

  @override
  String get homeServiceStep1Title => '免費註冊成為宿主';

  @override
  String get homeServiceStep1Body => '只需一支手機，隨時隨地即可輕鬆完成會員（宿主）註冊。';

  @override
  String get homeServiceStep2Title => '選擇宿主基金';

  @override
  String get homeServiceStep2Body => '確認預估收益率與運用期間後，選擇要投資的宿主基金。';

  @override
  String get homeServiceStep3Title => '累積宿主里程';

  @override
  String get homeServiceStep3Body => '依運用餘額及對應等級，每月累積宿主里程。';

  @override
  String get homeServiceStep4Title => '入住飯店';

  @override
  String get homeServiceStep4Body => '使用累積的宿主里程，預訂 STELLAVIA 飯店。';

  @override
  String get homeServiceMemberNote => '已成為正式會員的用戶可直接選擇基金。';

  @override
  String get hotelHomeTitle => '酒店';

  @override
  String get hotelHomeDatesGuests => '入住日期・人數';

  @override
  String get hotelHomeArea => '區域';

  @override
  String hotelHomeResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '有空房的酒店　$countString家';
  }

  @override
  String get hotelMilesEntryDescription => '根據等級和餘額預約適用酒店';

  @override
  String get hotelMilesTitle => '使用宿主里程入住';

  @override
  String get hotelMilesDescription => '查看會員等級適用的酒店和日期。';

  @override
  String get hotelMilesPreview => '設計預覽 · 目前為範例資料，暫不可預約。';

  @override
  String get hotelMilesRooms => '還可預約的房間數';

  @override
  String hotelMilesRoomValue(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 間';
  }

  @override
  String get hotelMilesAdvanceNotice => 'BRONZE會員可從入住日期前3個月開始預約，無法選擇期間以外的日期。';

  @override
  String get hotelMilesEligibleHotels => '適用酒店';

  @override
  String hotelMilesEligibility(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '適用宿主里程 · 每晚需 $countString 里程';
  }

  @override
  String get hotelMilesSelectHotel => '選擇這間飯店';

  @override
  String hotelMilesPerNight(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 里程/晚';
  }

  @override
  String get hotelMilesChoose => '選擇酒店和日期';

  @override
  String get hotelMilesSampleName => '白馬 MIZUHO';

  @override
  String get hotelMilesSampleLocation => '白馬・長野';

  @override
  String get homeDataLoadError => '資料更新失敗。';

  @override
  String homeMilesBalanceLabel(String balance) {
    return '可用宿主里程：$balance';
  }

  @override
  String homeRankRangeBetween(String minimum, String maximum) {
    return '$minimum ～ $maximum';
  }

  @override
  String homeRankRangeFrom(String minimum) {
    return '$minimum及以上';
  }

  @override
  String get homeRankLabel => '宿主等級';

  @override
  String get homeRankRulesEmpty => '無法取得等級資訊。';

  @override
  String get simResultTitle => '試算結果';

  @override
  String get simHotelPriceNote =>
      '※ 所示里程為未來一年內可預訂日期中的最低參考值，實際所需里程因入住日期、房型及空房情況而異。';

  @override
  String get simResultEyebrow => 'RESULT';

  @override
  String get simReadyToRun => '輸入條件後點擊\n「開始試算」\n即可查看配息與宿主優待預估。';

  @override
  String get simConditionsChanged => '條件已變更，請重新試算。';

  @override
  String get simRunAction => '試算';

  @override
  String get simPointsHotelsTitle => '目前里程可入住的飯店';

  @override
  String get simPointsHotelsEmpty => '目前里程暫無可入住飯店';

  @override
  String simPointsHotelStay(String points, int nights) {
    return '每晚 $points 里程起 · 約 $nights 晚';
  }

  @override
  String get simFundTermsUnavailable => '暫時無法取得此基金的試算條件。';

  @override
  String get simTitle => '模擬試算';

  @override
  String get simInvestment => '投資金額';

  @override
  String get simTenThousandYen => '萬日圓';

  @override
  String get simAmountMinimum => '1萬日圓（1份）';

  @override
  String get simAmountMaximum => '5,000萬日圓';

  @override
  String get simAnnualRate => '預期年化收益率';

  @override
  String get simTerm => '營運期限';

  @override
  String get simMonthsUnit => '個月';

  @override
  String get simDividendType => '配息類型';

  @override
  String get simIncome => '收益型';

  @override
  String get simCapital => '資本型';

  @override
  String get simMonthlyPayment => '每月配息';

  @override
  String get simMaturityPayment => '到期一次性';

  @override
  String get simMonthlyDividend => '每月配息';

  @override
  String get simTermDividend => '配息（到期一次性）';

  @override
  String get simTotalReceived => '合計領取額';

  @override
  String get simEarnedMiles => '累計獲得里程';

  @override
  String simMiles(String value) {
    return '$value 里程';
  }

  @override
  String get simEstimateNote =>
      '※ 收益率與運用期間均為預估，不保證未來的運用成果。\n※ 宿主里程制度日後可能有所變更。\n※ 本模擬結果僅為概算。住宿所需里程依目前標準估算，並會因飯店及季節而異。\n※ 顯示的等級及可獲得里程為首次投資時的參考。目前等級及獲取率請至我的頁面確認。';

  @override
  String get simRegister => '免費註冊會員並開始';

  @override
  String get simTotalDividend => '累計配息';

  @override
  String get simFinancialTitle => '配息';

  @override
  String get simExperienceTitle => '宿主優待';

  @override
  String get simRank => '等級';

  @override
  String get simMonthlyRateLabel => '月次';

  @override
  String get simMonthlyMiles => '每月獲得里程';

  @override
  String get simTiming => '領取時機';

  @override
  String simTimingIncome(int months) {
    return '每月領取＋本金於$months個月後償還';
  }

  @override
  String simTimingCapital(int months) {
    return '全部於$months個月後（本金＋配息）';
  }

  @override
  String get simFinancialEyebrow => 'FINANCIAL RETURN';

  @override
  String get simExperienceEyebrow => 'EXPERIENCE RETURN';

  @override
  String get hotelMilesLogin => '登入查看宿主優待';

  @override
  String get hotelMilesBookingPending => '可查看飯店清單，宿主里程預約流程準備中。';

  @override
  String get hotelMilesDateIneligible => '所選日期不適用宿主里程';

  @override
  String get hotelMilesDateEligible => '所選日期適用宿主里程';

  @override
  String get hotelMilesRequiredUnknown => '所需里程：—';

  @override
  String hotelMilesAdvanceMonths(int months) {
    return '目前等級可提前$months個月預約入住。';
  }

  @override
  String get hotelMilesLoadMore => '載入更多';

  @override
  String get myPageChartAssets => '資產';

  @override
  String get myPageChartAvailable => '可用餘額';

  @override
  String get myPageChartCashHint => '可用於入出金與投資的待機資金';

  @override
  String get hostManageDividendYenUnit => '（單位：日圓）';

  @override
  String get myPageChartDividendUnit => '（單位：千日圓）';

  @override
  String get myPageChartMilesBalance => '宿主里程餘額';

  @override
  String get myPageMilesHistoryUnit => 'mile';

  @override
  String get manageTierRoomsHint => '※可同時預約的房間上限。退房後額度會恢復。';

  @override
  String manageMilesPrevMonth(String ym) {
    return '$ym（上月）';
  }

  @override
  String manageMilesThisMonth(String ym) {
    return '$ym（本月）';
  }

  @override
  String manageMilesNextMonth(String ym) {
    return '$ym（下月）';
  }

  @override
  String get manageMilesEarnedDone => '宿主里程（已獲得）';

  @override
  String get manageMilesEarnedPlan => '宿主里程（預計獲得）';

  @override
  String get manageMilesCumulative => '累計獲得宿主里程';

  @override
  String get manageTierCumulativeMiles => '累計獲得里程';

  @override
  String get myPageMilesHistoryLink => '里程明細';

  @override
  String get myPageMilesHistoryTitle => '宿主里程明細';

  @override
  String myPageMilesHistoryCount(int count) {
    return '最近$count筆';
  }

  @override
  String get myPageMilesHistoryEmpty => '暫無里程明細';

  @override
  String get myPageMilesHistoryError => '里程明細載入失敗';

  @override
  String get myPageMilesHistoryFirstInvestEarn => '首次基金活動';

  @override
  String get myPageMilesHistoryFirstIdentifyEarn => '投資人註冊活動';

  @override
  String get myPageMilesHistoryRefund => '返還';

  @override
  String get myPageMilesHistoryEarn => '獲得';

  @override
  String get myPageMilesHistoryUse => '利用';

  @override
  String get myPageMilesHistoryExpired => '過期';

  @override
  String get myPageMilesHistoryOther => '其他';

  @override
  String get hostMilesNoExpiry => '無期限';

  @override
  String myPageMilesHistoryExpiryDate(String date) {
    return '過期時間：$date';
  }

  @override
  String get myPageMilesHistoryNext => '下一頁';

  @override
  String get myPageMilesHistoryPrev => '上一頁';

  @override
  String get hostManageFundExpectDisclaimer => '*不保證將來的償還與配息。';

  @override
  String get hostManageFundExpectPrincipalUnit => '(單位: 萬日圓)';

  @override
  String get hostManageResidencyUnknown => '暫時無法確認居住者身分，無法顯示入金帳戶。';

  @override
  String get hostManageOverseasBankEmpty => '此基金暫無海外入金帳戶。';

  @override
  String get hostManageFundBankEmpty => '暫無匯款帳戶資料';

  @override
  String get hostManageBankFee => '※匯款手續費由客戶自行負擔。請注意匯款金額，避免扣除手續費後入金不足。';

  @override
  String get hostManageFundTabApplying => '應募中';

  @override
  String get hostManageFundTabPending => '入金前';

  @override
  String get hostManageFundTabBeforeOperation => '運用前';

  @override
  String get hostManageFundEmptyBeforeOperation => '暫無運用前的基金';

  @override
  String get hostManageFundTabRunning => '運用中';

  @override
  String get hostManageFundTabRedeem => '償還・配息預定';

  @override
  String get hostManageFundTabDividend => '配息實績';

  @override
  String get hostManageFundEmptyHint => '您可以在宿主基金列表中選擇感興趣的基金並申請。';

  @override
  String get hostManageFundPendingHint => '申請後待入金的基金將在這裡顯示。';

  @override
  String get hostManageFundWithdraw => '撤回申請';

  @override
  String get hostManageFundOperatingUnits => '運用口數';

  @override
  String get hostManageFundDistribution => '分配明細';

  @override
  String get hostManageFundEmptyApplying => '暫無應募中的基金';

  @override
  String get hostManageFundEmptyPending => '暫無待入金的基金';

  @override
  String get hostManageFundEmptyRunning => '暫無運用中的基金';

  @override
  String get hostManageFundEmptyDividend => '暫無配息實績';

  @override
  String get hostManageFundExpectTotal => '合計';

  @override
  String get hostManageFundExpectPrincipal => '預定償還額';

  @override
  String get hostManageFundExpectBenefit => '預定配息額';

  @override
  String get hostManageFundThisMonth => '本月';

  @override
  String get hostManageFundNextMonth => '下月';

  @override
  String get hostManageFundBankAccount => '匯款帳戶';

  @override
  String get hostManageFundBankConfirm => '確認匯款帳戶';

  @override
  String get hostManageFundDepositDue => '入金期限';

  @override
  String get hostManageFundDividendDate => '日期';

  @override
  String get hostManageFundDividendAmount => '配息額';

  @override
  String get hostManageFundDividendReceived => '入金額';

  @override
  String get hostManageFundDividendReceivedHint => '為配息額扣除源泉徵收稅額後的金額。';

  @override
  String get hostManageFundYieldFloating => '浮動收益';

  @override
  String hostManageFundYieldFixedFloating(String pct) {
    return '$pct% ＋ 浮動收益';
  }

  @override
  String get hostManageFundMonthUnit => '個月';

  @override
  String get hostManageFundApplyAmount => '應募額';

  @override
  String get hostManageFundApplyUnits => '應募口數';

  @override
  String get hostManageFundExpectRange1y => '未來1年間';

  @override
  String get hostManageFundExpectRange3y => '未來3年間';

  @override
  String get hostManageFundExpectRange5y => '未來5年間';

  @override
  String get hostManageFundName => 'ファンド名';

  @override
  String get hostManageFundYield => '預期收益率';

  @override
  String get hostManageFundPeriod => '運用期間';

  @override
  String get hostManageGoFundList => '查看基金列表';

  @override
  String get myPageChartOperating => '運用餘額';

  @override
  String get myPageChartDividends => '累計分紅';

  @override
  String get myPageChartMiles => '宿主里程';

  @override
  String get myPageChartMileUnit => 'mile';

  @override
  String get myPageChartYenUnit => '日圓';

  @override
  String get myPageChartRange => '時間範圍';

  @override
  String myPageChartYears(int years) {
    return '近$years年';
  }

  @override
  String get myPageChartLoadFailed => '資料載入失敗';

  @override
  String get myPageChartEmpty => '此期間暫無資料';

  @override
  String get myPageRankAbout => '關於等級';

  @override
  String get myPageMembershipMonthlyRate => '每月里程獲得率';

  @override
  String get myPageRankAumNote => '（不含2026年11月及以前的出資）';

  @override
  String get myPageRankRate => '里程獲得率';

  @override
  String get myPageRankMax => '已達到最高等級';

  @override
  String get myPageNextRankTitle => '距離下一等級';

  @override
  String get myPageNextRankBalance => '尚需投資餘額';

  @override
  String get myPageAssetMenu => '資產與投資管理';

  @override
  String get myPageSupportMenu => '會員資訊與支援';

  @override
  String get myPageAccountSettings => '帳戶、銀行卡與安全設定';

  @override
  String get myPageFaqContact => '常見問題與聯絡我們';

  @override
  String get myPageIdentityDone => '身分已驗證';

  @override
  String get myPageIdentityIncomplete => '身分驗證未完成';

  @override
  String get myPageRankGap => '距離下一等級還需運用餘額';

  @override
  String get myPageRankRoomUnit => '間';

  @override
  String get myPageRankBooked => '預約中';

  @override
  String get myPageRankExpiring => '即將失效';

  @override
  String get myPageRankExpiryTitle => '宿主里程到期明細';

  @override
  String get myPageRankExpiryEmpty => '暫無即將到期的宿主里程。';

  @override
  String get mainTabBookings => '住宿管理';

  @override
  String myPageAssetGreeting(String name) {
    return '$name的資產狀況';
  }

  @override
  String get myPageAssetHelper => '一覽總資產與宿主里程。';

  @override
  String get myPageHideAmounts => '隱藏金額';

  @override
  String get myPageShowAmounts => '顯示金額';

  @override
  String get hotelManagementUnpaidOrders => '待付款的預約';

  @override
  String get hotelManagementNoUnpaidOrders => '暫無待付款的預約';

  @override
  String get hotelManagementConcurrent => '里程同時預約';

  @override
  String hotelManagementRoomQuota(String used, String max) {
    return '$used / $max 間';
  }

  @override
  String get hotelManagementCapacity => '同時預約持有數';

  @override
  String get hotelManagementCapacityHint => '目前等級可預約的上限';

  @override
  String get hotelManagementNextTrip => '預約下一次旅行';

  @override
  String get hotelManagementNextTripHint => '尋找可使用宿主里程的酒店';

  @override
  String get hotelManagementLoadFailed => '無法取得預約室數';

  @override
  String get hotelDetailMilesQuoteAfterSelection => '選房後計算總里程';

  @override
  String get hotelDetailDecreaseRoom => '減少客房';

  @override
  String get hotelDetailIncreaseRoom => '增加客房';

  @override
  String get hotelDetailSelection => '已選';

  @override
  String get hotelDetailRequiredMiles => '所需總里程';

  @override
  String get hotelDetailStayTotal => '住宿總價';

  @override
  String get hotelDetailEstimatedMiles => '預約後預計剩餘里程';

  @override
  String get hotelDetailEstimatedRooms => '預約後預計可預約室數';

  @override
  String hotelRoomExtraGuests(int count) {
    return '額外 $count 人';
  }

  @override
  String hotelRoomExtraGuestsMiles(int count, String miles) {
    return '額外 $count 人，+$miles 里程';
  }

  @override
  String get hotelDetailNoVacancy => '已滿房';

  @override
  String get hotelDetailRoomAllowanceUsed => '可訂房間額度已用完';

  @override
  String hotelDetailMilesShortfall(String amount) {
    return '再選一間還差 $amount 里程。';
  }

  @override
  String get hotelDetailEstimateNotice => '此處為預估，實際里程與室數將在預約確認時更新。';

  @override
  String get hotelBookWithoutMiles => '不使用里程預訂';

  @override
  String get hotelAcceptCancellationPolicy => '我同意取消政策';

  @override
  String get hotelCancellationPolicyUnavailable => '暫時無法取得取消政策。';

  @override
  String get hotelDetailMilesInsufficient => '宿主里程不足。';

  @override
  String get hotelDetailRoomsInsufficient => '超出可預約室數。';

  @override
  String get hotelDetailMilesUnavailable => '無法取得目前條件的里程報價。';

  @override
  String get hotelDetailMilesPending => '里程預約流程準備中';

  @override
  String get hotelDetailProceed => '繼續預約';

  @override
  String get hotelDetailRoomsHeading => 'ROOMS';

  @override
  String get hotelSortNone => '不選擇';

  @override
  String hotelMilesReferenceStayFrom(String count) {
    return '$count 里程起';
  }

  @override
  String hotelMilesReferenceStay(String count) {
    return '$count 里程';
  }

  @override
  String get hotelQuoteAssigning => '正在分配入住人數…';

  @override
  String get hotelQuoteCalculating => '正在計算合計里程…';

  @override
  String get hotelQuoteFailed => '里程報價取得失敗，請重試。';

  @override
  String get myPageShortcutSummary => '資產概覽';

  @override
  String get myPageShortcutFunds => '宿主基金管理';

  @override
  String get myPageShortcutMiles => '宿主里程管理';

  @override
  String get myPageShortcutDocuments => '各類文件';

  @override
  String get secondaryMarketManage => '買賣管理';

  @override
  String get secondaryMarketPurchases => '我的購買';

  @override
  String get secondaryMarketSales => '我的出售';

  @override
  String get secondaryMarketApplicationDetail => '購買申請詳情';

  @override
  String get secondaryMarketApplications => '購買申請';

  @override
  String get secondaryMarketNoApplications => '暫無購買申請';

  @override
  String get secondaryMarketLoadMore => '載入更多';

  @override
  String get secondaryMarketRefresh => '重新整理狀態';

  @override
  String get secondaryMarketStateSubmitted => '待審核';

  @override
  String get secondaryMarketStateRejected => '已駁回';

  @override
  String get secondaryMarketStatePayment => '待財務確認到帳';

  @override
  String get secondaryMarketStateCompleted => '購買成功';

  @override
  String get secondaryMarketStateExpired => '已失效';

  @override
  String get secondaryMarketStateWithdrawn => '已撤回';

  @override
  String get secondaryMarketStateUnknown => '狀態待確認';

  @override
  String get secondaryMarketListingValid => '出售中';

  @override
  String get secondaryMarketListingInvalid => '掛單已失效';

  @override
  String get secondaryMarketContract => '電子契約';

  @override
  String get secondaryMarketContractUnsigned => '未簽署';

  @override
  String get secondaryMarketContractSigned => '已簽署';

  @override
  String get secondaryMarketContractPending => '未生效';

  @override
  String get secondaryMarketContractEffective => '已生效';

  @override
  String get secondaryContractCompleted => '已完成';

  @override
  String get secondaryContractDeclined => '已放棄';

  @override
  String get secondaryContractTodoCount => '待處理';

  @override
  String get secondaryContractEmailMissing => '請確認註冊信箱。';

  @override
  String get secondaryContractEmailSent => '已受理契約郵件寄送請求。';

  @override
  String get secondaryContractProcedure => '簽約流程';

  @override
  String get secondaryBuyerContractReview => '電子契約確認中';

  @override
  String get secondaryMarketContractTodo => '待您簽約';

  @override
  String get secondaryMarketAwaitingSignature => '待簽約';

  @override
  String get secondaryMarketViewContract => '查看電子契約';

  @override
  String get secondaryMarketSign => '去簽約';

  @override
  String get secondaryContractProgress => '辦理進度';

  @override
  String get secondaryMarketSignatureHint => '請在框內簽名';

  @override
  String get secondaryMarketClearSignature => '重寫';

  @override
  String get secondaryMarketConfirmSignature => '確認簽署';

  @override
  String get secondaryMarketSignatureFailed => '簽署失敗，請返回重新整理後重試。';

  @override
  String get secondaryMarketSignPending => '簽約操作暫不可用，請聯絡客服。';

  @override
  String get secondaryMarketPaymentPending => '請等待入金指引，最終到帳狀態以財務確認為準。';

  @override
  String get secondaryPurchaseBreakdown => '申請明細';

  @override
  String get secondaryApprovedUnits => '審核通過口數';

  @override
  String get secondaryApprovedAmount => '審核通過金額';

  @override
  String get secondaryApprovedAt => '審核時間';

  @override
  String get secondaryPaymentReceivedAt => '到帳時間';

  @override
  String get secondaryListingDetail => '掛單詳情';

  @override
  String get secondaryListedAt => '出品時間';

  @override
  String get secondaryListingNumber => '掛單編號';

  @override
  String get secondaryMarketProcessId => '申請編號';

  @override
  String get secondaryMarketContractId => '契約編號';

  @override
  String get secondaryMarketCancelListing => '撤銷掛單';

  @override
  String get secondaryMarketCancelApplication => '撤回申請';

  @override
  String get secondaryMarketSubmittedNotice => '購買申請已提交，請在買賣管理中查看審核、簽約及入金狀態。';

  @override
  String get secondaryMarketSellUnavailable => '此筆持倉目前不可出售，請重新整理後重試。';

  @override
  String myPageResaleMaxUnitsNotice(int count) {
    return '最多可出售 $count 口';
  }

  @override
  String get secondaryMarketActiveSalesTitle => '出售中掛單';

  @override
  String get secondaryMarketActiveSalesEntry => '查看出售中掛單';

  @override
  String get secondaryMarketActiveSalesEmpty => '這筆購買記錄暫無出售中掛單';

  @override
  String get hotelExtraGuestMilesTitle => '額外入住人員參考里程';

  @override
  String get hotelExtraGuestMilesNotice => '按房型顯示全部房間、整個住宿期間的參考里程；總里程以報價結果為準。';

  @override
  String get tradeTabSell => '賣出基金';

  @override
  String get tradeTabBuy => '買入基金';

  @override
  String get tradeTabHistory => '買賣紀錄';

  @override
  String get tradeSubSell => '賣出';

  @override
  String get tradeSubBuy => '認購';

  @override
  String get tradeInvestAmount => '運用投資額';

  @override
  String get tradeSellApply => '賣出申請';

  @override
  String get tradeEmptySell => '暫無可賣出的基金';

  @override
  String get tradeNewOfferings => '新規募集';

  @override
  String get tradeMemberTransfers => '會員間轉讓';

  @override
  String get tradeAvailableApplyUnits => '可申購口數';

  @override
  String get tradeEmptyBuy => '暫無可買入的基金';

  @override
  String get tradeEmptyHistorySell => '暫無賣出申請';

  @override
  String get tradeEmptyHistoryBuy => '暫無認購申請';

  @override
  String get investorTypeTitle => '選擇投資者類型';

  @override
  String get personalInvestor => '個人投資者';

  @override
  String get corporateInvestor => '法人投資者';

  @override
  String get personalInvestorNote => '以本人名義申請。';

  @override
  String get corporateInvestorNote => '以法人名義申請。';

  @override
  String get corporateVerificationTitle => '法人認證';

  @override
  String get corporateStatusTitle => '目前申請狀態';

  @override
  String get corporatePrepareTitle => '需要準備的資料';

  @override
  String get corporateProcessNote =>
      '提交法人資料與文件後，請依指示郵寄正本。收到公司寄送的信件並完成最終確認後，法人認證即完成。';

  @override
  String get corporatePrepareBody =>
      '請準備登記事項證明書、代表者身分證件及法人名義的日本國內銀行帳戶。委託他人辦理時，還需要委任狀及受任者身分證件。';

  @override
  String get corporateRefresh => '重新整理狀態';

  @override
  String corporateStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'DRAFT': '未提交',
      'SUBMITTED': '已提交',
      'CUSTOMER_MAILED': '原件已寄出',
      'APPROVED': '資料審核通過',
      'ADMIN_MAILED': '公司已寄出',
      'MAILED': '公司已寄出',
      'RECEIVED': '已收件，等待最終確認',
      'CONFIRMED': '認證完成',
      'REJECTED': '已退回',
      'EXPIRED': '已過期',
      'other': '狀態暫不可用',
    });
    return '$_temp0';
  }

  @override
  String get corpFormCompany => '法人資料';

  @override
  String get corpFormRep => '代表者資料';

  @override
  String get corpFormHandler => '交易辦理人';

  @override
  String get corpFormStart => '開始填寫';

  @override
  String get corpFormResume => '繼續填寫';

  @override
  String get corpFormReview => '核對已填內容';

  @override
  String get corpFormReviewTitle => '核對資料與申請';

  @override
  String get corpLoginEmail => '登入用電子郵件地址';

  @override
  String get corpFormBusinessName => '法人名稱';

  @override
  String get corpFormBusinessKana => '法人名稱（片假名）';

  @override
  String get corpFormForm => '法人類型';

  @override
  String get corpFormNumber => '法人編號';

  @override
  String get corpPostalReentryMessage => '請核對郵遞區號後重新輸入。';

  @override
  String get corpPostalReenter => '重新輸入';

  @override
  String get corpFormPostal => '郵遞區號';

  @override
  String get corpFormOffice => '總公司所在地';

  @override
  String get corpFormFounded => '成立日期';

  @override
  String get corpFormPhone => '電話號碼';

  @override
  String get corpFormBusiness => '業務內容';

  @override
  String get corpFormPurpose => '交易目的';

  @override
  String get corpFormOtherPurpose => '具體交易目的';

  @override
  String get corpFormName => '姓名';

  @override
  String get corpFormKana => '姓名（片假名）';

  @override
  String get corpFormRole => '職務';

  @override
  String get corpFormAddress => '現住址';

  @override
  String get corpFormBirth => '出生日期';

  @override
  String get corpFormEmail => '電子郵件';

  @override
  String get corpFormDepartment => '部門及職務';

  @override
  String get corpFormSelf => '代表者本人';

  @override
  String get corpFormDelegate => '受任者';

  @override
  String get corpFormRequired => '必填';

  @override
  String get corpFormMissing => '請填寫或選擇。';

  @override
  String get corpFormInvalidKana => '請輸入全形片假名。';

  @override
  String get corpFormInvalidNumber => '請輸入13位數字。';

  @override
  String get corpFormInvalidPostal => '請輸入7位郵遞區號。';

  @override
  String get corpFormInvalidDate => '請按 YYYY-MM-DD 輸入有效日期。';

  @override
  String get corpFormInvalidEmail => '請輸入有效電子郵件。';

  @override
  String get corpFormSurplus => '運用閒置資金';

  @override
  String get corpFormAsset => '資產管理';

  @override
  String get corpFormOther => '其他';

  @override
  String get corpFormMember => '會員註冊';

  @override
  String get corpFormStep => '步驟';

  @override
  String get corpFormRepHint => '請填寫登記的代表者資料。';

  @override
  String get corpFormCompanyHint => '請填寫法人登記資料。';

  @override
  String get corpFormHandlerHint => '請選擇辦理人。';

  @override
  String get corpFormSelfHint => '使用已填寫的代表者資料。';

  @override
  String get corpFormDelegateHint => '由獲授權的受任者辦理。';

  @override
  String get corpOwnerTitle => '實質支配者';

  @override
  String get corpOwnerHint => '請填寫實際控制法人的人員情況。';

  @override
  String get corpOwnerDefinition => '包括持有超過25%出資或表決權，或以其他方式實際控制法人的人員。';

  @override
  String get corpOwnerYes => '有實質支配者';

  @override
  String get corpOwnerNo => '沒有實質支配者';

  @override
  String get corpOwnerUnknown => '不清楚';

  @override
  String get corpOwnerMinimum => '請至少新增一名實質支配者。';

  @override
  String get corpOwnerList => '已新增人員';

  @override
  String get corpOwnerAdd => '新增實質支配者';

  @override
  String get corpOwnerEdit => '編輯實質支配者';

  @override
  String get corpOwnerDelete => '刪除';

  @override
  String get corpOwnerDeletePrompt => '刪除此人嗎？';

  @override
  String get corpOwnerCountry => '國籍／居住國';

  @override
  String get corpOwnerControl => '控制方式';

  @override
  String get corpOwnerOwnership => '出資或表決權超過25%';

  @override
  String get corpOwnerInfluence => '其他實質控制';

  @override
  String get corpOwnerPercentage => '持有比例';

  @override
  String get corpOwnerSave => '儲存變更';

  @override
  String get corpOwnerConfirmAdd => '確認新增';

  @override
  String get corpBankTitle => '出金帳戶';

  @override
  String get corpBankHint => '僅首次申請時登記。';

  @override
  String get corpBankDomesticError => '請輸入日本國內金融機構名稱。';

  @override
  String get corpBankUnknownBranch => '請核對該銀行的分行名稱與分行代碼。';

  @override
  String get corpBankHolderMismatch => '帳戶名義（片假名）必須與法人名片假名一致。';

  @override
  String get corpBankNoticeTitle => '法人名義的日本國內帳戶';

  @override
  String get corpBankNotice => '請正確填寫以法人名義開立的日本國內銀行帳戶。';

  @override
  String get corpBankOtherHint => '選擇其他銀行可手動輸入銀行名稱。';

  @override
  String get corpBankManual => '其他銀行名稱';

  @override
  String get corpBankSavings => '儲蓄';

  @override
  String get corpBankBranchError => '請輸入3位半形數字分行代碼。';

  @override
  String get corpBankNumberError => '請輸入7位半形數字帳號。';

  @override
  String get corpDocsTitle => '必要文件';

  @override
  String get corpDocsCompany => '法人文件';

  @override
  String get corpDocsIdentity => '身分證明文件';

  @override
  String get corpDocsHint => '請提供清晰可讀的文件，每份不超過 10 MB。';

  @override
  String get corpDocsRegistry => '法人登記事項證明書';

  @override
  String get corpDocsSeal => '法人印鑑證明書';

  @override
  String get corpDocsDelegation => '委任狀';

  @override
  String get corpDocsEvidence => '實質控制人證明文件';

  @override
  String get corpDocsFront => '正面';

  @override
  String get corpDocsBack => '背面';

  @override
  String get corpDocsType => '證件類型';

  @override
  String get corpDocsPickFromFiles => '從檔案中選擇';

  @override
  String get corpDocsSelect => '＋ 選擇檔案';

  @override
  String get corpDocsReplace => '更換';

  @override
  String get corpDocsUploading => '上傳中…';

  @override
  String get corpDocsFailed => '上傳失敗，請重試或更換檔案。';

  @override
  String get corpDocsInvalid => '請檢查檔案格式和大小，無法選擇空檔案。';

  @override
  String get corpDocsMail => '請上傳近六個月內核發的登記事項證明書，並於申請後郵寄正本。';

  @override
  String get corpDocsSides => '駕駛執照及在留卡需上傳正反面，個人編號卡僅需正面。';

  @override
  String get corpDocsDiscard => '取消本次選擇';

  @override
  String get corpReviewHint => '請核對以下資料後提交申請。';

  @override
  String get corpReviewTerms => '必填聲明';

  @override
  String get corpReviewAnti => '本法人及相關人員不屬於反社會勢力。';

  @override
  String get corpReviewAntiBody => '我已核實法人及相關人員的情況，並作此聲明。';

  @override
  String get corpReviewMail => '我已確認郵寄手續。';

  @override
  String get corpReviewMailBody => '我會寄送所需正本並簽收寄來的文件。';

  @override
  String get corpReviewSubmit => '同意並申請';

  @override
  String get corpReviewEdit => '修改申請資料';

  @override
  String get corpReviewMissing => '未附上';

  @override
  String get corpReviewFailed => '申請未獲受理，請核對填寫內容。';

  @override
  String get corpCorrectionPending =>
      '暫時無法確認本次修正是否已受理。已填寫的資料保留在目前頁面，請稍後重新查詢受理狀態。';

  @override
  String get corpReviewUnknown => '暫時無法確認提交結果，請先查看申請狀態。';

  @override
  String get corpReviewCheck => '查看受理狀態';

  @override
  String get corpReviewAccepted => '法人認證申請已受理。';

  @override
  String get corpReviewUnconfirmed => '尚未查到已受理的申請，請重新核對資料和聲明。';

  @override
  String get corpProgressSuccess => '申請已受理';

  @override
  String get corpProgressSuccessBody => '法人認證申請已提交。';

  @override
  String get corpProgressNext => '請確認後續步驟';

  @override
  String get corpMailDestinationTitle => '郵寄地址';

  @override
  String get corpMailRepresentativeOriginal => '請寄送登記事項證明書（謄本）正本。';

  @override
  String get corpMailDelegateOriginals => '請一併寄送登記事項證明書（謄本）正本及已填妥並蓋章的委任狀正本。';

  @override
  String get corpProgressMailHint =>
      '請寄送登記事項證明書（謄本）正本。由受任者辦理時，請一併寄送已填妥並蓋章的委任狀正本。';

  @override
  String get corpMailDestination =>
      '〒543-0061\n大阪府大阪市天王寺区伶人町2-31\nStella Asset株式会社\n「StellaVia」事務局 宛';

  @override
  String get corpProgressApplicant => '申請法人';

  @override
  String get corpProgressTrading => '何時可以開始交易';

  @override
  String get corpProgressTradingHint => '完成文件審查、簽收及最終確認後，即可申請投資。';

  @override
  String get corpProgressOpen => '查看申請進度';

  @override
  String get corpBackHome => '返回首頁';

  @override
  String get corpProgressMyPage => '返回我的頁面';

  @override
  String get corpProgressTitle => '法人認證申請進度';

  @override
  String get corpProgressCorrection => '申請資料需要修改';

  @override
  String get corpProgressOriginal => '郵寄正本';

  @override
  String get corpProgressReview => '文件審查';

  @override
  String get corpProgressCompanyMail => '公司寄出文件';

  @override
  String get corpProgressReceipt => '簽收文件';

  @override
  String get corpProgressFinal => '最終確認';

  @override
  String get corpProgressSubmitted => '申請已提交';

  @override
  String get corpProgressAction => '需要您處理';

  @override
  String get corpProgressReviewing => '文件審查中，請等待審查結果。';

  @override
  String get corpProgressReceiptHint => '收到公司寄出的文件後，請確認簽收。';

  @override
  String get corpProgressLatest => '最新通知';

  @override
  String get corpProgressSendOriginal => '請郵寄正本';

  @override
  String get corpProgressCheckReceipt => '已收到郵寄文件嗎？';

  @override
  String get corpMailSent => '正本已寄出';

  @override
  String get corpMailReceived => '我已收到文件';

  @override
  String get corpMailDetails => '請說明寄件情況。';

  @override
  String get corpMailAfterSend => '請在寄出後通知我們';

  @override
  String get corpMailOriginals => '請確認已寄出登記事項證明書正本。如曾提交委任狀，也請確認已寄出其正本。';

  @override
  String get corpMailMessage => '寄件說明';

  @override
  String get corpMailHint => '請填寫寄件日期、寄送方式或追蹤號碼。沒有追蹤號碼也可填寫寄件情況。';

  @override
  String get corpMailAfter => '送出後';

  @override
  String get corpMailAfterBody => '將返回申請進度頁並顯示最新狀態。';

  @override
  String get corpMailSubmit => '確認寄出並通知';

  @override
  String get corpMailConfirmTitle => '確認簽收';

  @override
  String get corpMailQuestion => '您已收到我們寄出的文件嗎？';

  @override
  String get corpMailConfirmAfter => '請在簽收後操作';

  @override
  String get corpMailConfirmBody => '請確認已收到文件，再點選下方按鈕。';

  @override
  String get corpMailNote => '備註（選填）';

  @override
  String get corpMailNoteHint => '如有需要請填寫備註';

  @override
  String get corpMailFinalCheck => '確認簽收後，我們將進行最終審核。';

  @override
  String get corpMailConfirm => '確認已簽收';

  @override
  String get corpMailNotYet => '尚未收到';

  @override
  String get corpMailUnavailable => '目前無法執行此操作，請查看申請進度。';

  @override
  String get corpMailUnknown => '暫時無法確認送出結果，請查看最新申請進度。';

  @override
  String get corpDetailView => '查看申請內容';

  @override
  String get corpDetailTitle => '法人會員資料';

  @override
  String get corpDetailInfo => '可查看已提交的申請資料。';

  @override
  String get corpDetailPeople => '代表者及交易經辦人';

  @override
  String get corpDetailExpand => '查看詳情';

  @override
  String get corpDetailFiles => '已提交附件';

  @override
  String get corpDetailPreview => '預覽已提交附件';

  @override
  String get corpDetailEmpty => '暫無登記資料';

  @override
  String get corpExpiredResubmit => '法人認證申請已過期。請點選下方修改按鈕，核對上次的申請資料後重新提交。';

  @override
  String get corpDetailCorrect => '修改申請內容';

  @override
  String get corpDetailEditTitle => '修正登記資料';

  @override
  String get corpDetailPrefill => '將帶入目前的申請資料。';

  @override
  String get corpDetailScopeTitle => '可修正的資料';

  @override
  String get corpDetailScope => '可修改法人、代表者、經辦人、實質控制人及附件。';

  @override
  String get corpDetailBank => '修正申請沿用已登記的出金帳戶。';

  @override
  String get corpDetailResubmit => '修改資料 → 核對附件 → 同意並重新提交';

  @override
  String get corpDetailChanges => '修改將於最終確認頁重新提交後生效。';

  @override
  String get corpDetailStart => '開始修正';

  @override
  String get corpDetailHide => '收合';

  @override
  String get corpVerifiedTitle => '法人認證已完成';

  @override
  String get corpVerifiedThanks => '感謝您完成認證。';

  @override
  String get corpVerifiedInvestorNote => '您可以使用法人投資者帳戶。';

  @override
  String get corpVerifiedNext => '下一步';

  @override
  String get corpVerifiedFundNote => '查看正在募集的基金，選擇基金後即可進入申請流程。';

  @override
  String get corpVerifiedType => '註冊類型';

  @override
  String get corpVerifiedStatus => '認證狀態';

  @override
  String get corpEditDone => '完成';

  @override
  String get corpVerifiedDone => '已完成';

  @override
  String get corpVerifiedView => '查看已登記的法人資料';

  @override
  String get corpVerifiedFunds => '查看基金';

  @override
  String get corpExitTitle => '退出認證流程？';

  @override
  String get corpExitSaved => '法人認證尚未完成。已提交的申請資料已儲存。';

  @override
  String get corpDraftExitSave => '離開時會將已填資料儲存至此裝置，下次使用同一帳號可繼續填寫。';

  @override
  String get corpDraftLoadFailed => '無法讀取草稿，請重試。';

  @override
  String get corpDraftSaveFailed => '無法儲存草稿，請在本頁重試。';

  @override
  String get corpDraftClearFailed => '申請已受理，請重試清除本機草稿。';

  @override
  String get corpExitDraft => '法人認證尚未完成，正在填寫的內容可能遺失。';

  @override
  String get corpExitStay => '繼續辦理';

  @override
  String get corpMailPending => '等待郵寄正本';

  @override
  String get corpMailOverview => '申請已受理，請郵寄所需文件正本。';

  @override
  String get corpMailProgress => '寄出正本後，請點選下方按鈕填寫寄件說明。';

  @override
  String get corpStatusLabel => '目前狀態';

  @override
  String get corpFlowLabel => '認證流程';

  @override
  String get corpApplicationLabel => '申請資訊';

  @override
  String get corpProgressHeading => '申請進度';

  @override
  String get fundListComingSoonLabel => '即將上線';

  @override
  String get fundListNoMatchLabel => '暫無符合項目';

  @override
  String get fundListPreparingTitle => '新專案準備中，敬請期待';

  @override
  String get fundListPreparingBody => '我們正在籌備新的宿主基金，敬請期待專案公開。';

  @override
  String get fundListNoMatchBody => '請調整篩選條件，或稍後再試。';

  @override
  String get guestWelcomeTitle => '未來的安心，\n當下的樂趣。';

  @override
  String get guestWelcomeSubtitle => '每份1萬日圓起，享受宿主優待';

  @override
  String get guestWelcomeOfferIntro => '現在完成正式註冊';

  @override
  String get guestWelcomeOfferReward => '獲贈 3,000 宿主里程';

  @override
  String get guestGuideLearn => '瞭解宿主優待機制';

  @override
  String get guestGuideMechanism => '宿主優待機制';

  @override
  String get guestGuideSummary => '投資符合條件的基金有機會獲得配息，累積的宿主里程可用於入住指定飯店。';

  @override
  String get guestGuideSimulation => '以10萬日圓試算';

  @override
  String get guestGuideEstimate => '估算可獲得的配息與宿主里程。';

  @override
  String get guestGuideTagline => 'Invest More, Travel More';

  @override
  String get guestGuideEmailIntro => '使用電子郵件驗證碼註冊，身分驗證可於註冊後完成。';

  @override
  String get signupProgressDone => '完成';

  @override
  String get signupEmailTitle => '請輸入電子郵件地址';

  @override
  String get signupEmailDescription => '我們會寄送 6 位數驗證碼至此信箱。此電子郵件地址也將用於登入。';

  @override
  String signupCodeInstructions(String email) {
    return '請輸入寄至 $email 的 6 位數驗證碼。';
  }

  @override
  String get signupVerificationEyebrow => 'VERIFICATION';

  @override
  String get signupOfferNote => '活動期間和條件請參閱活動詳情。';

  @override
  String get signupPersonalNext => '目前已完成初步註冊。請在線上完成個人身分驗證，辦理正式註冊。';

  @override
  String get signupCorporateNext => '目前已完成初步註冊。法人正式註冊需提交法人資料與所需文件，並透過郵寄確認。';

  @override
  String get signupPersonalTimeline => '個人驗證流程';

  @override
  String get signupPersonalIdentity => '拍攝身分證件';

  @override
  String get signupPersonalApply => '登記銀行帳戶並提交正式註冊申請';

  @override
  String get signupPersonalContinue => '前往個人驗證';

  @override
  String get signupCorporateContinue => '前往法人驗證';

  @override
  String get signupTimelineTitle => '開始投資的步驟';

  @override
  String get signupProvisional => '宿主註冊（初步註冊）';

  @override
  String get signupApply => '申請正式註冊';

  @override
  String get signupDuration => '約 5 分鐘';

  @override
  String get signupReview => '審核並完成正式註冊';

  @override
  String get signupInvest => '投資宿主基金';

  @override
  String get signupMinimum => '每份 1 萬日圓起';

  @override
  String get guestAccountEyebrow => 'SIGN UP';

  @override
  String get guestCreatedEyebrow => 'ACCOUNT CREATED';

  @override
  String get guestSendCode => '發送驗證碼';

  @override
  String get guestSpamHint => '也請查看垃圾郵件匣。如需變更電子郵件地址，請返回上一步。';

  @override
  String get guestExistingLogin => '已有帳戶？登入';

  @override
  String guestSentTo(String email) {
    return '驗證碼已傳送至 $email。';
  }

  @override
  String get guestCodeHint => '輸入驗證碼';

  @override
  String guestResendIn(int seconds) {
    return '$seconds 秒後可重新傳送';
  }

  @override
  String get guestInviteToggle => '我有邀請碼';

  @override
  String get guestAgreements => '確認及同意事項';

  @override
  String get guestElectronic => '以電子方式提供資訊';

  @override
  String get guestAntiSocial => '排除反社會勢力';

  @override
  String get guestPersonal => '個人資料處理';

  @override
  String get guestSubmitHint => '輸入驗證碼並同意以上所有事項後即可註冊。';

  @override
  String get guestNextSteps => '目前已完成初步註冊。投資宿主基金前，還需完成包含身分驗證在內的正式註冊。';

  @override
  String get guestVerifyRequired => '申請投資須完成身分驗證。';

  @override
  String get guestGuideCheckEmail => '輸入驗證碼';

  @override
  String get guestGuideChangeEmail => '變更電子郵件';

  @override
  String get guestGuideCreated => '宿主註冊已完成';

  @override
  String get guestGuideVerify => '前往正式註冊';

  @override
  String get guestGuideLater => '稍後再說（前往基金列表）';

  @override
  String get guestGuideVerifyIntro => '下一步可選擇個人或法人驗證。';

  @override
  String get tutorialSkip => '跳過';

  @override
  String get tutorialStart => '開始體驗';
}
