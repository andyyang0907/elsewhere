import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../data/repositories/knowledge_repository.dart';
import '../../../data/repositories/collection_repository.dart';
import '../../../data/models/knowledge.dart';
import '../widgets/ask_about_sheet.dart';

/// Knowledge 阅读页：Mist White 浅色背景 + Hero Image + Did You Know + 正文 + Challenge 入口。
class KnowledgePage extends ConsumerWidget {
  final String knowledgeId;

  const KnowledgePage({super.key, required this.knowledgeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final knowledge = ref.watch(knowledgeListProvider).firstWhere(
          (k) => k.id == knowledgeId,
          orElse: () => throw StateError('Unknown knowledge: $knowledgeId'),
        );
    final completed = ref
            .watch(completedChallengesProvider)
            .value
            ?.contains(knowledgeId) ??
        false;
    final collected = (ref.watch(collectionProvider).value ?? const [])
        .any((e) => e.knowledgeId == knowledgeId);
    return _KnowledgeScaffold(
      knowledge: knowledge,
      challengeCompleted: completed,
      collected: collected,
    );
  }
}

class _KnowledgeScaffold extends StatelessWidget {
  final Knowledge knowledge;
  final bool challengeCompleted;
  final bool collected;
  const _KnowledgeScaffold({
    required this.knowledge,
    required this.challengeCompleted,
    required this.collected,
  });

  @override
  Widget build(BuildContext context) {
    final hPadding = context.hPadding;
    final bottomSafe = MediaQuery.of(context).padding.bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.mistWhite,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.mistWhite,
        body: Stack(
          children: [
            SafeArea(
              bottom: false,
              top: false,
              child: ListView(
                padding: EdgeInsets.only(top: 56), // 顶部导航高度
                children: [
                  _HeroImage(knowledge: knowledge),
                  SizedBox(height: AppSpacing.xl),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    child: _TitleBlock(knowledge: knowledge),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    child: _DidYouKnowCard(fact: knowledge.didYouKnow),
                  ),
                  SizedBox(height: AppSpacing.md),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    child: _AskAboutEntry(knowledge: knowledge),
                  ),
                  SizedBox(height: AppSpacing.xxl),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    child: _ArticleBody(knowledge: knowledge),
                  ),
                  // 底部 Challenge 按钮预留空间
                  SizedBox(height: 120 + bottomSafe),
                ],
              ),
            ),
            _TopNavBar(knowledge: knowledge, hPadding: hPadding),
            _ChallengeButton(
              knowledgeId: knowledge.id,
              hPadding: hPadding,
              bottomSafe: bottomSafe,
              challengeCompleted: challengeCompleted,
              collected: collected,
            ),
          ],
        ),
      ),
    );
  }
}

// ── 顶部导航 ────────────────────────────────────────────────────────────

class _TopNavBar extends StatelessWidget {
  final Knowledge knowledge;
  final double hPadding;
  const _TopNavBar({required this.knowledge, required this.hPadding});

  @override
  Widget build(BuildContext context) {
    final topSafe = MediaQuery.of(context).padding.top;
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 56 + topSafe,
        padding: EdgeInsets.only(top: topSafe, left: hPadding, right: hPadding),
        color: AppColors.mistWhite,
        child: Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.pop(),
              child: const SizedBox(
                width: 44,
                height: 44,
                child: Icon(Icons.arrow_back_ios_new_rounded,
                    color: AppColors.textPrimary, size: 20),
              ),
            ),
            Expanded(
              child: Text(
                knowledge.domain.label,
                textAlign: TextAlign.center,
                style: AppTypography.labelMedium(
                        color: AppColors.textSecondary)
                    .copyWith(letterSpacing: 2),
              ),
            ),
            const SizedBox(width: 44),
          ],
        ),
      ),
    );
  }
}

// ── Hero Image ──────────────────────────────────────────────────────────

class _HeroImage extends StatelessWidget {
  final Knowledge knowledge;
  const _HeroImage({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 320,
      child: Image.network(
        knowledge.heroImageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: AppColors.slateBlue,
          child: const Icon(Icons.image, color: Colors.white24, size: 80),
        ),
      ),
    );
  }
}

// ── 标题 ──────────────────────────────────────────────────────────────

class _TitleBlock extends StatelessWidget {
  final Knowledge knowledge;
  const _TitleBlock({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${knowledge.domain.label} · ${AppStrings.of(context).minRead(knowledge.readingMinutes)} 001',
          style: AppTypography.labelMedium(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        Text(
          knowledge.title,
          style: AppTypography.headlineLarge(color: AppColors.deepOcean),
        ),
        const SizedBox(height: 12),
        Text(
          knowledge.subtitle,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF536174),
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

// ── Did You Know ──────────────────────────────────────────────────────

class _DidYouKnowCard extends StatelessWidget {
  final String fact;
  const _DidYouKnowCard({required this.fact});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.didYouKnow,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.lightbulb_rounded,
                color: AppColors.deepOcean, size: 24),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.of(context).didYouKnow,
                  style: AppTypography.bodyMedium(
                          color: AppColors.deepOcean)
                      .copyWith(
                          fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  fact,
                  style: AppTypography.bodyMedium(
                      color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Ask About This 入口 ────────────────────────────────────────────────

class _AskAboutEntry extends StatelessWidget {
  final Knowledge knowledge;
  const _AskAboutEntry({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        onTap: () => AskAboutSheet.show(context, knowledge),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.medium),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome,
                  color: AppColors.deepOcean, size: 18),
              const SizedBox(width: 8),
              Text(
                AppStrings.of(context).askAboutThis,
                style: AppTypography.bodyMedium(color: AppColors.deepOcean)
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_rounded,
                  color: AppColors.textSecondary, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

// ── 正文 ──────────────────────────────────────────────────────────────

class _ArticleBody extends StatelessWidget {
  final Knowledge knowledge;
  const _ArticleBody({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var s = 0; s < knowledge.body.length; s++) ...[
          if (s > 0) const SizedBox(height: AppSpacing.xxl),
          if (knowledge.body[s].heading != null) ...[
            Text(
              knowledge.body[s].heading!,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.deepOcean,
                height: 1.25,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          for (var i = 0; i < knowledge.body[s].paragraphs.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.lg),
            Text(
              knowledge.body[s].paragraphs[i],
              style: AppTypography.bodyLarge(color: AppColors.textPrimary),
            ),
          ],
        ],
      ],
    );
  }
}

// ── 底部 Challenge 按钮 ───────────────────────────────────────────────

class _ChallengeButton extends StatelessWidget {
  final String knowledgeId;
  final double hPadding;
  final double bottomSafe;
  final bool challengeCompleted;
  final bool collected;

  const _ChallengeButton({
    required this.knowledgeId,
    required this.hPadding,
    required this.bottomSafe,
    required this.challengeCompleted,
    required this.collected,
  });

  String _label(BuildContext context) {
    final s = AppStrings.of(context);
    if (challengeCompleted && collected) return s.openCard;
    if (challengeCompleted) return s.seeReward;
    return s.testDiscovery;
  }

  void _onTap(BuildContext context) {
    if (challengeCompleted && collected) {
      context.push('/card/$knowledgeId');
    } else if (challengeCompleted) {
      context.push('/reward/$knowledgeId');
    } else {
      context.push('/challenge/$knowledgeId');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: hPadding,
      right: hPadding,
      bottom: 12 + bottomSafe,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: () => _onTap(context),
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.deepOcean,
              borderRadius: BorderRadius.circular(26),
            ),
            alignment: Alignment.center,
            child: Text(
              _label(context),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
