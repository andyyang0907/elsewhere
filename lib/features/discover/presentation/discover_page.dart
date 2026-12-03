import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_typography.dart';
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

  final List<Knowledge> _feed = [];
  List<Knowledge> _heroList = [];
  int _seed = 7;
  int _heroIndex = 0;
  bool _loadingMore = false;

  @override
  void initState() {
    super.initState();
    _pool = ref.read(knowledgeListProvider);
    _pageController = PageController(viewportFraction: 0.92);
    _scrollController = ScrollController()..addListener(_onScroll);
    _resetFeed();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _resetFeed() {
    _heroList = _shuffledBatch(_seed);
    _feed
      ..clear()
      ..addAll(_shuffledBatch(_seed + 3));
  }

  List<Knowledge> _shuffledBatch(int seed) {
    final list = List<Knowledge>.from(_pool);
    list.shuffle(Random(seed));
    return list;
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 600) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore) return;
    setState(() => _loadingMore = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    final next = _shuffledBatch(_seed + _feed.length + 1);
    // 避免与当前最后一条重复
    if (next.first.id == _feed.last.id && next.length > 1) {
      next.add(next.removeAt(0));
    }
    setState(() {
      _feed.addAll(next);
      _loadingMore = false;
    });
  }

  Future<void> _refresh() async {
    // 每次下拉换一组顺序，保证内容不一样
    _seed = DateTime.now().microsecondsSinceEpoch % 100003;
    if (_pageController.hasClients) _pageController.jumpToPage(0);
    setState(() {
      _heroIndex = 0;
      _resetFeed();
    });
    await Future<void>.delayed(const Duration(milliseconds: 450));
  }

  @override
  Widget build(BuildContext context) {
    final hPadding = context.hPadding;
    final topSafe = MediaQuery.of(context).padding.top;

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
                            '${_heroIndex + 1} / ${_pool.length}',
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
                      'More to explore',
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
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 28),
                  child: Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.iceBlue,
                      ),
                    ),
                  ),
                );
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

// ── 向下探索列表项 ─────────────────────────────────────────────────────

class _FeedTile extends StatelessWidget {
  final Knowledge knowledge;
  const _FeedTile({required this.knowledge});

  @override
  Widget build(BuildContext context) {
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
                            'Explore',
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
