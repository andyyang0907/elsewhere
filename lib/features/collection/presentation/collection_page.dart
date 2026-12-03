import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_breakpoints.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/i18n/app_strings.dart';
import '../../../data/repositories/collection_repository.dart';

/// Collection 收藏页：已解锁卡片网格，持久化在 shared_preferences。
class CollectionPage extends ConsumerWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = AppStrings.of(context);
    final asyncState = ref.watch(collectionProvider);
    final hPadding = context.hPadding;
    final topSafe = MediaQuery.of(context).padding.top;
    final bottomSafe = MediaQuery.of(context).padding.bottom + 80;

    return ColoredBox(
      color: AppColors.deepOcean,
      child: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(hPadding, topSafe + 12, hPadding, 12),
              child: Row(
                children: [
                  Text(
                    s.collection,
                    style: AppTypography.headlineMediumOnDark(color: Colors.white),
                  ),
                  const Spacer(),
                  asyncState.whenData((list) {
                    return Text(
                      s.items(list.length),
                      style: AppTypography.bodyMedium(
                        color: AppColors.textMutedOnDark,
                      ),
                    );
                  }).value ?? const SizedBox.shrink(),
                ],
              ),
            ),
            Expanded(
              child: asyncState.when(
                data: (entries) {
                  if (entries.isEmpty) {
                    return _EmptyState(hPadding: hPadding);
                  }
                  return _CollectionGrid(entries: entries, hPadding: hPadding);
                },
                loading: () =>
                    const Center(child: CircularProgressIndicator(color: AppColors.iceBlue)),
                error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.white))),
              ),
            ),
            SizedBox(height: bottomSafe),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final double hPadding;
  const _EmptyState({required this.hPadding});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bookmark_border_rounded, size: 56, color: AppColors.slateBlue),
          const SizedBox(height: AppSpacing.lg),
          Text(
            s.nothingHere,
            style: AppTypography.titleLarge(color: Colors.white),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            s.emptyCollectionBody,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium(color: AppColors.textMutedOnDark),
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            height: 48,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.deepOcean,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              onPressed: () => context.go('/discover'),
              child: Text(
                s.discoverSomething,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _CollectionGrid extends StatelessWidget {
  final List<CollectionEntry> entries;
  final double hPadding;
  const _CollectionGrid({required this.entries, required this.hPadding});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(horizontal: hPadding),
      itemCount: entries.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.sm,
        crossAxisSpacing: AppSpacing.sm,
        childAspectRatio: 3 / 4,
      ),
      itemBuilder: (_, i) {
        return _CollectionGridCard(entry: entries[i]);
      },
    );
  }
}

class _CollectionGridCard extends StatelessWidget {
  final CollectionEntry entry;
  const _CollectionGridCard({required this.entry});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.push('/card/${entry.knowledgeId}'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                entry.coverImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: AppColors.slateBlue),
              ),
              const DecoratedBox(decoration: BoxDecoration(gradient: AppColors.bottomScrim)),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.domainLabel,
                      style: const TextStyle(
                        color: AppColors.iceBlue,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      entry.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'NO. ${entry.collectionNumber.toString().padLeft(2, '0')}',
                      style: const TextStyle(
                        color: AppColors.textMutedOnDark,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
