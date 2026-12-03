import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_language.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../core/i18n/language_controller.dart';
import '../../../data/repositories/collection_repository.dart';

/// 轻量的个人信息面板：从 Discover 右上角头像打开。
/// 只保留真实可用的入口，不放死按钮。
class ProfileSheet extends ConsumerWidget {
  const ProfileSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const ProfileSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final language = ref.watch(languageProvider);
    final entries = ref.watch(collectionProvider).value ?? const [];
    final domains = entries.map((e) => e.domainLabel).toSet().length;
    final safe = MediaQuery.of(context).padding.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + safe),
      decoration: const BoxDecoration(
        color: AppColors.deepOcean,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.slateBlue, AppColors.iceBlue],
                  ),
                ),
                child: const Icon(Icons.person, size: 32, color: Colors.white),
              ),
              const SizedBox(width: AppSpacing.lg),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Alex',
                      style: AppTypography.headlineMediumOnDark(
                          color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(s.tagline,
                      style: AppTypography.bodyMedium(
                          color: AppColors.textMutedOnDark)),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.slateBlue.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(AppRadius.card),
            ),
            child: Row(
              children: [
                _Stat(number: '${entries.length}', label: s.cards),
                Container(
                    width: 1,
                    height: 34,
                    color: Colors.white.withValues(alpha: 0.15)),
                _Stat(number: '$domains', label: s.domains),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _Row(
            icon: Icons.translate_rounded,
            label: s.language,
            value: language.nativeName,
            onTap: () => _showLanguagePicker(context, ref),
          ),
          const SizedBox(height: AppSpacing.xs),
          _Row(
            icon: Icons.auto_awesome,
            label: s.aiServices,
            value: s.apiSettings,
            onTap: () {
              Navigator.of(context).pop();
              context.push('/ai-settings');
            },
          ),
          const SizedBox(height: AppSpacing.xs),
          _Row(
            icon: Icons.info_outline,
            label: s.aboutElsewhere,
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'ELSEWHERE',
              applicationVersion: 'Prototype 0.1',
              applicationLegalese: s.tagline,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(s.prototype,
              style: AppTypography.caption(color: AppColors.textMutedOnDark)),
        ],
      ),
    );
  }

  Future<void> _showLanguagePicker(BuildContext context, WidgetRef ref) {
    final current = ref.read(languageProvider);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.deepOcean,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final st = AppStrings.of(sheetContext);
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(sheetContext).size.height * 0.75,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(st.languageTitle,
                          style: AppTypography.titleLarge(color: Colors.white)),
                      const SizedBox(height: 4),
                      Text(
                        st.languageSubtitle,
                        style: AppTypography.caption(
                            color: AppColors.textMutedOnDark),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: AppLanguage.values.map((lang) {
                      final selected = lang == current;
                      return ListTile(
                        title: Text(
                          lang.nativeName,
                          style: TextStyle(
                            color: selected ? AppColors.iceBlue : Colors.white,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w400,
                          ),
                        ),
                        trailing: selected
                            ? const Icon(Icons.check_rounded,
                                color: AppColors.iceBlue, size: 20)
                            : null,
                        onTap: () async {
                          await ref
                              .read(languageProvider.notifier)
                              .setLanguage(lang);
                          if (sheetContext.mounted) {
                            Navigator.of(sheetContext).pop();
                          }
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
        children: [
          Text(number,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(label,
              style: AppTypography.caption(color: AppColors.textMutedOnDark)),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;

  const _Row({
    required this.icon,
    required this.label,
    this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.small),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.slateBlue.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(AppRadius.small),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.iceBlue, size: 20),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
              ),
              if (value != null)
                Text(value!,
                    style: AppTypography.caption(
                        color: AppColors.textMutedOnDark)),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right,
                  color: AppColors.textMutedOnDark, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
