import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_typography.dart';
import '../core/i18n/app_strings.dart';

/// 底部两栏导航：Discover / Collection。
/// 产品先做核心闭环，不堆砌空 Tab。
class ElsewhereScaffold extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ElsewhereScaffold({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepOcean,
      body: navigationShell,
      extendBody: true,
      bottomNavigationBar: _BottomNav(navigationShell: navigationShell),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _BottomNav({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final bottomSafe = MediaQuery.of(context).padding.bottom;
    final s = AppStrings.of(context);
    final items = [
      _NavItem(label: s.discover, icon: Icons.explore_rounded),
      _NavItem(label: s.collection, icon: Icons.bookmark_rounded),
    ];
    return Container(
      color: AppColors.deepOcean,
      padding: EdgeInsets.only(
          left: 48, right: 48, bottom: 8 + bottomSafe, top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) {
          return _BottomNavButton(
            item: items[i],
            selected: navigationShell.currentIndex == i,
            onTap: () => navigationShell.goBranch(
              i,
              initialLocation: i == navigationShell.currentIndex,
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  const _NavItem({required this.label, required this.icon});
}

class _BottomNavButton extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _BottomNavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.icon,
              color: selected ? Colors.white : AppColors.textMutedOnDark,
              size: 20,
              fill: selected ? 1 : 0,
            ),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: AppTypography.caption(
                color: selected ? Colors.white : AppColors.textMutedOnDark,
              ).copyWith(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
