import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_typography.dart';

/// 底部四栏导航（Discover / Explore / Collection / Profile）的容器。
/// 颜色：未选中 #B8C5D6，选中白色。
/// 内容高度 68 dp，底部额外安全区域。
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
    final hPadding = MediaQuery.of(context).padding.bottom;
    final items = const [
      _NavItem(label: 'Discover', icon: Icons.compass_calibration_rounded),
      _NavItem(label: 'Explore', icon: Icons.explore_rounded),
      _NavItem(label: 'Collection', icon: Icons.bookmark_rounded),
      _NavItem(label: 'Profile', icon: Icons.person_rounded),
    ];
    return Container(
      color: AppColors.deepOcean,
      padding: EdgeInsets.only(
          left: 24, right: 24, bottom: 12 + hPadding, top: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(items.length, (i) {
          final selected = navigationShell.currentIndex == i;
          return _BottomNavButton(
            item: items[i],
            selected: selected,
            onTap: () => _goBranch(i),
          );
        }),
      ),
    );
  }

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                item.icon,
                key: ValueKey<bool>(selected),
                color: selected ? Colors.white : AppColors.textMutedOnDark,
                size: 22,
                fill: selected ? 1 : 0,
                weight: selected ? 600 : 400,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.label,
              style: AppTypography.caption(
                color: selected
                    ? Colors.white
                    : AppColors.textMutedOnDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
