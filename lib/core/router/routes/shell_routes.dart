import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/chat/presentation/pages/chat_list_page.dart';
import 'package:locato/features/reels/presentation/pages/reels_page.dart';
import 'package:locato/features/shell/presentation/pages/shell_page.dart';
import 'package:locato/features/shell/presentation/profile/pages/profile_page.dart';
import 'package:locato/features/shop/presentation/pages/explore_feed_page.dart';

final RouteBase shellRoutes = StatefulShellRoute.indexedStack(
  builder: (context, state, navShell) {
    return ShellPage(navigationShell: navShell);
  },
  branches: [
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: AppRoutes.explore,
          name: 'explore',
          builder: (context, state) => const ExploreFeedPage(),
        ),
      ],
    ),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: AppRoutes.reels,
          name: 'reels',
          pageBuilder: (context, state) {
            final reelId = state.uri.queryParameters['reelId'];
            return CustomTransitionPage(
              key: state.pageKey,
              child: ReelsPage(initialReelId: reelId),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: animation.drive(
                    Tween<Offset>(
                      begin: const Offset(0, 1),
                      end: Offset.zero,
                    ).chain(CurveTween(curve: Curves.easeOut)),
                  ),
                  child: child,
                );
              },
            );
          },
        ),
      ],
    ),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: AppRoutes.chat,
          name: 'chat',
          builder: (context, state) => const ChatListPage(),
        ),
      ],
    ),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: AppRoutes.account,
          name: 'account',
          builder: (context, state) => const ProfilePage(),
        ),
      ],
    ),
  ],
);
