import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/config/ai_settings.dart';
import '../../../data/repositories/ai_settings_repository.dart';

/// AI Settings：Base URL / API Key / Model ID，与 ai_studio 相同的留接口方式。
/// 密钥不内置，只存在本机。
class AiSettingsPage extends ConsumerStatefulWidget {
  const AiSettingsPage({super.key});

  @override
  ConsumerState<AiSettingsPage> createState() => _AiSettingsPageState();
}

class _AiSettingsPageState extends ConsumerState<AiSettingsPage> {
  final _baseUrl = TextEditingController();
  final _apiKey = TextEditingController();
  final _model = TextEditingController();
  bool _showKey = false;
  bool _initialized = false;
  bool _saving = false;

  @override
  void dispose() {
    _baseUrl.dispose();
    _apiKey.dispose();
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final asyncSettings = ref.watch(aiSettingsProvider);
    asyncSettings.whenData((s) {
      if (_initialized) return;
      _initialized = true;
      _baseUrl.text = s.baseUrl;
      _apiKey.text = s.apiKey;
      _model.text = s.model;
    });

    return Scaffold(
      backgroundColor: AppColors.deepOcean,
      appBar: AppBar(
        backgroundColor: AppColors.deepOcean,
        title: Text('AI Services', style: AppTypography.titleLarge(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            '接口',
            style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                .copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 8),
          Text(
            '地址和模型已经填好，只需要填上你自己的 API Key。'
            '密钥只保存在这台手机上，不会上传到任何地方。',
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: 16),
          _field(
            controller: _baseUrl,
            label: 'Base URL',
            hint: 'https://example.com/v1',
            helper: '接口基础地址：去哪里调用模型',
            keyboard: TextInputType.url,
            onReset: () => _baseUrl.text = AiSettings.kDefaultBaseUrl,
          ),
          _field(
            controller: _apiKey,
            label: 'API Key',
            hint: '填你的 API Key',
            helper: '身份凭证：调用模型时要带上的那串字符',
            obscure: !_showKey,
            trailing: IconButton(
              tooltip: _showKey ? '隐藏密钥' : '显示密钥',
              icon: Icon(
                _showKey ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: AppColors.textMutedOnDark,
              ),
              onPressed: () => setState(() => _showKey = !_showKey),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            '模型',
            style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                .copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 8),
          Text(
            'Ask About This 使用的模型 ID，需要支持对话。',
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: 16),
          _field(
            controller: _model,
            label: 'Model ID',
            hint: '例如 gemini-3.5-flash',
            helper: '决定用哪个模型回答问题',
            onReset: () => _model.text = AiSettings.kDefaultModel,
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            height: 52,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.deepOcean,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
              onPressed: _saving ? null : _save,
              child: Text(
                _saving ? '保存中…' : '保存',
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '把 App 发给别人时，密钥这一栏是空的，对方填自己的即可。',
            style: AppTypography.caption(color: AppColors.textMutedOnDark)
                .copyWith(fontSize: 13, height: 1.5),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final next = AiSettings(
      baseUrl: _baseUrl.text.trim(),
      apiKey: _apiKey.text.trim(),
      model: _model.text.trim(),
    );
    await ref.read(aiSettingsProvider.notifier).save(next);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已保存')),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    required String helper,
    bool obscure = false,
    TextInputType? keyboard,
    Widget? trailing,
    VoidCallback? onReset,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      decoration: BoxDecoration(
        color: AppColors.slateBlue.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(AppRadius.medium),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTypography.caption(color: AppColors.textMutedOnDark)),
          const SizedBox(height: 6),
          TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboard ?? TextInputType.text,
            autocorrect: keyboard != TextInputType.url,
            style: const TextStyle(fontSize: 15, color: Colors.white),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Colors.white38),
              helperText: helper,
              helperStyle: const TextStyle(fontSize: 11, color: Colors.white38),
              border: InputBorder.none,
              isDense: true,
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onReset != null)
                    IconButton(
                      tooltip: '恢复默认',
                      icon: const Icon(Icons.restore_rounded,
                          size: 18, color: AppColors.textMutedOnDark),
                      onPressed: onReset,
                    ),
                  if (trailing != null) trailing,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
