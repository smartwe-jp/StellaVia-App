# AI Project Control Playbook

Last updated: 2026-08-14

This document is the control-plane memory for long-running AI-assisted work in this repository. It should be read at the start of any major new thread, especially when starting a new feature module such as hotel booking.

## Operating Model

Use three layers of coordination:

1. Control thread
   - Owns product direction, architecture decisions, module boundaries, and memory updates.
   - Produces or updates docs under `docs/`.
   - Does not try to implement every small UI/API task in the same thread.

2. Task thread
   - Owns one concrete ticket: one API slice, one page, one bug, one UI refinement, or one test/CI improvement.
   - Starts by reading this file, `AGENTS.md`, and any module-specific doc such as `docs/hotel-booking-roadmap.md`.
   - Ends with implemented changes, targeted validation, and doc updates if behavior or architecture changed.

3. `AGENTS.md`
   - Acts as the team rulebook for every Codex run in this repo.
   - Stores stable engineering rules, not temporary product brainstorming.

## Current Repository Shape

- App: `fundex/`
- Shared SDK: `mobile_core_sdk/`
- Main architecture: Clean Architecture + Riverpod.
- Main feature layout: `data / domain / presentation` inside each feature.
- Registration also requires consent to 宿主優待・宿主マイルサービス利用規約, available in the operating company documents. Online policy PDFs use the Japanese document URLs in every UI language. Server-issued contract and report files are opened as supplied.
- Shared UI, tokens, dialogs, cards, avatar, PDF/image/video helpers live in `mobile_core_sdk/packages/core_ui_kit`.
- Shared API clients, DTOs, envelope parsing, push sync, auth, investment, wallet, member profile and contact clients live in `mobile_core_sdk/packages/company_api_runtime`.
- Release/CI documentation lives in `docs/github-actions-release-flow.md`.

## Current Implemented Areas

02-01 owns investor type selection. Home, registration completion and member information must never show the legacy full-screen selector, including on Back.

Personal onboarding requires identity document photos only. Skip selfie upload and live face verification in both directions. Keep the original stored step indices. Resume an old face draft at the bank step if documents are complete, otherwise return to document capture. Closing onboarding still offers to continue or save and exit.

Login, registration and account recovery display nonempty backend error messages, including HTTP error responses. Missing messages use the operation-specific App localization.

Successful registration exchanges the one-time UUID immediately for an OAuth session using the same Basic client authorization as code login, with the UUID in both multipart username and password fields. The registration completion page offers actions to start verification or browse funds. If the exchange fails after account creation, manual login is available without registering again.

My Page shares the Home verification card rules. Show the compact registration or review reminder below the identity header until verified. Only personal status 4 or corporate CONFIRMED displays the membership section. Keep shortcuts and the separate Summary tab unchanged.

The personal profile overview previews the first two withdrawal accounts in management order below identity documents. Show bank name, branch with its code when available, full account number and account holder. Preserve leading zeros and account number formatting. More opens `/profile/wallet/bank-settings` even when the list is empty. Both pages use walletBankAccountListProvider.

Personal verification collects nationality and country of tax residence separately. After document upload, the member fills or skips the bank account before consent. For Japanese accounts, prefill the holder from the personal katakana family and given names separated by a space. Preserve existing holder names and keep overseas names separate when switching regions. Skipping the bank omits it from the submission. Document examples are bundled with the app.

Nationality and tax residence use the same ordered country list and preserve legacy text values. Personal suitability requires occupation and an industry from the nine supported codes. Employer is optional, and clearing it submits an empty string. Read the industry from `suitabilityInfo.industry` and submit it in `suitabilityRequest.industry`. Read and submit the employer in `baseInfo.employer`.

The pending fund application card displays only the API paymentDeadlineDate. A missing or invalid date shows the localized pending-confirmation label.

Settings contract documents retain project files from list and application files from processList, grouped by processId within each project. All application statuses (0–5) remain visible, including applications without a PDF link.

### Corporate verification planning (2026-11-19)

- Member information now branches by fresh index-new applicant type. Corporate accounts load the read-only verification detail. Corporate preparation now opens the first four editable steps (company, representative, handler, beneficial owners), with account-scoped local drafts for first-time applications and partial review. The corporate flow now supports submission and correction. Fund applications and secondary-market purchases check fresh corporate detail at entry and submission and require CONFIRMED.
- See [Corporate verification roadmap](corporate-verification-roadmap.md) for the supplied API contract, conditional fields, Figma screens, implementation tickets and unresolved backend questions, including existing personal status `5` compatibility.

### Secondary market restoration (2026-11-05)

- Market filtering, contract metadata, separate buy/sell management, available-holding sale entry and refresh are restored. Buyer and seller electronic contract viewing and signing are connected per application. Deposit operations are deferred.
- See [Secondary market roadmap](secondary-market-roadmap.md) for API/status contracts, validation and remaining integration work.

### Home redesign (2026-10-28)

- Member and guest home now follow the app redesign frames, preserving the existing tabs and live fund/hotel lists. Old home sections are detached from this page; external implementations remain.
- Service introduction and rank details now have public pages at `/home/service` and `/home/ranks`, with localized Figma content, back navigation and registration/fund actions. Rank values remain provisional display content, not eligibility rules. Simulation/miles features remain pending.
- Later user-confirmed home composition hides hotels and the miles card and shows simulation for both auth states; external implementations are retained.
- Home opens two public native detail pages from its swipeable banners: `/home/features` and `/home/miles`.
- See [Home redesign](home-redesign.md) for scope, assets and validation.

### StellaVia Theme Foundation (2026-10-23)

- The shared theme now follows the Figma StellaVia guideline: Purple `#4C0679` actions, Navy `#070E2B` text, Violet `#9652C2` accents, white pages/cards, and Cream `#EEE9E1` alternate surfaces.
- Japanese uses bundled Zen Kaku Gothic Antique; English and numeric styles use bundled Jost. Chinese keeps Noto Sans SC/TC and existing glyph fallbacks.
- Dark mode is an app adaptation, not a supplied Figma design: layered navy surfaces, violet filled actions with white text, and lilac links.
- Material ColorScheme, Cupertino accent, semantic text/color extensions, auth and hotel theme adapters use the updated palette. Legacy token names remain compatible.
- Scope is theme foundation only. Component geometry, individual page layouts, fund status rules, rank/mileage features and registration steps remain separate tasks. Semantic success/warning/error colors remain functional exceptions to the brand palette.
- See [StellaVia theme foundation](stellavia-theme-foundation.md) for mappings, font sources, validation, and remaining visual migration boundaries.

### StellaVia Shared Primitives (2026-10-23)

- `core_ui_kit` now exports `AppButton`, `AppTextField` / `AppFieldLabel`, `AppCard`, `AppStatusBadge`, `AppProgressBar`, `AppSectionHeader` / `AppBrandHeading`; existing `AppStepProgressBar` remains the generic segmented progress control.
- Native Material button/input themes and compatible legacy CTA, input, panel and section-heading adapters share these styles. Labels, validation and actions are supplied by callers; no app routes or domain status codes enter the primitives.
- Page/feature-specific secondary compositions stay in the owning feature's `presentation/widgets`, with mappings in `presentation/support`. Do not grow the legacy business-specific SDK widget files. Existing business compositions are migrated with their owning module, not by an unrelated bulk refactor.
- Component API, scope and validation are recorded in [StellaVia shared components](stellavia-shared-components.md).

### App Infrastructure

- The startup entry `/splash` opens the brand animation over the first-launch tutorial or the restored session’s destination (guest video welcome or member Home). The 3.6-second Figma 01-1/01-2 sequence reveals the wordmark from the center, sweeps purple upward, then fades in the localized host benefits title and “Invest More, Travel More” tagline from Figma 00-01. After the sequence the splash lifts upward for 900 ms, revealing the stationary destination. Reduced-motion settings skip the curtain transition.
- Figma 00-02 through 00-04 appear once per local preferences store. Mark `launch_tutorial_seen` when the tutorial is current and HTML reports its first slide, including if the user exits before finishing. Skip on slide two and Start on slide three both resume normal session routing. Existing installs without a marker see the tutorial once. The tier table uses the static design rates. The twin-room asset is an illustration generated for the tutorial.
- Upload only [tutorial.html](../exports/home-banners/banners/pages/tutorial.html) to the configured OA origin at `/c-assets/banners/pages/tutorial.html`. The standalone file embeds all four locales, images, tier data, swipe handling and pagination. Edit `translations`, `tiers` and `pages` to change content and sequence. Keep the release copy in `fundex/assets/banner-h5/` in sync. A remote update does not reset the seen flag.
- Preserve the `stellavia-tutorial` version 1 meta tag, `window.StellaTutorial.init(locale, scale)` and `next(reducedMotion)`. HTML sends `{index, count, dark, skip}` as JSON through `TutorialState.postMessage` on initial render and slide changes. Index starts at zero. Flutter owns Next, Start and Skip and all app routing. Missing or invalid HTTPS content, timeouts and bridge failures fall back to the bundled HTML.

- Flavor/config/router/bootstrap structure exists in `fundex/lib/app`.
- Routing uses `go_router` with `StatefulShellRoute.indexedStack` for root tabs.
- Global auth redirect is centralized in `fundex/lib/app/router/app_router.dart`.
- Network cluster selection and auth failure handling live under `fundex/lib/app/network` and `core_network`.
- Push runtime supports Aliyun/Firebase abstraction; current runtime selection and token sync are under `fundex/lib/app/firebase` and `fundex/lib/app/push`.
- L10n uses ARB files in `fundex/lib/l10n` and generated `app_localizations*.dart`.

### Auth / Member Profile / Guarding

- Profile document entry requires a separate angled photo showing the front and edge for every document type. Read its URL from `identityInfo.documentObliqueImage` and submit it in `identityVerification.documentObliqueImage`. My Number cards still do not require a back-side capture.

- Active login/register flow uses email registration and unified `/login` flow. The app ignores the retired first-registration reward push and proceeds without a gift dialog.
- Login 01-01 shows an email-only form, the STELLAVIA wordmark, Close and guest access. Ignore saved phone numbers on this screen. A successful send opens 01-02 with a single navigation-bar back action, four visual code slots, resend cooldown and manual Login. Preserve the original numeric code formatter, including longer codes, and AuthState button rules. Back retains the email and cooldown and allows resuming code entry for that address. Phone authentication services remain unchanged.
- Registration opens 02-01 with the same STELLAVIA and close header as login. 02-01 defaults to personal and lets the applicant select corporate. Both use the same email form and retain the invite code. Investor type is passed only through the immediate registration flow. Never persist it or add it to the registration request. Both applicant types must check the privacy box to enable email registration on 02-01. Clearing it disables the button again. The checkbox shares the final form’s personal information consent. Sending still depends on email validity, busy state and cooldown. Submission still requires all five agreements.
- Personal verification shows 03-01 before a new application starts at basic information. Its four groups summarize the existing seven steps. Next only reveals the original form. Imported drafts, later steps and single-section edits skip the guide. My Number Card remains an ID option.
- The 03-02 basic form groups the two Roman name inputs under one label and keeps separate family and given name values. Kana and Roman inputs retain their formatters and remain optional. Next still requires both names, birthday, sex, nationality and tax country. The four progress labels summarize onboarding without changing the step model.
- 03-03 shares the basic information stage with 03-02. SMS verification uses the existing settings flow and login index phone status. Only postal code, prefecture and city/street gate Next. Search still runs on tap. The optional building line is kept separately in local drafts and joined into the existing address for submission.
- 03-04 highlights the suitability stage. Keep industry required and employer optional. The experience field expands for multiple selections. Purpose, funding source and risk tolerance are single choices using the original values and warnings. Next and Save draft retain their existing callbacks and eligibility.
- 03-05 keeps the document selector and Start capture only. Changing the type clears the three previous document references in the form. Keep draft saving through the navigation close action.
- 03-06 stays on one camera route. Show the selected document, advance after each confirmed upload (front, oblique, back except for My Number), and resume at the first missing shot. A complete set opens a review with per-side retake and manual Next. Gallery, camera permissions, compression and system fallback still apply.
- 03-05 and 03-06 share the third visible stage (本人確認). Six active internal steps drive progress. The retained 03-07 selfie and liveness implementation is accessible only through the isolated Debug preview. Preview accepts 03-07 and the existing face alias, starts before selfie capture and automatically starts real native liveness collection after simulated upload with simulated outcomes available on failure. Only call the collector in this preview, discard its image and never invoke business verification or persist identity status. SDK licensing may require network access.
- Personal verification has a separate Debug entry in `fundex/lib/main_verification_preview.dart`. See [launch options](../fundex/README.md#个人认证专项预览). Keep preview-only dependencies out of normal bootstraps. Each run uses a fresh Riverpod scope with a memory repository, simulated phone and face status and local-only submissions. The flow defaults still show the introduction and document selector. Direct camera launch keeps permission, review and size checks.
- 03-08 shows the fourth visual stage for the withdrawal account. Keep the seven underlying steps, domestic bank and branch search, overseas fields and owner check. Do not offer Skip on 03-08. Existing drafts retain their saved skip state. 03-09 combines the current draft summary and existing three consents with their PDF links. Edit actions return to existing steps. A skipped account stays out of the summary and submission.
- 03-10 is an application receipt after successful onboarding submission, not approval. It can show the enabled welcome campaign and links to /home/verification and /home. Section edits keep the original save behavior. Preview accepts 03-08, 03-09 and 03-10 with local campaign and pending status data.
- 03-11 and 03-12 are full-screen personal review modals with an upper-right close control and no app bar. Personal status 2/5 shows the timeline (registerTime and baseinfoTime when available), read-only member details and discovery links. Status 3 opens reapplication and contact actions. Only the isolated preview shows sample reasons. The live personal DTO has no confirmed customer-facing rejection message. Keep the corporate flow unchanged.
- 03-13 opens for personal status 4 only when the user selects 「審査状況を見る」 on the application receipt or home reminder. 「会員情報」 from My Page and Settings opens the approved member’s details directly. Only display the credited amount from a positive EARN_FIRST_IDENTIFY transaction. Verification does not itself grant miles. The sample amount and expired December 2026 investment campaign are preview-only.
- Registration steps 02-02 and 02-03 use the login back header. Back from the code step clears the code and keeps the invite and consents. Registration uses six fixed numeric slots and requires all six digits before manual submission. The 02-04 completion screen uses the welcome campaign configuration. Its instructions, timeline and primary label follow the 02-01 selection. Personal shows online identity and bank verification, corporate shows company details, document upload and mail verification. Missing intent retains generic copy. Close and Later open the fund list. Continue opens verification.
- Home and member information route by index-new alone. Only personal status 1 offers both applicant types. Ask on every such entry using the 02-01 cards in a bottom sheet, regardless of earlier choices or drafts. The sheet expands personal requirements by default and omits email. Tapping a card switches the checklist. The fixed confirmation button opens the selected flow. Only immediate continuation from 02-04 can supply the current registration choice for this branch. Personal opens onboarding. Corporate opens the form directly from 02-04 and uses 02-05 elsewhere. Preserve account-scoped drafts and server-directed status pages. Back closes the entry if the server still offers both options.
- OAuth client authorization uses the StellaVia Basic authorization value in SDK auth client.
- Token refresh is implemented in `core_network`; 401 retry requests carry `token_retry_attempt`. Endpoints affected by stale JWT permission claims may explicitly opt into one 403 refresh/retry with `refreshOnForbidden`; ordinary 403 responses remain permission failures, and this compatibility retry never clears the session on failure.
- Phone verification rule is strict: `/member/login/index` `phone` non-empty means verified. `mobileAuth` is not used for phone verification.
- Member profile completion and protected action guards are reused by booking-like flows through `memberProfileActionGuardProvider`.
- Keep the face SDK, screens and guards available for future use. Normal routes do not open them. Wallet and benefit withdrawals no longer invoke facial verification. Preserve all other checks, confirmation and server decisions. Never synthesize a verified result.

### Fund / Investment

- Fund list, fund detail, lottery apply, deposit flow, my page investment status, active fund detail, benefit report, secondary market, and related wallet flows are implemented.
- Fund detail uses `FundProjectDetailViewData` to convert project/entity data into display items.
- Fund detail basic info uses `FundDetailInfoTable`; one-column detail sections should reuse `FundDetailInfoTable(columns: 1)` instead of custom table styles.
- `periodType` in project detail drives distribution calculation period display:
  - `SEASON`: natural-quarter text.
  - `YEAR`: natural-year text.
- Fund detail video behavior:
  - Direct video resources use in-app playback.
  - YouTube links use `youtube_player_flutter`.
  - Non-resource external links use a reference-video row with a browser action.
- Fund image display uses cached image provider patterns to reduce placeholder flicker.
- Fund detail and lottery-application initial loading states retain a back action. Their full-page load failures show both retry and back actions, with direct-entry fallbacks to the funds flow.

### Wallet / Deposit / Withdraw

- Wallet/deposit/withdraw feature has domain/data/presentation layers.
- Deposit transfer notice and copy support are shared through wallet support/widgets.
- Standby-fund purchase uses `api/member/wx/account/auto-fund-dudection` with `processId`.
- Withdraw requires verified profile/identity status according to current guard rules.
- Personal 03-08, initial corporate C08 and wallet domestic account addition share the OA site's /data/jp-banks.json and /data/jp-bank-branches.json with a bundled fallback. A dropdown lists seven common banks and Other. Selecting Other reveals an inline directory search below the dropdown. Branch search is scoped to the selected bank. Changing banks clears branch data. Allow manual branch name and three-digit code if no result. Keep leading zeros and use the bank code for lookup only. Overseas fields remain free text.
- Bank-account name matching tolerates kanji/English/katakana, surname order, spaces, case, and kana differences according to the implemented matcher.

### Discussion / KIZUNARK

- Discussion board has remote/local data source, repository, controller, state, and UI list/composer structures.
- Avatar display uses shared SDK user-avatar UI and default avatar assets.
- Associated fund selection should follow mypage/investment list data and card patterns where practical.

### Stay Benefit Lottery

- The home lottery entry bar is implemented and currently defaults to visible; its visibility provider is the future API integration seam.
- Reusable presentation-layer lottery models, draw controller, mock draw source, and animated wheel live under `fundex/lib/features/benefit_lottery`.
- The dialog and status-page draw actions share `BenefitLotteryDrawButton`, including the loading spinner, disabled state, sizing, and StellaVia button styling.
- The wheel supports 2 to 8 segments and requires exactly one zero-price no-win segment.
- When a no-win result finishes spinning, the reusable wheel shows a localized toast over the wheel surface using fade, upward-slide, and scale animation; it automatically fades out after a short display period and also clears immediately when the next draw begins.
- When a prize result finishes spinning, both lottery hosts play the global network `.lottie` celebration once, then show the localized design-matched winning dialog. Confirming closes the lottery dialog when applicable and navigates to `/hotel-booking/coupons`.
- The draw controller never selects a prize locally. It animates to the prize ID returned by the injected draw request; only the temporary mock source performs random selection.
- Tapping the home lottery entry opens the content-sized lottery dialog with 16-point horizontal insets. The dialog currently uses a six-segment mock catalog; after each wheel animation the primary action returns to the draw state so another draw can start without closing the dialog.
- The dialog details action opens `/home/benefit-lottery/status`, whose page title is `優待ステータス` in Japanese.
- The status page currently derives eligibility from `myPageInvestmentListProvider` and checks whether the authenticated user has at least one operating investment record (`MyPageInvestmentRecord.projectStatus == 4`). This is a temporary adapter until the lottery eligibility API exists.
- Eligible users see the reusable wheel, evaluation factors, the mock prize catalog, mock winning history, and usage rules. Ineligible users see the locked wheel and investment CTA design.
- Tapping an available winning-history voucher switches to the Hotel tab and opens `/hotel-booking/stay-benefits`; used and expired entries remain non-interactive.
- The benefit-lottery status loading state retains its page header and back action. Its full-page load failure shows both retry and back actions, with a direct-entry fallback to `/home`.
- Evaluation copy, usage rules, prize notices, locked-state copy, and temporary winning-history data are localized in `fundex/assets/content/benefit_lottery_status_content.json`; headings and UI actions remain in ARB localization.
- Prize-list and winning-history backend integration plus final result presentation are not implemented yet.

### Settings / Documents / Contact

- Account deletion requests use the contact form. The settings dialog links to the form, and the contact and operating company pages display email as their direct support channel.
- Settings contains FAQ, company information, contract documents, contact form, and phone/email verification pages.
- Static documents should use localized URL suffixes where available.
- Contact form has confirmation and success flow.
- Company info includes email link behavior.

### Release / CI

- GitHub Actions flow is documented in `docs/github-actions-release-flow.md`.
- CI runs `flutter pub get`, `flutter gen-l10n`, `flutter analyze`, and `flutter test` under `fundex`.
- Release workflow builds Android AAB and iOS IPA from prod flavor with signing/upload secrets.

## Current Hotel Booking State

- Existing module path: `fundex/lib/features/hotel_booking`.
- Current placeholder page file is `presentation/pages/hotel_booking_tab_page.dart`, but it is not wired into the active root tab shell.
- Current `/hotel-booking` route redirects to `/funds`.
- The placeholder page demonstrates use of `memberProfileActionGuardProvider` for protected booking actions.
- SDK-level hotel API client/DTO foundation is implemented under `mobile_core_sdk/packages/company_api_runtime/lib/src/hotel`.
- No app-side hotel entities, repository, providers, or booking flow pages are implemented yet.
- Hotel API contract source of truth is the hotel Swagger:
  - Swagger UI: `https://hotel-sit.gutingjun.com/api/swagger-ui/index.html#/`
  - OpenAPI JSON: `https://hotel-sit.gutingjun.com/api/v3/api-docs`
- Legacy hotel behavior can be checked from the old app references:
  - API paths: `/Users/aaronhou/Documents/financing-flutter-getx/lib/app/config/http_conf.dart`
  - Legacy hotel module: `/Users/aaronhou/Documents/financing-flutter-getx/lib/app/modules/hotel`
- The old app is only a functional/behavior reference. Do not copy its GetX architecture, untyped map parsing, route structure, or UI implementation style.

## Architecture Rules To Preserve

1. Keep feature boundaries clear.
   - `presentation`: UI, controllers, providers, display state.
   - `domain`: entities, repositories, use cases, pure business rules.
   - `data`: DTOs, remote/local data sources, repository implementations.

2. Push reusable platform/company concerns into SDK.
   - API client, DTO, envelope parsing, pagination parsing, shared UI component, shared formatter, shared copy/avatar/dialog behavior belong in `mobile_core_sdk` when reusable.
   - App feature keeps use cases, orchestration, screen state, and product-specific presentation mapping.

3. Prefer thin remote data sources.
   - App data source should delegate to `company_api_runtime` clients when an SDK client exists.
   - Avoid duplicating envelope parsing in feature data sources.

4. Keep UI design-system driven.
   - Reuse `core_ui_kit` tokens/components first.
   - Add shared components to SDK if they will be reused across areas.
   - Business feature pages must not hardcode colors. Use `Theme.of(context)`, `core_ui_kit` tokens/components, or an existing feature theme/helper. Raw `Color(0x...)`, `Colors.*`, and page-local hex constants are exceptions only inside theme/token definitions or when explicitly documented.
   - Avoid hardcoding fonts, shadows, and button styles in business pages unless there is a scoped visual reason.
   - Keep page files focused on screen composition, route argument binding, provider watching, and event wiring. Extract non-trivial child UI into separate files under `presentation/widgets/`, and move display mapping/formatting into `presentation/support`.

5. Always localize user-facing text.
   - Edit ARB files first.
   - Run `fvm flutter gen-l10n` from `fundex`.
   - Never edit generated localization files manually unless generation is impossible.

6. Refresh and cache deliberately.
   - Financial/account/root-tab data should avoid stale state.
   - If preserving old content during network failure, document the cache/refresh behavior.
   - Root tab data should support pull refresh and lifecycle/return refresh where needed.

7. Do not rely on chat history as project memory.
   - Important decisions must be written into `docs/` or `AGENTS.md`.
   - Task-specific implementation notes should be added to the module roadmap or current-state section when they affect future work.

## Task Thread Start Checklist

At the start of a new task thread, provide these inputs or let Codex inspect them:

```text
Repo: /Users/aaronhou/Documents/GitHub/HanjouFinace
Docs to read:
- AGENTS.md
- docs/ai-project-control.md
- docs/hotel-booking-roadmap.md when working on hotel booking
Task goal:
- <one concrete outcome>
Scope:
- <feature/files expected to change>
Validation:
- <targeted analyze/test/build command>
Constraints:
- <business rules, UI reference, API contract, no-go areas>
- UI implementation must use theme/token colors and split non-trivial child widgets into separate files.
```

## Task Thread End Checklist

Each implementation thread should end with:

- Changed files summary.
- Business behavior summary.
- Validation commands and results.
- UI self-check for touched pages: no unintended hardcoded `Color(` / `Colors.` usage, and non-trivial child widgets split into `presentation/widgets/`.
- Any remaining assumptions or backend/API gaps.
- Documentation update if the implementation changed module direction, API contract, shared components, or business rules.

## Documentation Update Rules

Update these files by scope:

- Cross-project AI workflow or engineering rules: `AGENTS.md` and this file.
- Hotel booking module plan/status: `docs/hotel-booking-roadmap.md`.
- Release/CI/signing/upload: `docs/github-actions-release-flow.md`.
- API client/DTO scaffolding pattern: `MANUAL_API_CLIENT_DTO_SCAFFOLD_TEMPLATE.md`.
- Historical architecture baseline: `ARCHITECTURE_IMPLEMENTATION.md` only when changing foundational architecture decisions.

### 2026-10-28 酒店首页范围

普通酒店首页及卡片按 Figma 更新，搜索/分页/刷新继续用现有接口。新增 `/hotel-booking/host-miles` 设计预览页（明确示例标记，按钮禁用），不复用旧住宿优待作为里程资格，不实现后续预约。实现边界与验证见 `docs/hotel-booking-roadmap.md` 的本日记录。

### 2026-10-29 新功能数据层

已新增宿主マイル权益和资产收益统计的11个SDK读取接口及App领域/data层，详见 [StellaVia 数据接入](stellavia-data-integration.md)。余额、过期提醒与等级规则已从最新Swagger补齐。仅依赖注入，不触发页面请求；UI由用户后续逐页指派。10-15讨论已确认stayBenefit=true可用于宿主マイル、多晚查询，修正上面的10-28预览时期判断；旧单晚UI尚待后续改版。

### 2026-10-29 首页数据接入

首页菜单「私たちについて」通过 /home/banner/about 打开 Banner 清单相对路径 banners/pages/about.html，不加入轮播。后台缺失或返回网站外壳时使用 assets/banner-h5/about.html，上传版在 exports/home-banners/banners/pages/about.html。两份 HTML 保持一致。TRACK RECORD 位于 STELLAVIA SCHEME 上方，由 HTML 直接匿名 GET https://stellavia.co.jp/api/crowdfunding/offline/base/summary，按 totalRaisedAmount、totalOperatingAmount、totalRredeemedAmount（接口原拼写）显示约数，单位为亿日元，保留一位小数。日期为日本时间的取得日。失败时在区域内重试，不展示示例金额。

首页菜单从右上角按钮中心以圆弧展开，关闭时反向收回。系统开启减少动态效果时直接切换。

未登录首页展示 Banner 和基金，底部固定注册和登录按钮。两种登录状态共用首页基金卡片、区域标题及筛选规则。依次显示「募集中」「募集前」「運用中」，同状态保留接口顺序，最多展示 4 个。仅有一只基金时卡片撑满左右 20 点边距之间的宽度，多只时横向滚动。游客点击「すべて見る」后共用基金 Tab 的 HOTEL FUNDS 导航栏和列表，独立页面保留返回按钮，不显示底部 Tab。游客下拉刷新更新 Banner 和基金列表。

首页和基金列表共用基金卡片。应募率低于 50% 时使用 Cream 底色和 Violet 进度，达到 50% 后使用 Violet 底色和 Purple 进度。达到或超过 100%、募集終了（3）和運用中（4）均显示整条 Purple。百分比文字保留实际应募率。

登录首页现有里程卡已绑定availablePoints，公开等级预览已绑定listRules；只接现有首页可展示数据，详情页/试算/预约由后续指派。账户隔离、错误保留旧值和重试、下拉/Tab/页面返回/前台刷新已补齐，见 [Home redesign](home-redesign.md) 的本日数据接入记录。

### 2026-10-29 首页试算器

已实现 Figma 13 的 `/home/simulation` 公共页面及首页入口。输入金额/年利率/期限/分红类型实时计算税前单利；里程使用公开 listRules 的月 pointRate。用户授权晚数先使用 10,000 mile/晚示例参数，页面明确说明。具体公式、边界与验证见 `docs/home-redesign.md` 的同日试算器章节。后续真实兑换标准明确后替换参数，不将此假设用于预约提交。

### 2026-10-29 本期 UI 基础能力收敛

首页/服务/等级/酒店首页文字样式已集中到 feature support；SDK AppCard 增加可选表面与几何配置，并新增 AppSlider、AppTwoLineSegmentedControl，已回接本期页面。业务组合仍归 feature。维护路径和兼容边界见 `docs/stellavia-shared-components.md` 的同日章节。

### 2026-10-29 试算器 Web 规则对齐

试算器结果改为 FINANCIAL RETURN 配当 / EXPERIENCE RETURN 宿主優待；展示实际期间累计配当、领取时机、等级月率/月里程/累计里程。删除之前每晚10,000里程假设及晚数，用户确认不加入示例酒店。进入试算页即以 100000 里程预取酒店；点击试算按钮后才计算并按实际里程展示酒店，复用 12 小时内可覆盖的查询结果。修改条件时标记上次结果过期并提示重新试算。Web算法来源与边界见 `docs/home-redesign.md` 最新章节。

### 2026-10-29 宿主マイル酒店首页

酒店里程首页已接真实余额/等级/剩余室数与stayBenefit=true酒店列表，支持多晚查询和分页。保留未确认所需里程为未知，预定入口禁用。数据隔离/刷新/错误边界见hotel-booking-roadmap.md最新章节。

### 2026-10-29 My Page 图表接入

My Page资产区已替换为运用残高、累计配当、累计宿主マイル三张真实数据图表，默认近5年，可分别切换1/3/5年。使用既有历史基金资产、累计收益和累计里程接口；保留刷新失败缓存、账号隔离及根Tab刷新。旧走势图实现保留，其他My Page内容本轮不改。字段口径与验证见 [StellaVia 数据接入](stellavia-data-integration.md) 最新章节。

### 2026-10-29 My Page 等级卡

My Page新增真实等级/可用里程/月获得率/升级差额/室数/过期摘要，复用现有等级说明页并提供过期明细弹层。最高等级采用接口MAX标记。过期汇总未确认一个月口径，文案暂为“即将失效”。字段、进度与验证见StellaVia数据接入文档最新章节。

### 当前底部导航

首页、基金、我的资产、酒店预订、My Page。第三项映射到登录保护分支 `/assets`，复用 My Page 资产概览。第四项恢复原酒店预订页，住宿管理从 My Page 的酒店分组进入 `/bookings`。路由索引与可见顺序由 MainShellBottomBar 映射。

### 2026-10-29 TabBar 设计与入口调整

用户确认同时调整外观及Tab内容。可见顺序为首页、基金、酒店、住宿管理、My Page；图标使用Figma 01 ホーム（サマリー）的原SVG。SDK通用AppBottomTabBar负责外观与SafeArea，App负责映射。住宿管理使用/bookings复用现有酒店订单列表，旧/hotel-booking/orders及详情路径重定向兼容。KIZUNARK保留第6个不可见分支及原/discussion-board路由，以保留旧功能/深链接，不出现在可见Tab中。原先“Tab不动”的范围限制由本次明确授权更新。

### 2026-10-29 My Page summary design
- My Page uses the white asset summary header from Figma `8038:31937`, with existing verification status semantics (4 verified, 2/5 pending, otherwise unverified), notifications/settings, amount visibility, and guarded withdrawal/deposit actions.
- Feature widgets `MyPageAssetSummary` and `MyPageHoldingCard` reuse SDK primitives/tokens. Legacy asset overview and active-fund card implementations remain available; My Page switches to the new compositions.
- Holding cards use real project photos, status, invested amount/units, dividends and scheduled period. Missing period displays a dash; no fabricated hotel subtitle. Existing record selection and detail routing remain unchanged.
- Transaction history is unchanged; membership card and three charts remain integrated. Four locales updated.

### 2026-10-30 默认页面底色

默认浅色页面背景统一为白色 `#FFFFFF`，白色surface继续用于卡片/弹窗/导航栏。普通页面移除Scaffold白色/奶油色覆盖；首页、My Page及酒店Tab根容器统一读取background。特殊背景例外与维护规则见stellavia-theme-foundation.md最新章节。

### 2026-10-30 宿泊管理独立首页

`/bookings`现在展示四宫格旧酒店入口和Figma 07最后两块（真实预约室数/等级上限、默认普通模式的酒店入口）。预定历史下移至`/bookings/history`，旧订单路径保持兼容。详见hotel-booking-roadmap.md。

### Hotel detail redesign — 2026-10-30

Hotel detail now shares the 04 room-selection layout for ordinary and host-miles entry points. Explicit `HotelBookingMode` separates miles from legacy fund-stay-voucher rules, whose original page remains available. Miles uses existing `pointTotal` and private account/tier resources for estimates only; submission/payment remain pending. Ordinary confirmation/guards remain connected. See `docs/hotel-booking-roadmap.md` for quote, cancellation and validation boundaries.

### 2026-11-09 StellaVia 通用界面颜色

通用操作、金额、状态、转盘和筛选已按 Figma「02｜カラー」迁移。金色仅用于 Gold 会员等级。SDK 兼容映射及各颜色用途见 [主题规范](stellavia-theme-foundation.md)。

基金详情底栏在募集前和募集中并排显示「投資する」「デモ投資」。募集前点击投资弹出对话框，提示等待并展示募集开始时间，时间为空时仅提示等待。募集中沿用原有申请与认证流程。模拟投资打开 App 试算页。其余状态仅显示禁用的当前状态按钮。

基金状态标签按 Figma 第 06 节统一映射，状态码与配色详见[主题规范](stellavia-theme-foundation.md)。

宿主等级卡按 Figma 第 06 节「ランクカード（5段階）」统一标题、卡面与标记色，入口与配色见[主题规范](stellavia-theme-foundation.md)。

首页的邮箱、手机号与本人确认提醒共用同一浅黄色提醒条，My Page 的本人确认入口沿用同一组件。

### My Page 快捷入口

My Page 上下滚动时底部 TabBar 保持可见。

My Page 主 Tab 的标题、通知角标和设置按钮固定在白色导航栏中，只有下方的会员姓名、认证状态和列表内容参与滚动及下拉刷新。My Page 按 Figma 03-1、03-2 展示页头、会员姓名与本人确认状态。需要办理认证时显示本人确认入口。等级卡按 03-1、03-2 展示等级、月间里程获得率和升级差额／进度。下方卡片显示里程余额、履历入口及已预约室数／上限；即将失效的里程大于零时才显示提醒，可点击查看明细。资产与投资管理组提供摘要、基金管理、交易、书类及原有的宿主里程管理入口。会员信息与支持组提供会员资料、设置和 FAQ。「口座・カード・セキュリティ設定」普通 push 到现有的 /profile/settings，FAQ 打开 /profile/settings/faq。

首页和资产总览的宿主等级卡共用 myPageTierProvider 的 user-tier-info.currentAum（運用残高）。资产总览注明不含 2026 年 11 月及以前的出资。缺失时显示破折号，不用资产统计总额替代。

首页进入和刷新只读取会员身份与认证、等级、里程账户及导航栏通知所需数据。申请、持仓、基金列表、钱包流水和图表由对应子页面按需读取。

独立サマリー页按 Figma 02-1 使用一张整色等级卡整合获得率、同时预约上限、已预约室数、即将失效里程及下一等级差额；里程余额、持仓分布、累计分红和可用余额四张图仅在详情展示。接口、时间范围与显示口径见 [StellaVia 数据接入](stellavia-data-integration.md)。

サマリー里程余额卡的「マイル履歴」已连接真实交易分页接口，支持按月分组、到期日及交易类型；接口与分页规则见 [StellaVia 数据接入](stellavia-data-integration.md)。

宿主ファンド管理顶部按 50-03 使用两列三行分类按钮，依次为「応募中」「入金前」「運用前」「運用中」「償還・配当予定」「配当実績」。分类区随各列表滚动，顶部导航栏固定。前四类列表、卡片与空提示按 Web 窄屏布局，列表延伸至屏幕底边，底部安全间距放在滚动内容末尾。后两类不变。申请、持仓和分红的数据规则见[数据接入记录](stellavia-data-integration.md)。

- 法人认证初回表单已接入 C08「出金口座」，自行修正跳过银行录入。模式判定与联调事项见 `docs/corporate-verification-roadmap.md`。
- C09/C10 已接法人上传接口，初回与自行修正共用必要书类两页，必填文件上传成功后可进入资料核对。
- C11 确认页已接法人 submit。提交成功后显示成功页并刷新法人详情，修正申请完全省略 bank。
- 法人认证成功后显示原本邮寄提示，可从成功页或会员信息进入六节点进度。详情的 verificationStatus、userOps 与 auditLogs 共同决定当前环节。
- 法人进度页已接 C21/C22 寄件与收件。userOps 控制操作，寄件必填说明，收件经二次确认才写入 review，成功后重新读取详情。

基金列表卡片保留 160 逻辑像素封面，标题位于图下，最多两行。募集开始日期以静态信息条显示。申请金额条按实际认购比例填充，到 100% 满格；超募时文字继续显示实际比例；点击卡片进入详情，右上角星标单独切换收藏。

首页按 Figma「テスト版 12/1」调整：里程试算位于基金与酒店之间。基金卡整卡进入详情，标题下展示与基金列表同口径的募集金额（seniorInvestorTotal），募集前仅在募集状态区显示募集开始日期；三项指标区分数字与单位字号。首页酒店按一晚查询，显示每晚起始里程。

### 2026-12-04 宿主里程永久有效与试算

- 以日本时间 2028-01-01 00:00 为发放分界。此前等级表在通常有效月数下追加「無期限」，此后仅显示通常期限。历史发放的永久里程继续有效。
- 到期日在日本业务日历中为 2200 年及以后的获得记录（EARN、EARN_FIRST_INVEST、EARN_FIRST_IDENTIFY、ISSUE）显示无期限。到期提醒和汇总共用过滤后的明细，不影响可用余额。历史余额迁移和实际失效处理由后端负责。
- 原生及里程 H5 的试算预设年利率为 8%，等级里程获得率与基金实际收益率保持不变。
- 里程 H5 五张等级卡在活动期内淡化并划掉通常月数，下方用等级色展示「今なら」胶囊和「無期限」。活动结束同时移除徽标与删除线。

- 首页试算每次默认 100 万日元、年利率 8%、12 个月，可自由调整。从基金详情（含 HTML 活动页）进入且两项参数齐全时，仅投资额可调整。试算采用公开投资类别的固定年率（借款采用利息），只有预计区间时采用下限；期间取该基金的运用月数。资本型按期末收取，其余按现有每月收取模型估算。获取不到的年利率默认 8%、期间默认 12 个月，对应缺失项可编辑；已获取的字段保持只读。详情获取失败时两项均可编辑。
- 基金试算将接口返回的日文时长（如「1年間」「12ヶ月間」）转换为月数，原生与 H5 采用相同口径。

- 独立等级详情 /home/ranks 在支持 WebView 的设备优先读取当前 OA 地址同源的 `/c-assets/banners/pages/ranks.html`，保留配置的协议、域名和端口，不附加 API 路径；加载前检查 HTML 包含 StellaRankDetails 和 receiveRankDetails 接口，遇到官网首页（即使 HTTP 200）、重定向或请求失败时回退到内置 ranks.html（与上传包一致），App 使用当前环境的等级规则与语言。手机单列卡片的有效期标题、划线月数及「今なら 無期限」共用左边线。

- 活动基金 HTML 打开原生试算时优先传递页面的基金条款；远程概要未取得时读取活动页概要区展示的值。不从试算输入框取值。本地和远程 HTML 点击时直接传递年利率、运用月数和类型；旧页面从已渲染的概要读值。原生基金详情复用当前已加载的条款。进入计算器不请求基金详情，缺失字段沿用可编辑默认值。

### 基金申请 20-04 至 20-07

- [基金申请专项预览](../fundex/README.md#基金申请专项预览)通过独立 Debug 入口 `main_fund_application_preview.dart` 直达四步。仅复用展示组件，文件确认和提交均在本地模拟，正式入口仍要求从书面确认开始。
- 新申请按书面确认、口数输入、内容确认、申请完成四步展示。历史申请、当选、入金仍由原路径及订单参数独立进入。新申请的旧口数和确认链接也从书面确认开始。
- 逐份加载有效 PDF，在阅读器里确认后才可勾选同意。返回修改时保留已确认文件、同意状态和口数。沿用无有效文件时不要求逐份确认的处理，此时明确显示无文件并要求确认风险。最终提交前仍复核本人认证和额度，提交成功后不可返回重复提交。
- 口数快捷选择 1、10、50、100，按开放投资者额度禁用超限值。用项目单价、期限、年化收益和现有试算规则估算税前分配与里程，缺失数据不套用示例。募集方式区分先着式和非先着式。完成页显示成立前及电子交易文件（类型 1、2），前往宿主基金管理的応募中或首页。

### 2026-12-14 基金申请入口

- 活动 Banner 的「投資する」只传递基金 ID 并跳转到原生申请页。原生申请页显示加载视图，查询最新募集状态，处理登录、认证、剩余份额与余额。申请数据只在当前页面和登录会话内复用，不向 H5 返回会员信息。原生基金详情和直接进入申请页使用同一套检查。历史申请结果页不触发新申请检查。详见 [首页 Banner](home-redesign.md)。
- 申请入口实名认证未通过、未开放募集、募集已结束或名额已满时，原生弹窗只提供确认按钮。确认后退出整个申请流程并返回来源页，无上一页时返回基金详情。未登录仍转登录。基金详情、实名认证或申请额度接口返回明确的业务拒绝信息（如 HTTP 200、业务 code 500 且 msg 非空）时，弹窗显示后端提示并在确认后返回。网络异常、无有效提示或数据格式异常时保留重试。
- 最终提交前重新查询实名认证状态，法人仍需 CONFIRMED。复核未通过时同样弹窗，确认后退出申请流程。个人证件缺失或过期错误的测试例外仅适用于非生产版本连接测试 OA 主机 testoa.gutingjun.com。生产环境收到该错误时弹窗显示错误，确认后退出申请流程。
