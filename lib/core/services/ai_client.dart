import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/ai_settings.dart';

/// 接口调用失败时抛出，[message] 是给用户看的一句话。
class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// OpenAI 兼容 /v1/chat/completions 的最小客户端。
///
/// ELSEWHERE 目前只用「Ask About This」一问一答；
/// 后续做多轮、流式或图像输出时，可以在这个类上继续扩展。
class AiClient {
  AiClient(this.settings, {http.Client? client})
      : _client = client ?? http.Client();

  final AiSettings settings;
  final http.Client _client;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${settings.apiKey}',
      };

  /// 发一段对话，返回第一段文字回答。
  Future<String> ask(
    String prompt, {
    Duration timeout = const Duration(seconds: 90),
    String systemPrompt = 'You are a concise, curious guide. Answer in Chinese '
        'unless the user writes in another language. Keep it under 120 words.',
  }) async {
    if (!settings.isReady) {
      throw ApiException('还没有配置 API Key，请到 AI Settings 里填写。');
    }
    final body = {
      'model': settings.model,
      'messages': [
        {'role': 'system', 'content': systemPrompt},
        {
          'role': 'user',
          'content': [
            {'type': 'text', 'text': prompt},
          ],
        },
      ],
    };
    final response = await _client
        .post(
          Uri.parse(settings.chatEndpoint),
          headers: _headers,
          body: jsonEncode(body),
        )
        .timeout(timeout);

    final data = _decodeBody(response);
    if (response.statusCode != 200) {
      throw ApiException(_describeError(response.statusCode, data));
    }
    final text = _firstText(data);
    if (text.isEmpty) {
      throw ApiException('模型没有返回文字，换个模型试试。');
    }
    return text;
  }

  static Map<String, dynamic> _decodeBody(http.Response response) {
    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is Map<String, dynamic>) return decoded;
    } on FormatException {
      // 落到空 Map，交给状态码判断。
    }
    return {};
  }

  static String _firstText(Map<String, dynamic> data) {
    final choices = data['choices'];
    if (choices is! List || choices.isEmpty) return '';
    final message = (choices.first as Map)['message'];
    if (message is! Map) return '';
    final content = message['content'];
    return content is String ? content : '';
  }

  static String _describeError(int status, Map<String, dynamic> data) {
    final detail = _errorDetail(data);
    switch (status) {
      case 401:
      case 403:
        return '密钥不对或没有权限（$status）。请到 AI Settings 检查 API Key。$detail';
      case 404:
        return '接口地址或模型 ID 不对（404）。请检查 Base URL 与模型 ID。$detail';
      case 429:
        return '请求太频繁或额度不足（429）。稍后再试，或检查账号额度。$detail';
      case 500:
      case 502:
      case 503:
        return '服务商暂时不可用（$status）。稍后再试。$detail';
      default:
        return '请求失败（$status）。$detail';
    }
  }

  static String _errorDetail(Map<String, dynamic> data) {
    final error = data['error'];
    if (error is Map && error['message'] is String) {
      final message = error['message'] as String;
      if (message.isNotEmpty) return ' ${_clip(message)}';
    }
    if (data['message'] is String && (data['message'] as String).isNotEmpty) {
      return ' ${_clip(data['message'] as String)}';
    }
    return '';
  }

  static String _clip(String text) {
    final flat = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return flat.length <= 160 ? flat : '${flat.substring(0, 160)}…';
  }

  void dispose() => _client.close();
}
