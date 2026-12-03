import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// AI 接口配置。
///
/// 参照 ai_studio 的做法：
/// - Base URL 与模型 ID 出厂预填，可修改；
/// - API Key **不内置任何密钥**，由使用者在设置页自己填写；
/// - 全部保存在本机 SharedPreferences，不上传。
@immutable
class AiSettings {
  const AiSettings({
    this.baseUrl = kDefaultBaseUrl,
    this.apiKey = '',
    this.model = kDefaultModel,
  });

  static const String kDefaultBaseUrl = 'https://apinexus.pro/v1';
  static const String kDefaultModel = 'gemini-3.5-flash';

  static const String baseUrlKey = 'elsewhere.ai.base_url';
  static const String apiKeyKey = 'elsewhere.ai.api_key';
  static const String modelKey = 'elsewhere.ai.model';

  final String baseUrl;
  final String apiKey;
  final String model;

  bool get isReady => baseUrl.trim().isNotEmpty && apiKey.trim().isNotEmpty;

  /// OpenAI 兼容的 chat/completions 地址。带不带 /v1 都能正确拼接。
  String get chatEndpoint {
    final root = _siteRoot(baseUrl);
    final withV1 = root.endsWith('/v1') ? root : '$root/v1';
    return '$withV1/chat/completions';
  }

  static String _siteRoot(String raw) {
    var s = raw.trim();
    s = s.replaceFirst(RegExp(r'/+$'), '');
    if (s.endsWith('/v1')) s = s.substring(0, s.length - 3);
    return s.replaceFirst(RegExp(r'/+$'), '');
  }

  AiSettings copyWith({String? baseUrl, String? apiKey, String? model}) {
    return AiSettings(
      baseUrl: baseUrl ?? this.baseUrl,
      apiKey: apiKey ?? this.apiKey,
      model: model ?? this.model,
    );
  }

  static Future<AiSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    const d = AiSettings();
    return AiSettings(
      baseUrl: prefs.getString(baseUrlKey) ?? d.baseUrl,
      apiKey: prefs.getString(apiKeyKey) ?? '',
      model: prefs.getString(modelKey) ?? d.model,
    );
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(baseUrlKey, baseUrl.trim());
    await prefs.setString(apiKeyKey, apiKey.trim());
    await prefs.setString(modelKey, model.trim());
  }
}
