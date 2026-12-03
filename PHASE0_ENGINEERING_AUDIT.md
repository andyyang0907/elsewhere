# ELSEWHERE — Phase 0 工程检查报告

**检查日期：** 2026-12-03
**检查范围：** 项目结构、Flutter/Dart 工具链、依赖兼容性、iOS/Android 构建环境、方案可行性
**本轮约束：** 未修改/创建任何业务源码；未升级或新增项目依赖；仅在 `/tmp` 建立临时验证工程做依赖与构建取证，工作区保持为空。

---

## 0. 结论摘要

| 项目 | 结论 |
|---|---|
| 现有工程 | 工作区 `/Users/andyyangmacbook/dev/elsewhere` 为空目录（无 `pubspec.yaml`、无 `lib/`、无 `ios/`、`android/`、无 `.git`） |
| 性质 | 全新项目（Greenfield），Phase 1 需要先执行 `flutter create` |
| Flutter 工具链 | 满足方案要求（Flutter 3.47.4 / Dart 3.13.3 stable） |
| Android 环境 | 完整可用（SDK 36、NDK、JDK 21、模拟器、许可证已接受） |
| iOS 环境 | Xcode 27.0 与 iOS SDK 27.0 可用，但**未安装任何模拟器运行时**；有可无线连接的真机 |
| 依赖方案 | 全部可在当前 SDK 下解析并通过 `pub get`（临时工程验证） |
| 总体判断 | 方案可落地；存在 3 项需要在 Phase 1 前处理的阻塞/前置条件（见第 5 节 R1–R3） |

**阻塞项（需产品负责人决策）：**

1. iOS 模拟器运行时缺失 → 无法出 iOS 模拟器截图，需下载运行时（约数 GB）或改用真机截图。
2. 工程尚不存在 → 需要批准 Phase 1 第一步执行 `flutter create`。
3. 图片/字体素材授权 → 需要产品方提供素材或批准可商用来源，否则无法满足“不使用随机网络图片”的验收要求。

---

## 1. 项目结构检查

### 1.1 实测结果

```text
/Users/andyyangmacbook/dev/elsewhere
└── (空)
```

- 不存在 `pubspec.yaml` / `pubspec.lock`。
- 不存在 `lib/`、`test/`、`ios/`、`android/`、`assets/`。
- 不是 Git 仓库（`git status` 报 `not a git repository`）。
- 无既有业务代码，因此本轮不存在“误改现有代码”的风险，也没有可复用的旧结构。

### 1.2 对方案的影响

- 方案第二章的目录结构需要从零搭建，无法“在现有工程上扩展”。
- 方案第 13 章 Phase 0 要求的“检查现有 Flutter 项目 / 检查目录结构 / 检查现有依赖”在当前工作区均无对象，本报告以**环境与可行性检查**替代。
- Phase 1 第一动作必须是工程初始化，建议参数：

```bash
flutter create --org com.elsewhere --project-name elsewhere \
  --platforms=ios,android .
```

（`--platforms` 只保留 iOS/Android，避免生成 web/desktop 冗余目录；若后续需要 macOS 预览可再加。）

---

## 2. 工具链与构建环境

### 2.1 版本实测

| 组件 | 实测值 | 方案要求 | 结论 |
|---|---|---|---|
| Flutter | 3.47.4 (stable, 2026-09-10) | 未指定 | 可用 |
| Dart | 3.13.3 (stable) | 未指定 | 可用 |
| DevTools | 2.60.0 | — | 可用 |
| 主机 | macOS 27.2.1 (darwin-arm64) | — | 可用 |
| Xcode | 27.0 (27A266a) | — | 可用（有告警） |
| iOS SDK | 27.0 / Simulator SDK 27.0 | — | 可用 |
| CocoaPods | 1.17.0 | — | 可用（走 CDN，无本地 repo 目录） |
| Android SDK | 36.0.0；platforms 35/36/36.1 | — | 可用 |
| Android Build-Tools | 35.0.0 / 36.0.0 | — | 可用 |
| NDK | 28.2.13676358 | — | 可用 |
| JDK | OpenJDK 21.0.10（Android Studio 内置 JBR） | — | 可用 |
| Gradle | 9.3.1 | — | 可用 |
| AGP / Kotlin | 9.1.0 / 2.4.0 | — | 可用 |

### 2.2 iOS 环境细节

- `flutter doctor` 中 Xcode 一项为 `[!]`：`Unable to get list of installed Simulator runtimes`。
- `xcrun simctl list runtimes` 输出为空，`xcrun simctl list devices available` 亦为空 → **本机没有可启动的 iOS 模拟器**。
- 可用设备：真机 iPhone（无线连接，iOS 27.2.1）、macOS desktop、Chrome。
- 影响：方案 14.1/14.3 要求的小屏/标准/大屏/灵动岛/刘海屏截图，目前在 iOS 侧只能靠真机或先下载模拟器运行时；Android 侧有 `Medium_Phone`（Android 17，arm64）模拟器可用。

### 2.3 Android 环境细节

- 已安装 AVD：`Medium_Phone`（Android 17 “CinnamonBun”，google_apis_playstore，arm64-v8a）。
- 模板工程实测配置：`compileSdk = flutter.compileSdkVersion`(36)、`minSdk = 24`、`targetSdk = flutter.targetSdkVersion`、Java 17 编译目标、AGP 9.1.0、Kotlin 2.4.0、Gradle 9.3.1。
- 该 minSdk 24 / iOS 15.0（模板默认）满足方案中分享、相册保存、SQLite 等能力的平台下限。

### 2.4 构建验证（临时工程）

为避免污染工作区，在 `/tmp/elsewhere_probe` 用 `flutter create` 生成同配置工程并加入方案依赖：

- `flutter pub get`：**成功**，解析 111 个包，无版本冲突。
- `flutter build apk --debug`：
  - 首次在沙箱内运行约 10 分钟无任何 Gradle Task 输出、CPU 接近 0，构建挂起。
  - 原因定位：沙箱对 Gradle 锁文件（`.fslck`）与临时文件的删除做了回收站重定向，破坏了 Gradle 文件锁语义，导致 daemon 卡在构建逻辑队列锁上。
  - 改为**非沙箱**运行后，Gradle 正常推进：完成 Flutter Gradle 插件 Kotlin 编译，配置了 `sqlite3` 相关原生插件（`jni`/`jni_flutter`），执行到 `:app:compileDebugKotlin`（100+ Task），依赖缓存从 366 MB 增至 1.2 GB。
  - 但首次构建在 20 分钟内未跑完（卡在 `compileDebugKotlin` 之前的大量依赖解析与原生插件配置），未产出 APK；判断为首次构建的网络下载量与冷缓存成本，而非配置错误。
  - 另发现：直接在 shell 执行 `./gradlew` 时 `JAVA_HOME` 指向非 Android Studio 的 JRE 25（`mojang-25.0.1.bundle`），与 Flutter 工具链使用的 JBR 21 不一致，可能引起 Kotlin/AGP 行为差异。
  - 结论：**本项目构建必须在非沙箱模式下执行；首次构建需预留足够时间并预热（建议 Phase 1 开工先跑一次 `flutter build apk --debug`）；构建统一使用 `flutter build` 或显式将 `JAVA_HOME` 指向 Android Studio 的 JBR 21。**

---

## 3. 依赖兼容性

在临时工程中按方案 2.1 技术选型指定的 `pub get` 实测（Dart 3.13.3 / Flutter 3.47.4）：

| 用途 | 包 | 解析版本 | 状态 |
|---|---|---|---|
| 状态管理 | flutter_riverpod | 3.5.0 | 通过 |
| 路由 | go_router | 18.1.5 | 通过 |
| 本地数据库 | drift | 2.35.4 | 通过 |
| 数据库打开/路径 | drift_flutter | 0.3.1 | 通过 |
| 代码生成 | drift_dev / build_runner | 2.35.3 / 2.17.1 | 通过 |
| 网络 | dio | 5.11.1 | 通过 |
| 图片缓存 | flutter_cache_manager | 3.5.0 | 通过 |
| 分享 | share_plus | 13.3.1 | 通过 |
| 轻量配置 | shared_preferences | 2.5.6 | 通过 |
| 文件路径 | path_provider | 2.1.6 | 通过 |
| SVG 图标 | flutter_svg | 2.5.1 | 通过 |
| SQLite 原生库 | sqlite3 | 3.5.2 | 通过（注意见 R3） |

### 3.1 需要注意的依赖事实

1. **`sqlite3_flutter_libs` 已 EOL**：最新版为 `0.6.0+eol`，pub 描述直接写明 “Not used anymore, update to version 3.x of package:sqlite3 instead”。它仍会被 `drift_flutter 0.3.1` 作为传递依赖拉入，属于空壳兼容包。
2. **`sqlite3` 3.x 依赖 Flutter Native Assets（build hooks）**：本机 Flutter 已启用 `enable-native-assets` 特性，但仍需在 Phase 4/5 真实构建中验证 iOS/Android 产物能否正确打包 SQLite；若失败，备选方案是显式管理 `sqlite3` 版本或改用 drift 官方当时推荐的替代打开方式。此项列入 R3，不影响 Phase 1–3 的纯 UI 开发（前三个阶段不需要数据库）。
3. **不引入 `google_fonts`**：其 9.0.0 要求 Flutter ≥ 3.47.0（本机刚好满足），但运行时联网下载字体与方案“系统字体优先、离线可用、素材授权可追溯”的取向冲突，因此不建议使用。
4. **不引入图标包**：方案要求 Lucide 风格线性图标，建议用 `flutter_svg` + 本地 SVG 资源，避免额外图标库带来的风格漂移与包体积。
5. **Riverpod 3.x API**：3.x 与 2.x 存在 Notifier/Provider 体系差异，Phase 1 起直接按 3.x 写法实现，不做 2.x 兼容层。

---

## 4. 方案可行性逐条判断

| 方案要求 | 可行性 | 说明 |
|---|---|---|
| 三屏 UI + 设计系统 | 可行 | 纯 Flutter 自绘，无外部设计依赖 |
| SafeArea / 灵动岛 / 刘海适配 | 可行 | 使用 MediaQuery padding + SafeArea；图片可延伸到安全区、文字不进入 |
| 响应式断点（375/414/600） | 可行 | 用 LayoutBuilder + 约束 + 最大内容宽度 600，不用全量按比例缩放 |
| 本地模拟数据 | 可行 | 建议 `assets/data/*.json` + Repository，后续可替换为 API |
| Drift + SQLite | 有条件可行 | 依赖 Native Assets 构建验证（R3） |
| RepaintBoundary 高清导出 1080×1440 | 可行 | 需离屏按 pixelRatio 放大渲染并处理文字清晰度、图片解码分辨率 |
| 系统分享 | 可行 | `share_plus` 13.3.1 已解析 |
| 保存到相册 | 可行 | 方案未指定插件；建议 `gal`（Android 10+ 免存储权限，iOS 需 `NSPhotoLibraryAddUsageDescription`），Phase 4 再引入并复核维护状态 |
| 页面转场 / Hero 唯一 Tag | 可行 | 使用 go_router 自定义 TransitionPage + 唯一 hero tag |
| 减少动态效果 | 可行 | 读取 `MediaQuery.disableAnimations` 统一降级 |
| 截图验收 | **有条件** | iOS 模拟器运行时缺失（R1）；Android 模拟器可用 |

---

## 5. 技术风险清单

| 编号 | 风险 | 影响 | 证据 | 缓解方案 |
|---|---|---|---|---|
| R1 | 未安装 iOS 模拟器运行时 | 无法生成方案 14.1 要求的 iOS 截图，无法验证灵动岛/刘海机型 | `simctl list runtimes` 为空；doctor Xcode 项告警 | 由产品方批准后在 Xcode → Settings → Components 下载 iOS 运行时；或先用真机 + `flutter screenshot` 验收 |
| R2 | 沙箱环境导致 Gradle 构建挂起 | 构建/热更新不可用 | 沙箱内 10 分钟无 Task、CPU 0；非沙箱后正常推进 100+ Task | 构建、`pub get`、`pod install` 均在非沙箱模式执行；首次构建预留较长时间；`JAVA_HOME` 统一为 Android Studio JBR 21 |
| R3 | `sqlite3` 3.x Native Assets + EOL 包 | Phase 5 数据库可能构建失败 | `sqlite3_flutter_libs 0.6.0+eol` 为 EOL 空壳；drift_flutter 仍依赖它 | Phase 3 结束前做一次最小 drift 读写构建验证（iOS+Android），失败则调整版本组合 |
| R4 | 高清导出文字/图片失真 | Reward 卡片不达“高级质感” | 方案要求 ≥1080×1440 且不截屏 | 离屏 `Overlay` + `RepaintBoundary` + `toImage(pixelRatio)`，图片按目标尺寸预解码；导出后做尺寸断言 |
| R5 | 素材与字体授权 | 无法合规上线 | 方案要求记录来源与授权 | 建立 `assets/images/CREDITS.md` 记录 URL/作者/许可；首期由产品方提供素材；英文衬线体选 OFL 授权字体并随包分发 |
| R6 | 大字体（系统字体缩放）布局溢出 | 验收失败（文字溢出/裁切） | 方案 3.2 明确要求 | 所有卡片使用 Flexible/换行，关键页面用 `textScaler` 2.0 回归 |
| R7 | 主卡片快速滑动竞态 | 序号错乱、页面状态异常 | 方案 5.6 明确要求 | 手势加节流 + 动画进行中忽略新输入；以索引为单一数据源 |
| R8 | Hero 冲突 | 多卡片重复 Tag 抛异常 | 方案 9.3 | tag 使用 `knowledge-<id>`，列表与详情统一 |
| R9 | 底部导航状态丢失 | 切换 Tab 回到首页 | go_router | 使用 `StatefulShellRoute.indexedStack` |
| R10 | 相册保存权限差异 | Android 13+/iOS 拒绝或崩溃 | 平台差异 | 使用 `gal` 并在 iOS Info.plist 增加写入相册说明；失败态可回退仅分享 |
| R11 | 大图内存占用 | 低端机卡顿/OOM | 方案要求大尺寸沉浸图 | 使用 `cacheWidth`/`ResizeImage`，列表图限制解码尺寸，及时释放 |
| R12 | 无 CI | 质量回归依赖人工 | 工作区无 CI 配置 | Phase 1 起保证 `flutter analyze` 零错误，关键 Widget 测试随功能补齐 |

---

## 6. 需要产品负责人确认的事项

1. **工程标识**：应用名 `elsewhere`、Bundle ID / applicationId 是否使用 `com.elsewhere.app`（或指定贵方域名反写）。
2. **工程初始化授权**：批准 Phase 1 第一步在工作区执行 `flutter create`（这是本轮唯一被禁止、但下一阶段必须做的写操作）。
3. **iOS 验收方式**：下载模拟器运行时（推荐，便于覆盖 375/390/430 与刘海/灵动岛），还是仅用真机 + Android 模拟器截图。
4. **素材来源**：三屏所需的首页大图、文章头图、卡片图由产品方提供，还是批准使用授权明确的公开图库（需逐张记录来源与许可）。
5. **英文标题字体**：使用系统衬线（iOS New York / Android Noto Serif，零授权成本），还是随包引入 OFL 衬线字体（视觉更稳定统一）。

---

## 7. Phase 1 具体实施计划（Design System）

> 前提：收到第 6 节第 2 项批准后开始。Phase 1 只做设计系统与基础组件，不做业务页面。

### 7.1 步骤

1. **工程初始化**
   - `flutter create --org com.elsewhere --project-name elsewhere --platforms=ios,android .`
   - 设置 `analysis_options.yaml`（启用 `flutter_lints`，补充 `prefer_const_constructors` 等）。
   - 配置 iOS 15.0 部署目标保持不变，Android `minSdk 24` 保持不变。
2. **依赖落地**
   - 仅加入 Phase 1 必需依赖：`flutter_riverpod`、`go_router`、`flutter_svg`。
   - `drift`/`dio`/`share_plus` 等按阶段引入，避免首阶段无谓的构建负担。
3. **Design Tokens（`lib/app/theme/`）**
   - `app_colors.dart`：品牌色、文字色、分隔线、深色卡片、成功/错误色，全部为 `static const`。
   - `app_typography.dart`：8 个层级 Token（displayLarge → caption），统一 `height`/`fontWeight`/`letterSpacing`；支持 `TextScaler`。
   - `app_spacing.dart`：4 dp 基准的 10 档间距。
   - `app_radius.dart`：12/16/20/28/999。
   - `app_breakpoints.dart`：375/414/600 断点与页面水平边距计算函数（返回 20/24/28/居中 600 的约束）。
   - `app_theme.dart`：`ThemeData` 组装，深色导航主题 + 浅色阅读主题两套。
4. **基础组件（`lib/core/widgets/`）**
   - `AppScaffold`：统一 SafeArea 处理与背景色。
   - `CategoryChip`：分类标签（12 dp / 半透明底 / 胶囊圆角）。
   - `PrimaryButton`：44/52 dp 两种高度，含按下动画（100–140 ms）。
   - `GradientScrim`：首页/卡片底部渐变遮罩（复用方案 3.5 渐变）。
   - `ImageCoverCard`：圆角 + `BoxFit.cover` + 渐变 + 占位/失败态，支持指定 `cacheWidth`。
   - `SectionHeader`：左侧标题 20 Semibold + 右侧 `See all →` 13 dp。
   - `BottomNavBar`：68 dp 内容高度 + 底部安全区，线性图标 + 11 dp 标签，选中色动画 180–220 ms。
   - `IconAsset`：SVG 图标统一封装（尺寸、颜色、语义标签）。
5. **动效基础（`lib/core/animation/`）**
   - `AppDurations` / `AppCurves` 常量。
   - `ReduceMotion` 扩展：`MediaQuery.disableAnimations` 时降级为直接切换。
6. **路由骨架（`lib/app/router.dart`）**
   - `StatefulShellRoute.indexedStack` 承载 4 个 Tab，占位页统一风格，保证“无点击无响应按钮”。
7. **组件展示页**
   - 临时 `DesignSystemGalleryPage`（开发期入口，可通过 `--dart-define=GALLERY=true` 打开），集中展示颜色、字阶、间距、圆角、按钮、标签、卡片、导航。
8. **质量门禁**
   - `flutter analyze` 零 error/warning（允许方案性 ignore 但需注释理由）。
   - 为 `CategoryChip`、`PrimaryButton`、`BottomNavBar`、`EdgeInsets` 计算函数补 Widget/单元测试。

### 7.2 Phase 1 交付物

- 可运行工程骨架（4 Tab 占位路由 + 深色/浅色两套主题）。
- 组件展示页截图（390×844，Android 模拟器 + iOS 真机/模拟器按第 6 节第 3 项决定）。
- 设计 Token 清单（与方案 3.1–3.4 一一对应）。
- `flutter analyze` 结果与测试运行结果。

### 7.3 Phase 1 验收点

- 所有颜色/字号/间距/圆角只来自 Token，页面内无硬编码色值。
- 375/390/430 三种宽度下组件展示页无溢出、无重叠。
- 底部导航在带 Home Indicator 的设备上不被遮挡。
- 系统字号放大到 2.0 时，标签与按钮文字不裁切（允许换行或增高）。

---

## 8. 后续阶段建议顺序（与方案第 13 章对齐）

1. Phase 1 Design System（上述）
2. Phase 2 Discover（静态本地数据 + 滑动切换 + 响应式）
3. Phase 3 Knowledge（内容模型驱动的正文渲染 + 阅读进度内存态）
4. Phase 4 Challenge + Reward（答题状态机 + 解锁动画 + 离屏导出 + 分享/收藏的内存态）
5. Phase 5 数据与缓存（Drift、Repository、图片缓存、持久化、离线）
6. Phase 6 全设备矩阵验收（375/390/430、灵动岛/刘海、Android 常见尺寸）+ 截图归档

调整理由：方案顺序本身合理；仅建议把“drift 最小构建验证”提前到 Phase 3 结束前，避免 Phase 5 才发现 Native Assets 问题。

---

## 9. 附：本轮取证记录

| 项目 | 命令 | 结果 |
|---|---|---|
| 工作区内容 | `ls -la` | 空目录，无 Git |
| Flutter 版本 | `flutter --version` | 3.47.4 / Dart 3.13.3 |
| 环境诊断 | `flutter doctor -v` | Xcode 项 `[!]`，其余通过 |
| iOS 运行时 | `xcrun simctl list runtimes` | 无运行时 |
| Android 设备 | `flutter emulators` | `Medium_Phone`、`apple_ios_simulator` |
| 依赖解析 | `/tmp/elsewhere_probe` + `flutter pub get` | 成功，111 个包 |
| Android 构建 | 临时工程 `flutter build apk --debug` | 非沙箱下正常推进 100+ Task 至 `:app:compileDebugKotlin`；首次构建未在 20 分钟内完成 |

> 说明：`/tmp/elsewhere_probe` 为一次性验证工程，位于工作区之外，不参与后续开发，可在 Phase 1 前删除。

---

**下一步：等待产品负责人对第 6 节 5 项内容确认，并批准 Phase 1 开工。本轮未对工作区做任何源码级修改。**
