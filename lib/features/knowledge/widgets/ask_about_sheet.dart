import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../core/services/ai_client.dart';
import '../../../data/models/knowledge.dart';
import '../../../data/repositories/ai_settings_repository.dart';

/// 「Ask About This」：一个真实调用 OpenAI 兼容接口的一问一答面板。
/// 未配置 API Key 时不伪造回答，只提示去设置。
class AskAboutSheet extends ConsumerStatefulWidget {
  final Knowledge knowledge;
  const AskAboutSheet({super.key, required this.knowledge});

  static Future<void> show(BuildContext context, Knowledge knowledge) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AskAboutSheet(knowledge: knowledge),
    );
  }

  @override
  ConsumerState<AskAboutSheet> createState() => _AskAboutSheetState();
}

class _AskAboutSheetState extends ConsumerState<AskAboutSheet> {
  final _controller = TextEditingController();
  String? _answer;
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final settings = ref.watch(aiSettingsProvider).value;
    final ready = settings?.isReady ?? false;
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    final safe = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 16 + bottom + safe),
      decoration: const BoxDecoration(
        color: AppColors.deepOcean,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: AppColors.iceBlue, size: 20),
              const SizedBox(width: 8),
              Text(
                s.askAboutThis,
                style: AppTypography.titleLarge(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            widget.knowledge.title,
            style: AppTypography.caption(color: AppColors.textMutedOnDark),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          if (!ready) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.slateBlue.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(AppRadius.medium),
              ),
              child: Text(
                s.askNotConfigured,
                style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.deepOcean,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  context.push('/ai-settings');
                },
                child: Text(s.openAiSettings),
              ),
            ),
          ] else ...[
            if (_answer != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.slateBlue.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Text(
                  _answer!,
                  style: AppTypography.bodyMedium(color: Colors.white)
                      .copyWith(height: 1.6),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (_error != null) ...[
              Text(
                _error!,
                style: AppTypography.bodyMedium(color: AppColors.error),
              ),
              const SizedBox(height: 12),
            ],
            TextField(
              controller: _controller,
              minLines: 1,
              maxLines: 3,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              decoration: InputDecoration(
                hintText: s.askHint,
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.08),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    s.answeredBy(settings!.model),
                    style: AppTypography.caption(color: AppColors.textMutedOnDark),
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.deepOcean,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                    onPressed: _loading ? null : _send,
                    child: _loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(s.ask),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _send() async {
    final settings = ref.read(aiSettingsProvider).value;
    if (settings == null || !settings.isReady) return;
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final client = AiClient(settings);
    try {
      final answer = await client.ask(
        '文章标题：${widget.knowledge.title}\n'
        '文章摘要：${widget.knowledge.subtitle}\n'
        '文章要点：${widget.knowledge.didYouKnow}\n\n'
        '读者的问题：$q',
      );
      if (!mounted) return;
      setState(() => _answer = answer);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _error = e.message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '$e');
    } finally {
      client.dispose();
      if (mounted) setState(() => _loading = false);
    }
  }
}
