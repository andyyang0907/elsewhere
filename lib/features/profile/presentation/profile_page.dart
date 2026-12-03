import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../data/repositories/collection_repository.dart';
import '../../../data/repositories/knowledge_repository.dart';

/// Profile 页面：头像占位 + 学习统计 + 收藏数量 + 设置入口。
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hPadding = context.hPadding;
    final topSafe = MediaQuery.of(context).padding.top;
    final bottomSafe = MediaQuery.of(context).padding.bottom + 80;
    final totalKnowledge = ref.watch(knowledgeListProvider).length;
    final collectionEntries = ref.watch(collectionProvider).value ?? [];

    return ColoredBox(
      color: AppColors.deepOcean,
      child: SafeArea(
        top: false,
        child: ListView(
          padding: EdgeInsets.only(
            top: topSafe + 8,
            left: hPadding,
            right: hPadding,
            bottom: bottomSafe,
          ),
          children: [
            // 头像 + 名字
            Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.slateBlue, AppColors.iceBlue],
                    ),
                  ),
                  child: const Icon(Icons.person, size: 36, color: Colors.white),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Alex',
                        style: AppTypography.headlineMediumOnDark(color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Curious, always.',
                        style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),

            // 统计卡片
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.slateBlue.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(AppRadius.card),
              ),
              child: Row(
                children: [
                  _Stat(number: '$totalKnowledge', label: 'Knowledge in app'),
                  const SizedBox(width: AppSpacing.lg),
                  const _DividerH(),
                  const SizedBox(width: AppSpacing.lg),
                  _Stat(number: '${collectionEntries.length}', label: 'Collected'),
                  const SizedBox(width: AppSpacing.lg),
                  const _DividerH(),
                  const SizedBox(width: AppSpacing.lg),
                  const _Stat(number: '0', label: 'Days streak'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),

            // 设置列表
            Text(
              'Settings',
              style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                  .copyWith(letterSpacing: 2),
            ),
            const SizedBox(height: AppSpacing.sm),
            _SettingRow(icon: Icons.palette_rounded, label: 'Theme', value: 'Deep Ocean'),
            _SettingRow(icon: Icons.translate_rounded, label: 'Language', value: 'English'),
            _SettingRow(icon: Icons.notifications_rounded, label: 'Daily reminder', value: 'Off'),
            _SettingRow(icon: Icons.bug_report_outlined, label: 'Report a bug', trailing: const Icon(Icons.chevron_right, color: AppColors.textMutedOnDark)),
            const SizedBox(height: AppSpacing.xxl),

            Text(
              'AI Services',
              style: AppTypography.labelMedium(color: AppColors.textMutedOnDark)
                  .copyWith(letterSpacing: 2),
            ),
            const SizedBox(height: AppSpacing.sm),
            _SettingRow(icon: Icons.auto_awesome, label: 'Ask About This', value: 'API Settings', onTap: () => context.push('/ai-settings')),
            const SizedBox(height: AppSpacing.xxl),

            Center(
              child: Text(
                'ELSEWHERE · Prototype v0.1',
                style: AppTypography.caption(color: AppColors.textMutedOnDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String number;
  final String label;
  const _Stat({required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: AppTypography.caption(color: AppColors.textMutedOnDark)
                .copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _DividerH extends StatelessWidget {
  const _DividerH();
  @override
  Widget build(BuildContext context) => Container(
        width: 1,
        height: 36,
        color: Colors.white.withValues(alpha: 0.15),
      );
}

class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingRow({
    required this.icon,
    required this.label,
    this.value,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final row = Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.slateBlue.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.iceBlue, size: 20),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (value != null)
            Text(
              value!,
              style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark)
                  .copyWith(fontSize: 13),
            ),
          if (trailing != null) trailing!,
        ],
      ),
    );
    if (onTap == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: row,
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.small),
          onTap: onTap,
          child: row,
        ),
      ),
    );
  }
}
