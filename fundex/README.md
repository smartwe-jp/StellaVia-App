# FUNDEX

Flutter business template repository for membership investment + hotel booking style apps.

## Principles

- Clean Architecture in each feature: `presentation/domain/data`
- Riverpod as single state-management model
- UI and business logic both testable
- Core capabilities imported from `mobile_core_sdk`

## 基金申请专项预览

用 VS Code 打开 `fundex/`，选择 **FUNDEX Preview - 基金申请**，按提示选择起始页。也可在 `fundex/` 下运行以下命令。

```bash
rtk fvm flutter run --flavor dev -t lib/main_fund_application_preview.dart --dart-define=FUND_APPLY_PAGE=20-04
```

| FUND_APPLY_PAGE | 启动内容 |
| --- | --- |
| 20-04（默认） | 书面确认，点击三份本地示例文件逐一确认并勾选同意 |
| 20-05 | 口数输入，默认 10 口，每口 10,000 日元，上限 100 口 |
| 20-06 | 申请确认，点击提交仅切换到完成页 |
| 20-07 | 申请完成，两个底部按钮均返回预览选页 |

仅 Debug 可用。直接进入后续页面时预设已确认文件。预览复用正式步骤组件，使用本地样本和示例弹窗，不加载远端 PDF，不登录、不调用申请接口。书面确认页左上角返回也可重新选页，重新选择会重置状态。

## 酒店首页与搜索专项预览

用 VS Code 打开 `fundex/`，选择 **FUNDEX Preview - 酒店首页与搜索结果**，启动时选择场景。也可以在 `fundex/` 运行以下命令。

```bash
rtk fvm flutter run --flavor dev -t lib/main_hotel_preview.dart --dart-define=HOTEL_PAGE=home
```

| HOTEL_PAGE | 启动内容 |
| --- | --- |
| home | 酒店首页，默认展示四家样例酒店 |
| search | 自动打开搜索条件弹窗，可修改目的地、住宿类型、日期和人数 |
| results | 京都搜索结果，两家酒店，可按里程排序 |
| empty | 白马与公寓组合无结果，修改筛选条件可恢复列表 |
| quota | 预约额度不足，BRONZE 上限 3 间，已订 1 间，搜索 3 间。修改为 2 间可恢复，管理入口展示本地等级卡 |
| error | 首次加载失败，重试恢复 |
| detail | 酒店详情和房型，返回进入列表 |

仅支持 Debug。复用 App 里程预订界面，使用日语、本地图片、模拟会员和模拟库存。里程报价仅供查看，预订按钮会提示预览限制，不进入下单和支付。更换启动场景需重新运行。

## 个人认证专项预览

在 VS Code 打开 `fundex/`，选择 **FUNDEX Preview - 个人认证** 进入目录，或选择 **FUNDEX Preview - 个人认证指定页面** 后选起始页面。也可以在 `fundex/` 运行以下命令。

```bash
# 打开目录
rtk fvm flutter run --flavor dev -t lib/main_verification_preview.dart

# 直接进入证件拍摄
rtk fvm flutter run --flavor dev -t lib/main_verification_preview.dart --dart-define=VERIFY_PAGE=03-06

# 直接进入协议页，首次提交失败，再次提交成功
rtk fvm flutter run --flavor dev -t lib/main_verification_preview.dart --dart-define=VERIFY_PAGE=03-09 --dart-define=VERIFY_FAIL_ONCE=true
```

| VERIFY_PAGE | 入口 |
| --- | --- |
| menu | 预览目录（默认） |
| 03-01 | 认证介绍 |
| 03-02 | 基本信息 |
| 03-03 | 联系方式与地址 |
| 03-04 | 投资者适合性 |
| 03-05 | 证件选择 |
| 03-06 | 正面拍摄，需设备支持相机并授权 |
| 03-07 或 face | 从自拍开始，确认后模拟上传并自动启动真实 SDK 活体检测 |
| 03-08 或 bank | 出金账户，预填模拟账户，填写完整后继续 |
| 03-09 或 consent | 核对资料、修改并勾选三项协议 |
| 03-10 或 received | 直接预览申请已受理，无需提交 |
| 03-11 或 pending | 审核中弹窗，使用示例时间，业务链接仅提示目标 |
| 03-12 或 rejected | 重新申请弹窗，使用示例原因，修改进入模拟基本信息页 |
| 03-13 或 approved | 个人认证完成，示例奖励和历史活动仅供预览，基金按钮仅提示目标 |

预览只允许 Debug 启动，默认日语。每次从目录进入都会创建一份模拟资料，退出该流程后丢弃草稿。预设手机号已验证，邮编查询支持 `1000005`。相机和相册使用真实设备，测试请使用普通物品，不要使用真实证件。上传和提交均在本地模拟，协议 PDF 未接入。03-07 确认自拍后，模拟上传成功即自动启动真实 SDK 活体检测。取消或失败后可重试或模拟结果。SDK 可能联网授权，App 只判断是否采集成功，不保存活体照片、不调用身份核验接口、不更新账号状态。成功后点「次へ」继续预览。提交成功显示受理页，可查看模拟审核状态或返回目录。修改 UI 可热重载，切换启动文件或启动参数需重新运行。

## Logging & Error Infrastructure

- Uses `core_tool_kit` `FileAppLogger` (`logging` package based) as unified log entry.
- Logs are persisted to local files (daily rotation by date).
- Supports log export API: `ref.read(appLoggerProvider).exportLogs()`.
- Global UI error messages are shown via root `ScaffoldMessenger`.

## Suggested modules

- `feature_auth`
- `feature_hotel`
- `feature_financial`
- `feature_notice_contract`
- `feature_identity_legal`
- `feature_profile`

## Structure

```text
lib/
  app/
    app.dart
    bootstrap.dart
    router/
  features/
    auth/
      data/
      domain/
      presentation/
```

## Commands (FVM)

```bash
fvm use 3.35.1
fvm flutter pub get
fvm flutter run
fvm flutter test
```

## Flavor & Environment

The template provides three runtime flavors via separate entrypoints:

- `lib/main_dev.dart`
- `lib/main_staging.dart`
- `lib/main_prod.dart`

Native alignment:

- Android `productFlavors`: `dev`, `staging`, `prod`
- iOS schemes: `dev`, `staging`, `prod`

Default environment values are defined in `lib/app/config/app_environment.dart`.

Current default environment values:

- `dev/staging`
  - `API_BASE_URL=https://sit-new.gutingjun.com/api`
  - `HOTEL_API_BASE_URL=https://hotel-sit.gutingjun.com/api`
  - `OA_API_BASE_URL=https://testoa.gutingjun.com/api`
- `prod`
  - `API_BASE_URL=https://new.gutingjun.com/api`
  - `HOTEL_API_BASE_URL=https://hotel.gutingjun.com/api`
  - `OA_API_BASE_URL=https://oa.gutingjun.com/api`

## Funding API Source Of Truth (Auth/User)

For funding/member-related APIs (including login/register/user profile), the
source of truth is the funding Swagger docs, not the legacy GetX project:

- Swagger UI: `https://sit-admin.gutingjun.com/api/swagger-ui.html#/`
- OpenAPI JSON: `https://sit-admin.gutingjun.com/api/crowdfunding/v2/api-docs`
- Main modules for user-related work:
  - `user-rest`
  - `off-rest`

Implementation rules and source governance are documented in:

- `docs/api_source_of_truth.md`
- `README_API.md` (captured request/response samples supplementing Swagger)

Current implemented auth paths (transitional, pending Swagger-by-module cleanup):

- `mss/smsCode`
- `member/user/emailLoginCode`
- `uaa/oauth/token` (login + refresh token)

Run examples:

```bash
# dev
fvm flutter run --flavor dev -t lib/main_dev.dart

# staging
fvm flutter run --flavor staging -t lib/main_staging.dart

# prod
fvm flutter run --flavor prod -t lib/main_prod.dart
```

Override API endpoints with `--dart-define`:

```bash
fvm flutter run --flavor staging -t lib/main_staging.dart \
  --dart-define=API_BASE_URL=https://sit-new.gutingjun.com/api \
  --dart-define=HOTEL_API_BASE_URL=https://hotel-sit.gutingjun.com/api \
  --dart-define=OA_API_BASE_URL=https://testoa.gutingjun.com/api \
  --dart-define=ENABLE_HTTP_LOG=true
```

## Quick Run Scripts (Aliyun Push)

To avoid long `--dart-define` commands, this repo provides scripts:

```bash
./scripts/run_dev.sh
./scripts/run_staging.sh
./scripts/run_prod.sh
```

On macOS, these scripts and the three VS Code launch profiles run an iOS
debugger check before starting Flutter. Open `fundex/` in VS Code to use
the profiles. For terminal launches use, for example,
`./scripts/run_dev.sh -d <device-id>`. A direct `fvm flutter run` bypasses
the hook. Preview the check with `python3 scripts/ios_debug_cleanup.py --dry-run`.

The check skips cleanup while a Flutter run or attach session is detected in
this checkout. It sends SIGTERM only to orphaned, launch-marked Xcode debugger
processes in this app directory. Sessions from before the hook was installed
lack that marker and are skipped. It never targets an installation command.

If local define file is missing, create it once:

```bash
cp .vscode/dart_define.dev.example.json .vscode/dart_define.dev.local.json
cp .vscode/dart_define.staging.example.json .vscode/dart_define.staging.local.json
cp .vscode/dart_define.prod.example.json .vscode/dart_define.prod.local.json
```

强制阻止使用：
{
  "PUSH_ACTION": "app_block",
  "PUSH_ID": "block-20260425",
  "TITLE": "アプリの切り替えが必要です",
  "BODY": "指定されたアプリをご利用ください。",
  "IOS_URL": "https://apps.apple.com/...",
  "ANDROID_URL": "https://play.google.com/store/apps/details?id=...",
  "DISMISSIBLE": "false",
  "SHOW_ONCE": "false"
}
版本更新：
{
  "PUSH_ACTION": "app_update",
  "PUSH_ID": "update-1.0.70",
  "TITLE": "新しいバージョンがあります",
  "BODY": "更新内容...",
  "IOS_URL": "https://apps.apple.com/...",
  "ANDROID_URL": "https://play.google.com/store/apps/details?id=...",
  "DISMISSIBLE": "true"
}
活动弹框：
{
  "PUSH_ACTION": "campaign_dialog",
  "PUSH_ID": "campaign-001",
  "TITLE": "キャンペーンのお知らせ",
  "BODY": "活動内容...",
  "IMAGE_URL": "https://example.com/campaign.jpg"
}
