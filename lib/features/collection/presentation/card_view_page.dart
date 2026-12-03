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
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../data/repositories/collection_repository.dart';
import '../../../data/repositories/knowledge_repository.dart';
import '../../reward/widgets/collection_card.dart';

/// Collection 里点开一张已解锁的卡片：静态查看 + 分享。
/// 不重播解锁动画，也不重复收藏。
class CardViewPage extends ConsumerStatefulWidget {
  final String knowledgeId;
  const CardViewPage({super.key, required this.knowledgeId});

  @override
  ConsumerState<CardViewPage> createState() => _CardViewPageState();
}

class _CardViewPageState extends ConsumerState<CardViewPage> {
  final GlobalKey _boundaryKey = GlobalKey();
  bool _sharing = false;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final entry = ref
        .watch(collectionProvider)
        .value
        ?.where((e) => e.knowledgeId == widget.knowledgeId)
        .firstOrNull;
    final knowledge = ref
        .watch(knowledgeListProvider)
        .where((k) => k.id == widget.knowledgeId)
        .firstOrNull;
    if (knowledge == null) {
      return const Scaffold(backgroundColor: AppColors.darkBackground);
    }
    final width = (MediaQuery.of(context).size.width * 0.84).clamp(280.0, 340.0);
    final height = width * 4 / 3;
    final bottomSafe = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.2),
                  radius: 0.9,
                  colors: [
                    AppColors.iceBlue.withValues(alpha: 0.12),
                    AppColors.darkBackground,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back_ios_new_rounded,
                            size: 20, color: Colors.white),
                      ),
                      const Spacer(),
                      Text(
                        s.yourCollection,
                        style: AppTypography.caption(
                            color: AppColors.textMutedOnDark),
                      ),
                      const Spacer(),
                      const SizedBox(width: 44),
                    ],
                  ),
                ),
                const Spacer(),
                RepaintBoundary(
                  key: _boundaryKey,
                  child: CollectionCard(
                    imageUrl: knowledge.coverImageUrl,
                    domainLabel: knowledge.domain.label,
                    domainSublabel: knowledge.domain.sublabel,
                    title: knowledge.title,
                    width: width,
                    height: height,
                    exploredAt: entry?.unlockedAt,
                    collectionNumber: entry?.collectionNumber ?? 1,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + bottomSafe),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.deepOcean,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppRadius.pill),
                              ),
                            ),
                            onPressed: _sharing ? null : _share,
                            icon: const Icon(Icons.share_rounded, size: 18),
                            label: Text(
                              _sharing ? s.preparing : s.shareThisDiscovery,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w700),
                            ),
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

  Future<void> _share() async {
    final s = AppStrings.of(context);
    setState(() => _sharing = true);
    try {
      final knowledge = ref
          .read(knowledgeListProvider)
          .firstWhere((k) => k.id == widget.knowledgeId);
      await precacheImage(NetworkImage(knowledge.coverImageUrl), context);
      if (!mounted) throw StateError('Page closed');
      await Future<void>.delayed(Duration.zero);
      final boundary = _boundaryKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) throw StateError('Card not ready');
      final image = await boundary.toImage(pixelRatio: 3.0);
      final data = await image.toByteData(format: ImageByteFormat.png);
      if (data == null) throw StateError('Encode failed');
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/elsewhere_${widget.knowledgeId}_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(data.buffer.asUint8List());
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: s.shareTextOwn(knowledge.title),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${s.shareFailed}: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }
}
