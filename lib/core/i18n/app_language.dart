import 'package:flutter/widgets.dart';

/// App 支持的界面语言。
/// 依据「一带一路」沿线主要区域选择：东亚、中亚/东欧、西亚/北非、
/// 东南亚、南亚，以及西班牙语、法语、葡萄牙语等广泛使用的外语。
enum AppLanguage {
  english('en', 'English'),
  chinese('zh', '简体中文'),
  russian('ru', 'Русский'),
  arabic('ar', 'العربية'),
  spanish('es', 'Español'),
  french('fr', 'Français'),
  indonesian('id', 'Bahasa Indonesia'),
  turkish('tr', 'Türkçe'),
  portuguese('pt', 'Português'),
  thai('th', 'ไทย'),
  vietnamese('vi', 'Tiếng Việt'),
  hindi('hi', 'हिन्दी');

  const AppLanguage(this.code, this.nativeName);

  /// ISO 语言代码。
  final String code;

  /// 该语言自己的写法，用于语言选择列表。
  final String nativeName;

  Locale get locale => Locale(code);

  bool get isRtl => this == AppLanguage.arabic;

  static bool isSupported(String code) =>
      AppLanguage.values.any((l) => l.code == code);

  static AppLanguage fromCode(String? code) => AppLanguage.values.firstWhere(
        (l) => l.code == code,
        orElse: () => AppLanguage.english,
      );

  static AppLanguage fromLocale(Locale locale) => fromCode(locale.languageCode);
}
