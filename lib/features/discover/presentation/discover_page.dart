import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../data/models/knowledge.dart';
import '../../../data/repositories/knowledge_repository.dart';
import '../../../features/profile/presentation/profile_sheet.dart';

/// Discover 首页：深海蓝沉浸式背景 + 主视觉卡片 + 无限向下探索流。
/// 下拉刷新会重新洗牌，每次看到的内容顺序不同。
class DiscoverPage extends ConsumerStatefulWidget {
  const DiscoverPage({super.key});

  @override
  ConsumerState<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends ConsumerState<DiscoverPage> {
  late final PageController _pageController;
  late final ScrollController _scrollController;
  late final List<Knowledge> _pool;

  /// 主视觉最多展示 6 篇，其余进入下方信息流。
  static const int _heroCount = 6;

  List<Knowledge> _heroList = const [];
  List<Knowledge> _feed = const [];
  int _seed = 7;
  int _heroIndex = 0;

  @override
  void initState() {
    super.initState();
    _pool = ref.read(knowledgeListProvider);
    _pageController = PageController(viewportFraction: 0.92);
    _scrollController = ScrollController();
    _buildFeed(_seed);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// 用同一个 seed 洗牌整个池子：
  /// 前 6 篇进主视觉，其余进下方信息流 —— 两边绝不重复。
  void _buildFeed(int seed) {
    final shuffled = List<Knowledge>.from(_pool)..shuffle(Random(seed));
    _heroList = shuffled.take(_heroCount).toList(growable: false);
    _feed = shuffled.skip(_heroCount).toList(growable: false);
    _heroIndex = 0;
  }

  Future<void> _refresh() async {
    // 每次下拉重新洗牌，并保证主视觉第一张和上次不同。
    var nextSeed = DateTime.now().microsecondsSinceEpoch % 100003;
    if (_pool.length > 1) {
      for (var i = 0; i < 24; i++) {
        final candidate = List<Knowledge>.from(_pool)
          ..shuffle(Random(nextSeed));
        if (candidate.first.id != _heroList.first.id) break;
        nextSeed = (nextSeed + 1) % 100003;
      }
    }
    if (_pageController.hasClients) _pageController.jumpToPage(0);
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    setState(() {
      _seed = nextSeed;
      _buildFeed(_seed);
    });
    await Future<void>.delayed(const Duration(milliseconds: 450));
  }

  @override
  Widget build(BuildContext context) {
    final hPadding = context.hPadding;
    final topSafe = MediaQuery.of(context).padding.top;
    final s = AppStrings.of(context);

    return ColoredBox(
      color: AppColors.deepOcean,
      child: Stack(
        children: [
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
          RefreshIndicator(
            onRefresh: _refresh,
            color: AppColors.deepOcean,
            backgroundColor: Colors.white,
            displacement: 24,
            child: ListView.builder(
              controller: _scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: topSafe + 8, bottom: 96),
              itemCount: 4 + _feed.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) return _Header(hPadding: hPadding);
                if (index == 1) {
                  return Padding(
                    padding: EdgeInsets.fromLTRB(hPadding, 24, hPadding, 0),
                    child: const _Greeting(),
                  );
                }
                if (index == 2) {
                  return Column(
                    children: [
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 420,
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: _heroList.length,
                          onPageChanged: (i) =>
                              setState(() => _heroIndex = i),
                          itemBuilder: (context, i) => _FeaturedCard(
                            knowledge: _heroList[i],
                            hPadding: hPadding,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: hPadding),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${_heroIndex + 1} / ${_heroList.length}',
                            style: AppTypography.caption(
                              color: AppColors.textMutedOnDark,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  );
                }
                if (index == 3) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: hPadding),
                    child: Text(
                      s.moreToExplore,
                      style: AppTypography.titleLarge(color: Colors.white),
                    ),
                  );
                }
                final feedIndex = index - 4;
                if (feedIndex < _feed.length) {
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                        hPadding, feedIndex == 0 ? 14 : 6, hPadding, 6),
                    child: _FeedTile(knowledge: _feed[feedIndex]),
                  );
                }
                return _FeedEndCard(onRefresh: _refresh);
              },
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
            GestureDetector(
              onTap: () => ProfileSheet.show(context),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.slateBlue,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.iceBlue.withValues(alpha: 0.35),
                  ),
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 22),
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
    final s = AppStrings.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.greetingTitle,
          style: AppTypography.displayLargeOnDark(color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          s.greetingSubtitle,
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
    final s = AppStrings.of(context);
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
                const DecoratedBox(
                  decoration: BoxDecoration(gradient: AppColors.bottomScrim),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${knowledge.domain.label}  ·  ${s.minRead(knowledge.readingMinutes)}',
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
                AppStrings.of(context).explore,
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

// ── 向下探索列表项 ─────────────────────────────────────────────────────

class _FeedTile extends StatelessWidget {
  final Knowledge knowledge;
  const _FeedTile({required this.knowledge});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.medium),
        onTap: () => context.push('/knowledge/${knowledge.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.small),
                child: SizedBox(
                  width: 92,
                  height: 118,
                  child: Image.network(
                    knowledge.coverImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.slateBlue),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: SizedBox(
                  height: 118,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        knowledge.domain.label,
                        style: AppTypography.caption(
                                color: AppColors.iceBlue)
                            .copyWith(letterSpacing: 1.2),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        knowledge.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Expanded(
                        child: Text(
                          knowledge.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.caption(
                            color: AppColors.textMutedOnDark,
                          ).copyWith(height: 1.4),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            s.minRead(knowledge.readingMinutes),
                            style: AppTypography.caption(
                              color: Colors.white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 12,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── 看完提示 ───────────────────────────────────────────────────────────

class _FeedEndCard extends StatelessWidget {
  final Future<void> Function() onRefresh;
  const _FeedEndCard({required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: Column(
        children: [
          const Icon(Icons.explore_off_rounded,
              color: AppColors.iceBlue, size: 32),
          const SizedBox(height: 12),
          Text(
            s.feedEndTitle,
            textAlign: TextAlign.center,
            style: AppTypography.titleLarge(color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            s.feedEndBody,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onRefresh,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(
                color: AppColors.iceBlue.withValues(alpha: 0.5),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(s.refresh),
          ),
        ],
      ),
    );
  }
}
