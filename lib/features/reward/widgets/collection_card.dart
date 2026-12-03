import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';

/// 3:4 收藏卡片：整图铺满 + 深色渐变 + 渐变描边，做出可以分享的“收藏品”质感。
/// 外层包 RepaintBoundary 即可导出 PNG。
class CollectionCard extends StatelessWidget {
  final String imageUrl;
  final String domainLabel;
  final String domainSublabel;
  final String title;
  final double width;
  final double height;
  final DateTime? exploredAt;
  final int collectionNumber;

  const CollectionCard({
    super.key,
    required this.imageUrl,
    required this.domainLabel,
    required this.domainSublabel,
    required this.title,
    required this.width,
    required this.height,
    this.exploredAt,
    this.collectionNumber = 1,
  });

  @override
  Widget build(BuildContext context) {
    final date = exploredAt ?? DateTime.now();
    final dateText =
        '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
    final number = collectionNumber.toString().padLeft(2, '0');

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x66A8C6EA), Color(0x11A8C6EA), Color(0x44F3D9A4)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 40,
            offset: const Offset(0, 22),
            spreadRadius: -4,
          ),
          BoxShadow(
            color: const Color(0xFF7FA8D9).withValues(alpha: 0.18),
            blurRadius: 60,
            spreadRadius: 6,
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.2),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22.8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.slateBlue,
                child: const Icon(Icons.image, color: Colors.white24, size: 48),
              ),
            ),
            // 深色渐变，保留图片上部可见
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.42, 0.72, 1.0],
                  colors: [
                    Color(0x3307121F),
                    Color(0x5907121F),
                    Color(0xE607121F),
                    Color(0xFF060C16),
                  ],
                ),
              ),
            ),
            // 左上柔光
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.center,
                  colors: [Color(0x1FFFFFFF), Color(0x00FFFFFF)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'ELSEWHERE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 3.4,
                        ),
                      ),
                      const Spacer(),
                      _OutlinePill(text: 'N° $number'),
                    ],
                  ),
                  const Spacer(),
                  // 底部文字区
                  Text(
                    '$domainLabel  ·  $domainSublabel',
                    style: const TextStyle(
                      color: Color(0xFFBBD3EE),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      height: 1.18,
                      letterSpacing: -0.2,
                      shadows: [
                        Shadow(
                          color: Color(0x99000000),
                          blurRadius: 18,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.18),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.auto_awesome,
                          size: 11, color: const Color(0xFFE9D8B4).withValues(alpha: 0.95)),
                      const SizedBox(width: 6),
                      Text(
                        'EXPLORED  $dateText',
                        style: const TextStyle(
                          color: Color(0xFFC9D6E6),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.4,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'A DISCOVERY CARD',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.42),
                          fontSize: 8.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutlinePill extends StatelessWidget {
  final String text;
  const _OutlinePill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
        color: Colors.white.withValues(alpha: 0.06),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFE8EFF8),
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
