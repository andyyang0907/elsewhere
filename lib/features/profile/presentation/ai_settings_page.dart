import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/config/ai_settings.dart';
import '../../../core/i18n/app_strings.dart';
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
    final s = AppStrings.of(context);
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
        title: Text(s.aiServices, style: AppTypography.titleLarge(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            s.aiSectionApi,
            style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                .copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 8),
          Text(
            s.aiIntro,
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: 16),
          _field(
            controller: _baseUrl,
            label: s.baseUrl,
            hint: 'https://example.com/v1',
            helper: '',
            keyboard: TextInputType.url,
            onReset: () => _baseUrl.text = AiSettings.kDefaultBaseUrl,
          ),
          _field(
            controller: _apiKey,
            label: s.apiKey,
            hint: s.apiKey,
            helper: '',
            obscure: !_showKey,
            trailing: IconButton(
              tooltip: _showKey ? s.hideKey : s.showKey,
              icon: Icon(
                _showKey ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: AppColors.textMutedOnDark,
              ),
              onPressed: () => setState(() => _showKey = !_showKey),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            s.aiSectionModel,
            style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                .copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 8),
          Text(
            s.aiModelDesc,
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: 16),
          _field(
            controller: _model,
            label: s.modelId,
            hint: 'gemini-3.5-flash',
            helper: '',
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
                _saving ? s.saving : s.save,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            s.aiFooter,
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
      SnackBar(content: Text(AppStrings.of(context).saved)),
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
                      tooltip: AppStrings.of(context).resetDefault,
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
