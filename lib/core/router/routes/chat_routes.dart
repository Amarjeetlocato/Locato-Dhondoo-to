import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/chat/presentation/pages/chat_detail_page.dart';
import 'package:locato/features/chat/presentation/pages/chat_profile_page.dart';
import 'package:locato/features/chat/presentation/pages/media_viewer_page.dart';
import 'package:locato/features/chat/presentation/pages/share_to_chat_page.dart';

final List<RouteBase> chatRoutes = [
  GoRoute(
    path: '${AppRoutes.chat}/detail/:id',
    name: 'chat-detail',
    parentNavigatorKey: rootNavigatorKey,
    pageBuilder: (context, state) {
      final id = state.pathParameters['id'] ?? '';
      final extra = state.extra as Map<String, dynamic>?;
      return CustomTransitionPage(
        key: state.pageKey,
        child: ChatDetailPage(
          conversationId: id,
          receiverId: extra?['receiverId'],
          name: extra?['name'] ?? id.split('@')[0],
          imageUrl: extra?['image'] ?? '',
          prefilledItem: extra?['product'] ??
              extra?['service'] ??
              extra?['order'] ??
              extra?['reel'] ??
              extra?['shop'],
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: animation.drive(
                Tween(begin: const Offset(1, 0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOut))),
            child: child,
          );
        },
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.chat}/profile/:userId',
    name: 'chat-profile',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final userId = state.pathParameters['userId'] ?? '';
      final extra = state.extra as Map<String, dynamic>?;
      return ChatProfilePage(
        userId: userId,
        name: extra?['name'],
        imageUrl: extra?['image'],
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.chat}/media/image',
    name: 'chat-image-viewer',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>;
      return FullScreenImageViewer(
        url: extra['url'],
        messageId: extra['messageId'],
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.chat}/media/video',
    name: 'chat-video-player',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>;
      return VideoPlayerPage(url: extra['url']);
    },
  ),
  GoRoute(
    path: '/chat/${AppRoutes.shareToChat}',
    name: 'share-to-chat',
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>;
      return ShareToChatPage(
        item: extra['item'],
        type: extra['type'],
      );
    },
  ),
];
