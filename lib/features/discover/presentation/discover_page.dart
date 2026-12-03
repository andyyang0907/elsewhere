import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../data/repositories/knowledge_repository.dart';
import '../../../data/models/knowledge.dart';

/// Discover 首页：深海蓝沉浸式背景 + 主视觉卡片 + More to Explore 横向列表。
class DiscoverPage extends ConsumerStatefulWidget {
  const DiscoverPage({super.key});

  @override
  ConsumerState<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends ConsumerState<DiscoverPage> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final knowledgeList = ref.watch(featuredProvider);
    final hPadding = context.hPadding;
    final topSafe = MediaQuery.of(context).padding.top;
    final bottomSafe = MediaQuery.of(context).padding.bottom + 64; // bottom nav

    return ColoredBox(
      color: AppColors.deepOcean,
      child: Stack(
        children: [
          // 背景径向渐变光晕（轻微）
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.1, -0.3),
                  radius: 1.1,
                  colors: [
                    AppColors.slateBlue.withValues(alpha: 0.35),
                    AppColors.deepOcean,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false, // 图片延伸到状态栏之下，文字在 SafeArea 内
            child: ListView(
              padding: EdgeInsets.only(
                top: topSafe,
                bottom: bottomSafe,
              ),
              children: [
                _Header(hPadding: hPadding),
                SizedBox(height: 28),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPadding),
                  child: const _Greeting(),
                ),
                SizedBox(height: 28),
                SizedBox(
                  height: 440, // 主卡片高度，配合 viewportFraction 约 4:5
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: knowledgeList.length,
                    onPageChanged: (i) {
                      setState(() => _currentIndex = i);
                    },
                    itemBuilder: (context, i) {
                      final knowledge = knowledgeList[i];
                      return _FeaturedCard(
                        knowledge: knowledge,
                        hPadding: hPadding,
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: hPadding),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'More to explore',
                        style: AppTypography.titleLarge(color: Colors.white),
                      ),
                      GestureDetector(
                        onTap: () => context.push('/explore'),
                        child: Text(
                          'See all →',
                          style: AppTypography.labelMedium(
                            color: AppColors.textMutedOnDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.md),
                SizedBox(
                  height: 180,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    scrollDirection: Axis.horizontal,
                    itemCount: knowledgeList.length,
                    separatorBuilder: (_, __) => SizedBox(width: AppSpacing.sm),
                    itemBuilder: (_, i) {
                      final knowledge = knowledgeList[i];
                      return _MoreCard(knowledge: knowledge);
                    },
                  ),
                ),
                SizedBox(height: AppSpacing.xxl),
              ],
            ),
          ),
          // 主卡片序号：右下角浮层
          Positioned(
            right: hPadding + 24,
            top: topSafe + 44 + 28 + 34 + 16 + 28 + 440 - 38,
            child: Text(
              '${_currentIndex + 1} / ${knowledgeList.length}',
              style: AppTypography.labelMedium(color: Colors.white54),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Header ──────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final double hPadding;
  const _Header({required this.hPadding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPadding),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            Text(
              'ELSEWHERE',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                letterSpacing: 3,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.slateBlue,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.iceBlue.withValues(alpha: 0.35),
                ),
              ),
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Greeting ────────────────────────────────────────────────────────────

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Look beyond.',
          style: AppTypography.displayLargeOnDark(color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          'There is more to discover today.',
          style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
        ),
      ],
    );
  }
}

// ── Featured Card ──────────────────────────────────────────────────────

class _FeaturedCard extends StatelessWidget {
  final Knowledge knowledge;
  final double hPadding;
  const _FeaturedCard({required this.knowledge, required this.hPadding});

  @override
  Widget build(BuildContext context) {
    // 卡片左右各 4% 间隙，配合 PageController viewportFraction: 0.92
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: hPadding * 0.25),
      child: GestureDetector(
        onTap: () => context.push('/knowledge/${knowledge.id}'),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.large),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.large),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  knowledge.coverImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.slateBlue,
                    child: const Icon(Icons.image,
                        color: Colors.white24, size: 64),
                  ),
                ),
                // 底部渐变遮罩
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: AppColors.bottomScrim),
                ),
                // 内容：底部对齐
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        knowledge.domain.label,
                        style: AppTypography.labelMedium(
                          color: AppColors.iceBlue,
                        ).copyWith(letterSpacing: 1.5),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        knowledge.title,
                        style: AppTypography.headlineLargeOnDark(
                            color: Colors.white),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        knowledge.subtitle,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.white70,
                          height: 1.45,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 18),
                      _ExploreButton(
                        onTap: () => context.push('/knowledge/${knowledge.id}'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExploreButton extends StatelessWidget {
  final VoidCallback onTap;
  const _ExploreButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: onTap,
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 22),
          decoration: BoxDecoration(
            color: AppColors.mistWhite,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Explore',
                style: AppTypography.labelMedium(color: AppColors.textPrimary)
                    .copyWith(fontSize: 15),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward,
                  size: 18, color: AppColors.textPrimary),
            ],
          ),
        ),
      ),
    );
  }
}

// ── More to Explore 卡片 ───────────────────────────────────────────────

class _MoreCard extends StatelessWidget {
  final Knowledge knowledge;
  const _MoreCard({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/knowledge/${knowledge.id}'),
      child: SizedBox(
        width: 128,
        height: 176,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.medium),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  knowledge.coverImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: AppColors.slateBlue),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: AppColors.bottomScrim),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        knowledge.domain.label,
                        style: AppTypography.caption(
                                color: AppColors.iceBlue)
                            .copyWith(letterSpacing: 1),
                      ),
                      const Spacer(),
                      Text(
                        knowledge.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
