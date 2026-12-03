import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../data/models/knowledge.dart';
import '../../../data/repositories/collection_repository.dart';
import '../../../data/repositories/knowledge_repository.dart';

/// Challenge 挑战页：2–3 道选择题，点击选项 → 正确/错误反馈 → 完成进入 Reward。
class ChallengePage extends ConsumerStatefulWidget {
  final String knowledgeId;
  const ChallengePage({super.key, required this.knowledgeId});

  @override
  ConsumerState<ChallengePage> createState() => _ChallengePageState();
}

class _ChallengePageState extends ConsumerState<ChallengePage> {
  int _current = 0;
  int _selected = -1;
  bool _showFeedback = false;

  Knowledge get _knowledge =>
      ref.watch(knowledgeListProvider).firstWhere((k) => k.id == widget.knowledgeId);

  List<ChallengeQuestion> get _questions => _knowledge.challenges;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Scaffold(
      backgroundColor: AppColors.deepOcean,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.slateBlue.withValues(alpha: 0.5),
                    AppColors.deepOcean,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 12),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: const Icon(Icons.arrow_back_ios_new_rounded,
                            color: Colors.white, size: 20),
                      ),
                      const Spacer(),
                      Text(
                        '${_current + 1} / ${_questions.length}',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                // 进度条
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      backgroundColor: Colors.white12,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(AppColors.iceBlue),
                      value: (_current + (_showFeedback ? 1 : 0)) /
                          _questions.length,
                      minHeight: 3,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _knowledge.domain.label,
                        style: const TextStyle(
                          color: AppColors.iceBlue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _questions[_current].question,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 32),
                      for (var i = 0;
                          i < _questions[_current].options.length;
                          i++) ...[
                        _OptionTile(
                          text: _questions[_current].options[i],
                          selected: _selected == i,
                          correct: _showFeedback &&
                              i == _questions[_current].correctIndex,
                          wrong: _showFeedback &&
                              _selected == i &&
                              i != _questions[_current].correctIndex,
                          onTap: _showFeedback
                              ? null
                              : () => _select(i),
                        ),
                        if (i != _questions[_current].options.length - 1)
                          const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            _showFeedback && _selected != -1
                                ? Colors.white
                                : Colors.white24,
                        foregroundColor: AppColors.deepOcean,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                        elevation: 0,
                      ),
                      onPressed: _showFeedback && _selected != -1
                          ? _next
                          : null,
                      child: Text(
                        _isLast ? s.seeReward : s.next,
                        style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool get _isLast => _current == _questions.length - 1;

  void _select(int i) {
    setState(() {
      _selected = i;
      _showFeedback = true;
    });
  }

  Future<void> _next() async {
    if (_isLast) {
      // 标记挑战已完成，并让 Knowledge 页立刻知道「已测过」。
      await ref
          .read(collectionProvider.notifier)
          .markChallengeCompleted(widget.knowledgeId);
      ref.invalidate(completedChallengesProvider);
      if (!mounted) return;
      // 进入 Reward
      context.go('/reward/${widget.knowledgeId}');
      return;
    }
    setState(() {
      _current++;
      _selected = -1;
      _showFeedback = false;
    });
  }
}

class _OptionTile extends StatelessWidget {
  final String text;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback? onTap;

  const _OptionTile({
    required this.text,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = correct
        ? AppColors.success.withValues(alpha: 0.2)
        : wrong
            ? AppColors.error.withValues(alpha: 0.2)
            : selected
                ? Colors.white.withValues(alpha: 0.15)
                : Colors.white.withValues(alpha: 0.06);
    final border = correct
        ? AppColors.success
        : wrong
            ? AppColors.error
            : selected
                ? Colors.white70
                : Colors.transparent;
    final textColor = correct || wrong || selected ? Colors.white : Colors.white.withOpacity(0.87);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: border, width: 1.5),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    height: 1.45,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (correct)
                const Icon(Icons.check_circle,
                    color: AppColors.success, size: 22),
              if (wrong)
                const Icon(Icons.cancel, color: AppColors.error, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
