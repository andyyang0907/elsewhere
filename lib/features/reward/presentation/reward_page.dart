import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../data/models/knowledge.dart';
import '../../../data/repositories/collection_repository.dart';
import '../../../data/repositories/knowledge_repository.dart';

/// Reward 奖励页：解锁动画 + 3:4 收藏卡片（离屏可生成 PNG）+ Collect / Share / Continue。
class RewardPage extends ConsumerStatefulWidget {
  final String knowledgeId;
  const RewardPage({super.key, required this.knowledgeId});

  @override
  ConsumerState<RewardPage> createState() => _RewardPageState();
}

class _RewardPageState extends ConsumerState<RewardPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _glowFade;
  late final Animation<double> _cardScale;
  late final Animation<double> _cardFade;
  late final Animation<double> _textSlide;

  final GlobalKey _cardKey = GlobalKey();
  final GlobalKey _glowIconKey = GlobalKey();

  bool _collected = false;
  bool _sharing = false;

  Knowledge get _knowledge =>
      ref.watch(knowledgeListProvider).firstWhere((k) => k.id == widget.knowledgeId);

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400));
    _glowFade = CurvedAnimation(parent: _anim, curve: const Interval(0.0, 0.35));
    _cardScale = Tween<double>(begin: 0.88, end: 1.0).animate(
        CurvedAnimation(parent: _anim, curve: const Interval(0.15, 0.60, curve: Curves.easeOutCubic)));
    _cardFade = CurvedAnimation(parent: _anim, curve: const Interval(0.10, 0.55));
    _textSlide = Tween<double>(begin: 16, end: 0).animate(
        CurvedAnimation(parent: _anim, curve: const Interval(0.25, 0.70, curve: Curves.easeOutCubic)));

    // 立即播放
    WidgetsBinding.instance.addPostFrameCallback((_) => _anim.forward());
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cardWidth = (w * 0.84).clamp(280.0, 340.0);
    final cardHeight = cardWidth * (4 / 3); // 3:4
    final bottomSafe = MediaQuery.of(context).padding.bottom;

    // 是否已在本地收藏
    ref.listenManual(collectionProvider, (_, __) {
      final collected = ref.read(collectionProvider.notifier).isCollected(widget.knowledgeId);
      if (collected != _collected) setState(() => _collected = collected);
    });

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Stack(
        children: [
          // 背景装饰
          Positioned.fill(child: _StarField()),
          Positioned.fill(child: _GlowBackdrop()),
          SafeArea(
            child: Column(
              children: [
                // 顶部解锁标志
                const SizedBox(height: 16),
                _UnlockBadge(
                  key: _glowIconKey,
                  fade: _glowFade,
                ),
                AnimatedBuilder(
                  animation: _textSlide,
                  builder: (_, child) => Transform.translate(
                    offset: Offset(0, _textSlide.value),
                    child: Opacity(opacity: _cardFade.value, child: child),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      children: [
                        Text(
                          'DISCOVERY UNLOCKED',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'A new world of knowledge awaits.',
                          style: AppTypography.bodyMedium(
                            color: AppColors.textMutedOnDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                // 收藏卡片
                AnimatedBuilder(
                  animation: Listenable.merge([_cardScale, _cardFade]),
                  builder: (_, child) => Opacity(
                    opacity: _cardFade.value,
                    child: Transform.scale(
                      scale: _cardScale.value,
                      child: child,
                    ),
                  ),
                  child: _CollectionCard(
                    key: _cardKey,
                    knowledge: _knowledge,
                    width: cardWidth,
                    height: cardHeight,
                  ),
                ),
                const Spacer(),
                // 底部三按钮
                Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + bottomSafe),
                  child: Row(
                    children: [
                      _ActionButton(
                        label: _collected ? 'Collected' : 'Collect',
                        icon: _collected
                            ? Icons.bookmark
                            : Icons.bookmark_border_rounded,
                        selected: _collected,
                        onTap: _collected ? null : _handleCollect,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _ActionButton(
                        label: _sharing ? 'Generating…' : 'Share',
                        icon: Icons.share_rounded,
                        onTap: _sharing ? null : _handleShare,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.deepOcean,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.pill),
                            ),
                          ),
                          onPressed: _handleContinue,
                          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                          label: const Text(
                            'Continue',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCollect() async {
    final notifier = ref.read(collectionProvider.notifier);
    final added = await notifier.unlockAndCollect(_knowledge);
    if (!mounted) return;
    setState(() => _collected = true);
    if (!added) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Already in your Collection')),
      );
    }
  }

  Future<void> _handleShare() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      final imagePath = await _exportCardImage();
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(imagePath)],
          text:
              '${_knowledge.title} — explored in ELSEWHERE. #elsewhere #knowledge',
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Share failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  Future<void> _handleContinue() async {
    // 顺手确保已收藏（点击 Continue 时，尚未 Collect 也自动收藏一条）
    final notifier = ref.read(collectionProvider.notifier);
    if (!notifier.isCollected(widget.knowledgeId)) {
      await notifier.unlockAndCollect(_knowledge);
    }
    if (!mounted) return;
    context.go('/discover');
  }

  /// 使用 RepaintBoundary 离屏渲染 1080×1440 的高清 PNG（3:4 比例）。
  Future<String> _exportCardImage() async {
    // 在 repaint 之前，先触发一次布局同步
    await Future.delayed(Duration.zero);
    final RenderRepaintBoundary? boundary =
        _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) {
      throw StateError('RepaintBoundary not found');
    }
    const pixelRatio = 3.0; // 对 340dp 宽度意味着 1020px，接近 1080
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    final byteData = await image.toByteData(format: ImageByteFormat.png);
    if (byteData == null) throw StateError('Image encoding failed');
    final png = byteData.buffer.asUint8List();
    final dir = await getTemporaryDirectory();
    final file = File(
      '${dir.path}/elsewhere_card_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await file.writeAsBytes(png);
    return file.path;
  }
}

// ── 解锁徽章 ────────────────────────────────────────────────────────────

class _UnlockBadge extends StatelessWidget {
  final Animation<double> fade;
  const _UnlockBadge({super.key, required this.fade});

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fade,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.7, end: 1.0).animate(
          CurvedAnimation(parent: fade, curve: Curves.easeOutBack),
        ),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.12),
            boxShadow: [
              BoxShadow(
                color: AppColors.iceBlue.withValues(alpha: 0.45),
                blurRadius: 40,
                spreadRadius: 8,
              ),
            ],
          ),
          child: const Icon(
            Icons.check_rounded,
            color: Colors.white,
            size: 36,
            weight: 700,
          ),
        ),
      ),
    );
  }
}

// ── 背景装饰 ──────────────────────────────────────────────────────────

class _GlowBackdrop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.35),
          radius: 0.8,
          colors: [
            AppColors.iceBlue.withValues(alpha: 0.18),
            AppColors.darkBackground,
          ],
        ),
      ),
    );
  }
}

class _StarField extends StatelessWidget {
  static final _stars = List<_Star>.generate(
    60,
    (i) => _Star(
      x: DateTime.now().microsecond / 100000 + i * 0.017,
      y: (i * 7) % 100 / 100.0,
      size: 0.5 + (i * 3) % 11 / 10.0,
      opacity: 0.25 + (i * 5) % 70 / 100.0,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _StarPainter(_stars),
    );
  }
}

class _Star {
  final double x, y, size, opacity;
  const _Star({
    required this.x,
    required this.y,
    required this.size,
    required this.opacity,
  });
}

class _StarPainter extends CustomPainter {
  final List<_Star> stars;
  const _StarPainter(this.stars);

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in stars) {
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: s.opacity.clamp(0.0, 0.8));
      canvas.drawCircle(
        Offset(
          (s.x % 1.0) * size.width,
          s.y * size.height,
        ),
        s.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── 收藏卡片（RepaintBoundary 包裹，支持真实导出） ─────────────────────

class _CollectionCard extends StatelessWidget {
  final Knowledge knowledge;
  final double width;
  final double height;
  const _CollectionCard({
    super.key,
    required this.knowledge,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.deepOcean,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.iceBlue.withValues(alpha: 0.45),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 顶部：ELSEWHERE + 编号
            Row(
              children: [
                const Text(
                  'ELSEWHERE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.5,
                  ),
                ),
                const Spacer(),
                Text(
                  '001',
                  style: const TextStyle(
                    color: AppColors.iceBlue,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // 主题图片
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.medium),
                child: Image.network(
                  knowledge.coverImageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.slateBlue,
                    child: const Icon(Icons.image,
                        color: Colors.white24, size: 48),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            // 领域 + 标题
            Text(
              '${knowledge.domain.label} · ${knowledge.domain.sublabel}',
              style: const TextStyle(
                color: AppColors.iceBlue,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              knowledge.title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 10),
            // 底部：EXPLORED + NO.
            Row(
              children: [
                Text(
                  'EXPLORED ${_todayDate()}',
                  style: const TextStyle(
                    color: AppColors.textMutedOnDark,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                Text(
                  'NO. 01',
                  style: const TextStyle(
                    color: AppColors.textMutedOnDark,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _todayDate() {
    final d = DateTime.now();
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '${d.year}.$m.$day';
  }
}

// ── Collect / Share 小按钮 ──────────────────────────────────────────────

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 52,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: selected ? Colors.white24 : Colors.white.withValues(alpha: 0.10),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
        ),
        onPressed: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, fill: selected ? 1 : 0),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
