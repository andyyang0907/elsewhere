import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app.dart';
import '../features/challenge/presentation/challenge_page.dart';
import '../features/collection/presentation/card_view_page.dart';
import '../features/collection/presentation/collection_page.dart';
import '../features/discover/presentation/discover_page.dart';
import '../features/knowledge/presentation/knowledge_page.dart';
import '../features/profile/presentation/ai_settings_page.dart';
import '../features/reward/presentation/reward_page.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// ELSEWHERE 页面路由。
/// 底部只有 Discover / Collection 两个 Tab，保持轻量。
/// Knowledge / Challenge / Reward / Card 使用根 Navigator 全屏展示。
final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/discover',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          ElsewhereScaffold(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/discover',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: DiscoverPage()),
          ),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/collection',
            pageBuilder: (_, __) =>
                const NoTransitionPage(child: CollectionPage()),
          ),
        ]),
      ],
    ),

    GoRoute(
      path: '/card/:id',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (_, state) => CustomTransitionPage(
        key: state.pageKey,
        child: CardViewPage(knowledgeId: state.pathParameters['id']!),
        transitionDuration: const Duration(milliseconds: 260),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),

    GoRoute(
      path: '/ai-settings',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (_, state) => CupertinoPage(
        key: state.pageKey,
        child: const AiSettingsPage(),
      ),
    ),
    GoRoute(
      path: '/knowledge/:id',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (_, state) => CupertinoPage(
        key: state.pageKey,
        child: KnowledgePage(knowledgeId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(
      path: '/challenge/:id',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (_, state) => CupertinoPage(
        key: state.pageKey,
        child: ChallengePage(knowledgeId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(
      path: '/reward/:id',
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (_, state) => CupertinoPage(
        key: state.pageKey,
        child: RewardPage(knowledgeId: state.pathParameters['id']!),
      ),
    ),
  ],
);
