import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';

/// 3:4 收藏卡片。Reward 页与 Collection 详情页共用。
/// 外层用 RepaintBoundary 包裹即可导出 PNG。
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
    return Container(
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
                collectionNumber.toString().padLeft(3, '0'),
                style: const TextStyle(
                  color: AppColors.iceBlue,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            flex: 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.medium),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.slateBlue,
                  child: const Icon(Icons.image, color: Colors.white24, size: 48),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '$domainLabel · $domainSublabel',
            style: const TextStyle(
              color: AppColors.iceBlue,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.6,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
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
          Row(
            children: [
              Text(
                'EXPLORED $dateText',
                style: const TextStyle(
                  color: AppColors.textMutedOnDark,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Text(
                'NO. ${collectionNumber.toString().padLeft(2, '0')}',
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
    );
  }
}
