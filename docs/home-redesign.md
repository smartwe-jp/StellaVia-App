# Home redesign — 2026-10-28

## Scope and reference

- Home keeps its header and the signed-in bottom tab bar visible during scrolling. Guest home keeps the fixed header and existing registration controls. Pull-to-refresh and tab reselection still work.

- Member: [首页 · 会员首屏](https://www.figma.com/design/I9xMTxYMyek9AvMWtDvkFi?node-id=8093-578).
- Guest: [12 見つける（ゲストホーム）](https://www.figma.com/design/I9xMTxYMyek9AvMWtDvkFi?node-id=8190-1917).
- Keep the existing root tabs, latest-fund carousel and featured-hotel carousel, their live data and navigation. These explicitly retained lists take precedence over the sample fund layout and absence of hotels in Figma.
- Member home: brand header with notification badge, localized personal greeting, bundled Figma hero photo, fund/hotel quick actions, existing lists, miles summary and rank teaser.
- Guest home: brand/login header, service teaser, existing lists, simulation teaser, rank teaser and a fixed registration action above the existing tab bar.
- Remove the old hero, registration campaign, verification reminder feed, attraction section, investment flow and license/footer from this page only. Their external widgets, routes, verification guards and other feature implementations remain available.

## Verification reminders (2026-11-20)

Signed-in home shows the personal/corporate profile reminder and separate email and phone reminders. Email follows the existing settings verification state. Phone appears when the login-index response has an empty phone number. Each contact reminder opens its corresponding verification page in Settings.

## Pending features

Miles booking remains a localized “coming soon” action. Miles balance, public rank rules and simulation are now integrated as recorded in the dated sections below; booking eligibility is not implemented.

## Service and rank information pages (2026-10-28)

- [14 宿主優待について（内容紹介）](https://www.figma.com/design/I9xMTxYMyek9AvMWtDvkFi?node-id=8201-760) is implemented at `/home/service`: ABOUT, TWO RETURNS, the five membership tiers and HOW TO START. The Figma photograph (8221:765) is bundled as `assets/images/home_service_about.png`, displayed at 220-point height with cover cropping.
- [15 ランク制度を詳しく見る](https://www.figma.com/design/I9xMTxYMyek9AvMWtDvkFi?node-id=8224-919) is implemented at `/home/ranks`, reusing the feature-owned rank section/cards.
- Both routes are explicitly public and open above the root tab shell. Home entry points use push; the service-page rank button pushes the rank page. Back pops the prior page, retaining service scroll position; direct entry falls back to `/home`.
- Guest service CTA opens `/guest-guide/register`. For authenticated users it becomes the existing fund-browsing CTA at `/funds`, avoiding an unnecessary registration route.
- Rank thresholds, rates, validity, advance windows and room counts reproduce the design's provisional information. The design's internal-draft/change notice remains visible. These values are presentation content only, not an account state or booking policy. Investment-return copy also follows the supplied design; no live financial calculations or backend contracts are added.
- All copy is localized in the four ARB files. `home_rank_content.dart` maps display content; `home_rank_detail_card.dart`, `home_rank_details_section.dart` and `home_service_sections.dart` own feature UI. Generic cards/buttons/headings continue to use `core_ui_kit`.
- User-confirmed subsequent home changes are preserved: featured hotels are hidden, the miles card is removed from the composition, and simulation is shown in both auth states. Existing hotel construction remains and currently produces an unused-local warning; it was not changed as part of these two pages.


## Implementation

- Page composition: `fundex/lib/features/home/presentation/pages/home_overview_tab_page.dart`.
- Feature widgets: `home_redesign_header`, `home_brand_intro`, `home_quick_actions`, `home_miles_card`, `home_simulation_card`, `home_rank_teaser`.
- Generic buttons/cards and typography use `core_ui_kit`; feature-only background, guest gradient and decorative rank colors are in `presentation/support/home_design_theme.dart`.
- Hero image is the Figma brand photograph (8093:618), bundled as `assets/images/home_member_hero.png` and cropped with BoxFit.cover in the 166-point hero. Guest arrows and calculator are local Figma PNG exports at their design geometry (6×10, 22×22 and 8×14); no temporary Figma URLs are used at runtime.
- Japanese, English, simplified and traditional Chinese strings live in ARB; localization Dart is regenerated.
- Existing pull-refresh/lifecycle-refresh scope and cached-list behavior are preserved. A transient error does not intentionally clear existing fund/hotel content. Tab shell implementation is unchanged.

## Validation

Targeted home analysis, localized small-screen widget rendering, asset rendering, action callback checks and `git diff --check`. Optional section-preview export: `HOME_PREVIEW_DIR=/tmp/stellavia-home-preview fvm flutter test test/features/home/presentation/widgets/home_redesign_test.dart` from `fundex`. Preview renders cover the changed sections; retained network-fed lists and full device/backend behavior need runtime regression.

Results: home and new-test static analysis passed; widget rendering passed for all supported locales at 390 points and 320 points (1.3× text), with the member hero decoded before screenshot export. Member/guest section previews were visually inspected. No raw colors were added to page/widget files; decorative colors are confined to the feature theme. `git diff --check` passed. No physical-device or authenticated backend regression was performed.

Information-page validation: 24 targeted tests passed (auth redirects plus navigation, registration/member CTA, scroll restoration, direct-entry back fallback and four-language narrow-screen rendering at 1.3× text). Full-length service/rank render previews were inspected. New pages/widgets/content and router analysis passed; whole-home analysis retains the user-hidden hotel's unused-variable warning. No physical-device regression was performed.

## 2026-10-29 首页可用数据接入

- 以本轮开始时的实际首页代码为基准：登录态里程卡已在首页恢复，酒店列表仍隐藏，试算卡仍对两种登录状态显示。本轮不恢复隐藏酒店、不调整Tab。
- 登录态里程卡通过 host_miles usecase/repository 请求 `/crowdfunding/points/user-account-summary`，只将 availablePoints 用作可用余额；零值显示0，未知显示破折号，不使用totalEarnedPoints替代余额。
- 首页等级预览通过 `/crowdfunding/offline/listRules` 请求公开等级列表，按minAum排序显示tierCode，不假定用户当前等级。详情页和服务介绍页仍保留原有内容，待另行指派。
- 用户称呼、通知和最新基金沿用既有数据。试算与里程预约操作仍提示准备中；本轮不启动预约、支付或资产统计页。
- 数据加载/重试/金额格式化独立在home的controller、providers、support与widgets中，页面只绑定。首次错误提供重试；刷新中与刷新失败保留同一账号的旧值；登录身份变化重建账户状态，丢弃旧请求的迟到结果，游客不请求私有余额。
- autoDispose controller仅在首页被监听期间保存结果；下拉、Tab返回、子页面返回和App前台恢复触发刷新，网络不可用时沿用既有跳过策略；并发刷新复用在途请求。
- 新文案覆盖ja/en/zh/zh_Hant。小屏320px、1.3字号覆盖余额与错误状态；重试不会误触预约。
- 验证：首页状态、账号切换、刷新失败/重试、返回/前台刷新及四语言布局测试；定向analyze只保留原有隐藏酒店featuredHotelCards未使用警告。未进行登录账户/真机联调。

## 2026-10-29 等级说明页数据接入

- 等级详情与服务介绍共用HomeRankDetailsSection，均已从公开listRules读取规则，移除固定五级数值。独立autoDispose信息页provider避免首页常驻缓存影响再次进入。
- tierCode映射名称；minAum/maxAum映射日元门槛（按minAum排序，缺失下限显示未知，maxAum=null显示下限及以上）；pointRate乘100显示百分比；expireMonths/leadTimeMonths/maxRooms分别映射有效期/提前预约月数/最大室数。区间仅呈现接口上下限，不额外推断边界资格。
- null字段显示破折号，不使用设计稿默认值。可支持新增等级与变化后的数值，配色索引不会因等级数超过五个越界。
- 原有介绍文案和版式保留，移除“内部草案/获得率未公开”段落与“暂定”等级标签，避免与当前读取的规则数据矛盾。
- 首次加载显示进度，失败提供重试，空列表显示本地化空状态；重试失败保留已有规则。ja/en/zh/zh_Hant均已生成。

## 2026-10-29 首页试算器

- 按 [13 シミュレーション](https://www.figma.com/design/I9xMTxYMyek9AvMWtDvkFi?node-id=8190-2037) 实现公开路由 `/home/simulation`，首页两种登录状态均可进入。游客注册按钮固定在试算页底部安全区上方，会员的浏览基金按钮位于滚动列表末尾。Tab 不变。
- 金额 1–5000 万日元（步长 1 万）、年利率 3–10%（步长 0.1%）、期限 1–36 月；默认 100 万、6%、12 月。支持每月分红 / 到期分红切换。
- 税前单利：月分红 = 本金 × 年利率 / 12；期间分红 = 本金 × 年利率 × 月数 / 12；总额 = 本金 + 期间分红，日元向下取整。每月分红模式总额包含期间已发放分红，并非最后一笔到账金额；页面说明该口径。
- 用输入金额独立匹配公开 listRules（minAum 包含、maxAum 不包含），不叠加登录用户资产；估算里程 = 本金 × 等级 pointRate × 月数，向下取整。不模拟到期失效或未来等级变化。规则缺失/加载失败时里程及晚数显示未知，支持重试。
- 用户同意先假定每晚兑换值：集中在可替换的 calculator 参数 exampleMilesPerNight，默认 10,000 mile/晚；页面明确标记假设与酒店/日期差异，晚数取完整晚数。该数值不是后端兑换政策。
- 输入状态由 controller 管理，纯 Dart domain 负责计算，布局拆分为输入与结果 widgets；四语言 ARB 已生成。返回箭头使用 Figma 本地 PNG，系统状态栏使用原生状态栏，不绘制设计稿的固定时间/电量。
- 验证：24 项定向计算/交互/游客路由测试通过，包含四语言、会员/游客和 320px、1.3 倍字号布局；截图已人工查看。定向静态分析及 git diff --check 通过，页面/widgets 无硬编码颜色。未进行真机或登录账户后端联调。

## 2026-10-29 样式与控件收敛

本期首页、信息页文字排版集中到 HomeTextStyles，试算排版保留在 HomeSimulationTheme。计算器使用 SDK AppSlider/AppTwoLineSegmentedControl，输入及结果仍为 home 专属组合；服务回报卡/试算入口/结果卡使用扩展后的 AppCard。保留视觉尺寸、文案和计算数据规则。验证及基础控件维护路径见 `stellavia-shared-components.md`。

## 2026-10-29 按 Web MILE SIMULATION 对齐

- 参考用户提供的 `http://192.168.5.120:5175/`，读取 HomeMileSim.vue 的 calc/pickRank 与四语言文案。进入试算页即以 100000 里程预取酒店；点击试算按钮后才计算并按实际里程展示酒店，复用 12 小时内可覆盖的查询结果。编辑条件仅标记原结果过期，隐藏旧酒店并提示重新试算。
- FINANCIAL RETURN／配当：每月配当（或满期一次性配当）、累计配当、总领取额及领取时机；累计配当按输入月数计算，替代原来的固定年度分红。
- EXPERIENCE RETURN／宿主優待：等级、月获得率、每月里程及累计里程。默认100万、6%、12个月：每月5,000日元、累计60,000日元、总额1,060,000日元；BRONZE月率0.525%，每月5,250里程、累计63,000里程。
- 算法：月配当=P×年率/12；累计配当=P×年率×月数/12；总额=P+累计配当；月里程=P×月pointRate；累计里程=P×月pointRate×月数。每个结果最终向下取整，累计不使用已截断月值。
- 等级按 Web 的最高已达到 minAum 门槛匹配，取代之前 maxAum 区间筛选；继续使用公开接口的小数月率，不复制网页的硬编码等级fallback。规则未加载/错误仍显示未知并可重试。
- 删除每晚10,000里程假设、晚数计算、相关说明及文案；用户明确本次不加入网页固定示例酒店列表。以上取代本页前文的晚数假设与年度分红展示说明。
- 本轮验证：计算与四语言/会员游客/320px及1.3倍字号交互测试通过；定向 analyze 与 diff 检查通过；结果上下两部分截图已复核。未进行真机或真实账户联调。

### 2026-10-30 首页宿主マイル预约入口

已登录首页的宿主マイル预约入口改为 push `/hotel-booking/host-miles`，打开现有真实数据酒店里程首页，返回后保留首页导航栈。不再提示准备中；后续预定流程范围不变。

### 2026-11-10 首页宿主优待卡

首页顶部将宿主优待与公开等级预览合并到同一张深蓝色卡片。等级按公开规则顺序以等宽横向叠层卡片展示，整组四角半径为 12，距外卡左右边缘和底边各 6 个逻辑像素，采用各等级规范色，浅色卡面右下角叠放唯一的服务详情按钮，点击进入 /home/service。会员问候保留在卡片上方。

### 2026-11-10 首页里程酒店预览

首页在最新基金之后展示「泊まれるホテル」。按宿主マイル入口的默认入住日期查询 stayBenefit=true，展示最多四家本次入住有参考里程、可预订且未售罄的酒店。「一覧を見る」打开 /hotel-booking/host-miles。酒店卡片携带当前查询条件和楼栋代码打开所选酒店的宿主マイル详情页，空列表也保留入口。首页不再展示或刷新二级市场列表。

- The guest home header shows a settings button to the right of Login. It opens the existing guest settings page at `/profile/settings`.

- 2026-11-18：宿主优待详情页移除等级卡下方「ランク制度を詳しく見る」按钮及对应区块间距。

- 2026-11-18：首页精选区块的「一覧を見る」入口统一为13／500，通过AppSectionHeader可选actionTextStyle配置；区块标题使用15／700。

- 2026-11-18：宿主优待ABOUT首图区域改为视频入口，直链及 YouTube 视频自动静音循环播放，隐藏播放控件、加载指示器和进度条，其他外链保留跳转入口。默认播放 https://testoa.gutingjun.com/vid/stella_0002.mp4 。可通过 HOME_SERVICE_VIDEO_URL 覆盖，显式传空值时显示准备中封面。

## 2026-11-19 首页导航品牌 Logo

登录和未登录首页共用原始透明底 `SV_purple_wordmark.png` 品牌图（英文及日文组合），替换文字排版的 STELLAVIA。56 高导航栏内按 120×39 居中、左侧16留白，与右侧操作区间隔12；窄屏可等比缩小。深色主题使用同套白色原始图。登录页面与其他页面的文字标识不在本次范围。

## 2026-11-25 独立访客引导

首次启动先展示 00-02 至 00-04 教程。教程结束或后续启动时，未登录用户进入 `/guest-guide` 视频欢迎页，已登录用户进入会员首页。00-05 欢迎页保留右上角语言选择。底部注册和登录分别打开 `/guest-guide/register` 和 `/login`，点击登录下方的白色「ログインせずに閲覧する（ゲストモード）」文字按钮或上滑均可进入访客首页。视频取当前 OA 站点的同款素材，无法播放时显示内置封面。发现页提供服务详情、基金与宿主里程酒店的列表及详情入口，预览使用现有数据源。引导试算复用完整试算页，并以独立状态从 100 万日元开始。进入页面时预取酒店的参数为 100000 里程。引导注册在 02-01 选择个人或法人。两张卡片保留认证方式摘要，仅展开选中项的个人准备清单或法人申请流程。随后共用邮箱发码、协议、注册与换取会话流程。02-04 可继续认证或进入基金列表。后台仍允许选择类型时，02-04 按注册意向直接进入个人认证或法人认证表单。稍后从首页或会员信息进入首次法人认证时保留准备页 02-05。没有意向记录时保留类型选择页。所有 App 内注册入口统一打开此流程，旧注册路径兼容重定向。

欢迎页活动条从当前 OA 站点的 `/c-assets/welcome_campaign.json` 读取。上传文件为 [welcome_campaign.json](../exports/home-banners/welcome_campaign.json)。设 `enabled` 为 false 可隐藏活动条。四种语言分别配置 intro 和 reward，未加载成功或缺少当前语言时使用 App 内置文案。该配置只控制展示，不发放里程。

访客发现页直接复用原首页的访客视图，位于主 Tab 路由之外。页头、服务介绍、试算卡、基金与酒店区块以及底部注册按钮均随原首页更新。引导试算保留独立路由，注册使用全 App 共用流程。
未登录时，基金和酒店的「一覧を見る」分别 push 到独立基金列表和宿主里程酒店列表，返回保留首页位置。底部 TabBar 仅在已登录时显示。
关闭登录页或未登录时前往 /home 都进入 /guest-guide/discover，视频欢迎页位于其下，可通过系统返回手势回去。底部注册按钮下方显示紫色描边的登录按钮，按钮组保留系统安全距离。

### 2026-11-27 首页服务轮播

首页顶部两张卡片每 10 秒循环切换，支持手动横滑；手动切换后重新计时，离开页面或切入后台时暂停。服务特点卡使用 Web 酒店页的原色雪山旅馆背景插画（本地 PNG，按整张卡片宽度铺设），标题使用加粗主题紫色，标语使用黑色文字和细白描边，右下角白底紫色描边按钮打开详情，宿主优待沿用紫色等级卡及详情按钮。游客和会员均可打开原生详情。服务特点（`/home/features`）对应 Web `/features` 的双重回报、投资与住宿特点、入门流程和 FAQ。宿主优待（`/home/miles`）对应 Web `/miles` 的等级、试算、两个里程示例和入门流程。两页均使用 App 通用详情导航栏，省略酒店列表及其请求。等级使用 App 的已有数据源，试算由按钮触发。

「TWO RETURNS」以深蓝色投资回报卡与米色旅行体验卡呈现，两卡之间使用 × 连接。手机上下排列，可用内容宽度达 680 时并排等高展示。收益风险说明置于投资回报卡内。

服务特点详情以白底「WHY STELLAVIA」大标题、品牌标语和导语开头，FUTURE 与 NOW 各以三组编号线稿说明呈现。紫底入门流程采用四步图文布局，FAQ 默认打开首项，支持单项展开或全部收起。

宿主优待详情的静态文案以 https://staging.stellavia.co.jp/miles 为准，包含等级适用范围、试算说明和两个投资示例的阶段及期末结果。等级数值继续由 App 接口提供。

首页轮播紧贴导航栏并横向铺满。下方等级卡显示宿主等级、可用及即将失效的里程，提供里程订房、查看预订和查看持有基金入口。等级卡及四个快捷入口仅会员可见。试算入口紧接快捷区，访客则从轮播下方直接进入试算。

02-2 已登录、本人确认完成前的首页顶部使用基金活动轮播、现有认证流程提示、真实会员姓名与等级，以及基金、酒店、预约记录、保有基金四个入口。认证提示按现有可操作状态显示；通知角标使用实际未读数。

## Configurable home banners (2026-11-30)

Each cold start and return from the background fetches `/c-assets/home_banners.json` on the configured OA origin (including its port, excluding its API path). The upload manifest uses relative image and HTML paths, so the same files can be deployed to each environment. Override the manifest URL with `--dart-define=HOME_BANNERS_URL=https://…/home_banners.json`. Upload the contents of `exports/home-banners/` into the server’s `/c-assets/` directory. Serve the raw JSON array over HTTPS. Keep IDs unique and stable; array order determines carousel order. Every entry appears on Home, with no ID filter or item limit. Each entry has `id`, `image`, and `url`. HTTPS destinations and paths relative to the manifest are supported; `assets/…` explicitly selects a file bundled in the installed app. Returning to the Home tab or pulling to refresh also reloads the manifest. All distinct remote carousel images begin preloading as soon as the manifest arrives, regardless of the visible slide. During refresh the carousel keeps its last manifest and the current banner’s previous frame until its replacement renders. Each successful manifest fetch adds a shared request revision to same-origin image and page URLs so they reload on use. The fallback manifest retains the last successful resource URLs. For a new campaign with hosted files, an entry can be `{"id":"summer","image":"banners/summer-v1.png","url":"campaigns/summer.html"}`. A valid empty array hides all banners. Dev and staging use the bundled manifest immediately if the remote request fails or returns invalid content. Production tries the last successful configuration for the same URL before using the bundled `fundex/assets/content/home_banners.json`.

The public route `/home/banner/:id` opens the configured H5 inside the app. Main-frame StellaVia hotel links leave the H5 and switch to the hotel tab. A hotel link opens its detail above the hotel list, so Back returns to that list. The features-to-FAQ link pushes the Settings FAQ route and preserves the service features page on the back stack. The Settings FAQ route opens the same configured FAQ page as the home FAQ banner.

The three configured H5 pages and Settings FAQ use the shared app navigation bar, centered brand loading indicator and retry state from configuration lookup through WebView navigation.

An optional `"action": "register"` opens the native `/guest-guide/register` flow directly for guests. Keep `url` for signed-in members and older clients. Missing or unrecognized actions open the configured page. The cached manifest retains the action.

The campaign uses registration for guests and retains 通天閣西48『206号室』 (471315482244153344) as its fallback. Deploy `home_banners.json`, `banners/images/campaign.png` and `banners/pages/fund.html` together under `/c-assets/`. The campaign ID and manifest paths stay unchanged. The cover promotes the 3,000-mile registration offer. The detail page contains Osaka property images and no longer includes the previous fund’s initial-investment promotion. The bundled page reads the staging overview, the hosted export reads the production overview, and native application checks stay on the app’s configured OA host.

The campaign entry can use a bundled asset or an HTTPS page. Native fund actions are available to assets/banner-h5/fund.html and HTTPS pages on the manifest origin at /c-assets/banners/pages/fund.html or fund-<id>.html in the same directory. A message is accepted only while the original campaign is current. Both forms of the campaign keep a fixed viewport scale. デモ投資 opens the native calculator and Back returns to the same WebView. Older hosted pages retain their StellaCampaignCalculator channel.

Both 投資する buttons send only `apply/<numeric project ID>` through StellaFundCampaign. For the previous hosted HTML, the App rebinds its two buttons on page load. The overview still refreshes on open and foreground. Standalone browsers retain their Web application link. No member data or eligibility result is sent to JavaScript.

The native application route shows its own loading view and fetches the current project. Open funds prompt guests to log in. For members it checks verification and remaining units concurrently, then loads the account balance. When verification fails, the fund is unavailable or fully subscribed, the native alert has a single confirmation button that returns to the source page. A failed API envelope with an explicit user-facing message follows the same alert and return flow, including either parallel lookup. Transport failures and invalid data retain retry and back actions. A hosted or bundled campaign must reference a project available on the current OA server. The native application never switches API hosts based on the HTML URL. Application history does not use this entry check. Final submission always rechecks verification.

Figma 02-2 and 02-3 share the signed-in home header, banner proportions, member name, live rank badge, My Page link and four quick actions. The verification reminder appears above the name when action is required. Neither frame uses the large rank and miles balance card.

Hotel links in the banner H5 pages navigate directly to native host-mile booking. The hotel list opens the miles segment at `/hotel-booking?mode=miles`. Individual hotels open their native detail in hostMiles mode with the same segment underneath. Both replace the H5 navigation stack. The hotel tab and home hotel links now open the miles list without a booking-mode selector.

### Signed-in home update · Figma 10-01 through 10-03

The home card follows verification status. Registration and corrections use step 2, pending review uses step 3, and corporate mail actions retain their specific instructions. The personal review offer appears only for an enabled campaign with localized copy. Existing verification navigation still refreshes status on tap.

Personal status 4 or corporate CONFIRMED replaces the reminder and inline badge with the summary. Home and the asset rank card share the operating balance (user-tier-info.currentAum via myPageTierProvider, with no chart fallback) and available miles (user-account-summary.availablePoints). Pull-to-refresh updates both resources. The tier response supplies currentTier and pointRate × 100. Missing values display a dash. The signed-in overview skips featured hotel display and refresh. Signed-in banners and the four quick actions are temporarily hidden via _showMemberBanners and _showMemberQuickActions. Their implementations remain available. The member name and My Page link are also hidden via _showMemberIdentity. The signed-in calculator shortcut is hidden via _showMemberSimulation, preserving the simulation page and routes. Any email or phone reminders appear above the card, so the fund list follows it directly. Guest home is unchanged.

The signed-in 10-01 fund carousel uses cards up to 300 logical pixels wide with a single cover, status, title, subscription progress, estimated annual yield and operating period. It shows up to four funds, open (1) first and upcoming (0) second, preserving API order within each group. With no matching funds the carousel is hidden. The detail and full-list routes are unchanged. Guest fund and hotel cards retain their original layout.

### Home menu · Figma 00-07 and 00-08

Both the guest discovery home and signed-in home show the menu at the right of the header. The guest header shows only the menu action, with login and settings shortcuts temporarily hidden via showGuestActions. The signed-in header keeps the notification bell. The menu opens above the tab bar. The fund and hotel links use native routes. Features and benefits use the existing App HTML routes /home/banner/features and /home/banner/miles, including manifest lookup and bundled fallback. NEWS / JOURNAL opens https://stellavia.co.jp/app/news in the in-app WebView for guests and members in every environment. NEWS alone opts into the SDK's `preferWebHistory` mode. Back uses the current WebView history, including Android system Back and WebKit edge navigation. When history exists, × exits the viewer directly. At the first page, Back returns to the app. The SDK still checks any configured exit guard before leaving. Other pages retain their existing behavior. About opens /home/banner/about. JP and EN use the existing language preference. The bottom actions are login and registration for guests, My Page and confirmed logout for members. Settings and the home menu share the same logout flow.

### Fund list · Figma 20-01

The second tab is Funds. The third tab now opens My Assets (/assets) using the existing summary page without a back button. The original My Page shortcut (/profile/summary) retains its back button. Both routes support pull-to-refresh and refresh the visible summary on return or resume. The fourth tab opens hotel booking. My Page now links to booking management under Hotels. The tab bar uses the five 24px Figma icons from component 3:5628 in the order home, funds, assets, hotels and profile. The fund tab and standalone guest list both reuse HomeMemberFundCard in a single column. The tab keeps a fixed wordmark header without notifications or menu. The guest list keeps its fixed back button. When the two-row filter grid scrolls fully behind the navigation bar, a single horizontal filter bar pins below it. The pinned bar slides and fades in with a soft gradient at its lower edge, respecting reduced motion. Both controls use the same selection. The six filters are All, Upcoming (0), Open (1), Closed (3), Operating (4) and Ended (5). All retains every returned project in API order, including failed and completed recruitment. There is no favorites filter or star on the list. Detail actions and saved data remain unchanged.
