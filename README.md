# ELSEWHERE

跨领域知识探索 App：每天滑到一个陌生领域，读完一篇长文，用三道小题确认自己真的看懂了，然后解锁一张可以收藏、可以分享的 3:4 发现卡片。

界面面向海外用户，支持 12 种语言（含阿拉伯语 RTL）；文章内容目前为英文。

## 界面预览

<table>
<tr>
<td width="33%" align="center"><img src="screenshots/ios_01_home.jpg" width="100%" alt="iOS 首页" /></td>
<td width="33%" align="center"><img src="screenshots/ios_02_article.jpg" width="100%" alt="iOS 文章页" /></td>
<td width="33%" align="center"><img src="screenshots/ios_03_ask.jpg" width="100%" alt="iOS Ask About This" /></td>
</tr>
<tr><td colspan="3" align="center"><em>iOS：发现首页 · 文章阅读 · 就文章提问</em></td></tr>
</table>

<table>
<tr>
<td width="33%" align="center"><img src="screenshots/ios_04_reward.jpg" width="100%" alt="iOS 解锁奖励" /></td>
<td width="33%" align="center"><img src="screenshots/ios_05_collection.jpg" width="100%" alt="iOS 收藏" /></td>
<td width="33%" align="center"><img src="screenshots/ios_06_language.jpg" width="100%" alt="iOS 语言选择" /></td>
</tr>
<tr><td colspan="3" align="center"><em>iOS：解锁卡片 · 收藏 · 12 种界面语言</em></td></tr>
</table>

<table>
<tr>
<td width="33%" align="center"><img src="screenshots/android_01_home.png" width="100%" alt="Android 首页" /></td>
<td width="33%" align="center"><img src="screenshots/android_02_article.png" width="100%" alt="Android 文章页" /></td>
<td width="33%" align="center"><img src="screenshots/android_03_collection.png" width="100%" alt="Android 收藏" /></td>
</tr>
<tr><td colspan="3" align="center"><em>Android：发现首页 · 文章阅读 · 收藏</em></td></tr>
</table>

<table>
<tr>
<td width="33%" align="center"><img src="screenshots/android_04_reward.png" width="100%" alt="Android 解锁奖励" /></td>
<td width="33%" align="center"><img src="screenshots/android_05_language.png" width="100%" alt="Android 语言选择" /></td>
<td width="33%" align="center"><img src="screenshots/android_06_ai_settings.png" width="100%" alt="Android AI 设置" /></td>
</tr>
<tr><td colspan="3" align="center"><em>Android：解锁卡片 · 语言选择 · AI 接口设置</em></td></tr>
</table>

## 下载安装

- **Android**：从 [Releases](https://github.com/andyyang0907/flutter-final-20251910076-yangyuanjiang/releases/latest) 下载 `elsewhere.apk` 安装。
- **iOS**：没有 App Store 开发者账号，暂未上架；可以克隆仓库后用 Xcode 自行构建安装。

<table>
<tr><td width="25%" align="center"><img src="screenshots/download_qr.png" width="100%" alt="Android 版下载二维码" /></td></tr>
</table>

扫码后若微信拦截下载，请点右上角菜单 →「在浏览器打开」，浏览器下载后点击安装（需允许安装未知来源应用）。

Android APK 使用 Flutter 默认测试签名，仅用于体验，不适合上架或长期分发。

## 功能

- **发现**：主视觉卡片轮播 + 向下信息流，24 篇内容在一次会话内不重复；下拉刷新重新洗牌。
- **阅读**：每篇 3–4 节、约 2–5 分钟，显示阅读时长。
- **挑战**：每篇 3 道选择题，选错会立刻标出正确答案。
- **奖励**：完成挑战解锁 3:4 收藏卡片，可保存为 PNG 分享，也可收进收藏。
- **收藏**：本地持久化，重开 App 仍在。
- **多语言**：英文、简体中文、Русский、العربية、Español、Français、Bahasa Indonesia、Türkçe、Português、ไทย、Tiếng Việt、हिन्दी；首次启动跟随系统语言，可随时切换；阿拉伯语自动 RTL。
- **Ask About This**：填写自己的 OpenAI 兼容接口（Base URL / API Key / Model ID）后，可以就当前文章提问；密钥只保存在本机。

## 多语言

| 语言 | 代码 | 备注 |
|:--|:--|:--|
| English | `en` | 默认回退语言 |
| 简体中文 | `zh` | |
| Русский | `ru` | |
| العربية | `ar` | RTL 布局 |
| Español | `es` | |
| Français | `fr` | |
| Bahasa Indonesia | `id` | |
| Türkçe | `tr` | |
| Português | `pt` | |
| ไทย | `th` | |
| Tiếng Việt | `vi` | |
| हिन्दी | `hi` | |

界面文案全部走 `lib/core/i18n/`；文章正文目前保留英文。

## 它演示了什么

| 层 | 在哪 | 做什么 |
|:--|:--|:--|
| 页面 | `lib/features/` | Discover / 阅读 / Challenge / Reward / Collection / Profile |
| 状态 | `lib/data/repositories/`（Riverpod） | 收藏、挑战完成状态、AI 设置、界面语言 |
| 内容 | `lib/data/datasources/` | 24 篇本地知识文章 + 题目 |
| 路由 | `lib/app/router.dart` | go_router，详情页使用 Cupertino 转场，支持右滑返回 |
| 本地存储 | `shared_preferences` | 收藏、已读挑战、语言、AI 配置 |
| 分享 | `share_plus` + `RepaintBoundary` | 把收藏卡片离屏渲染成 PNG 后分享 |
| 设计 | `lib/app/theme/` | 颜色、字号、间距、圆角 Token |

## 开发

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d <device-id>
```

构建安装包：

```bash
# Android
flutter build apk --release
# 产物：build/app/outputs/flutter-apk/app-release.apk

# iOS（需要自己的开发者签名）
flutter build ios --release
```

## 目录结构

```
lib/
├── main.dart                     入口：加载语言偏好，注入 ProviderScope
├── app/
│   ├── router.dart               路由
│   ├── app.dart                  底部导航 Scaffold
│   └── theme/                    设计 Token
├── core/
│   ├── i18n/                     语言枚举、文案表、语言状态
│   ├── config/                   AI 默认配置
│   └── services/                 OpenAI 兼容客户端
├── data/
│   ├── models/knowledge.dart     文章 / 题目 / 领域模型
│   ├── datasources/              24 篇本地内容
│   └── repositories/             收藏、AI 设置
└── features/
    ├── discover/                 发现首页
    ├── knowledge/                阅读页 + Ask About This
    ├── challenge/                三道选择题
    ├── reward/                   解锁动画 + 卡片 + 分享
    ├── collection/               收藏网格 + 卡片详情
    └── profile/                  个人面板、AI 设置
```

## 隐私

- 没有账号体系，收藏和阅读进度只存在本机。
- AI 的 Base URL / API Key / Model ID 只保存在本机 `shared_preferences`，不会上传到任何服务器；分享 App 时密钥栏为空。
- 文章配图来自 Unsplash 与 Wikimedia Commons，按原站许可使用。

## License

[MIT License](LICENSE)
