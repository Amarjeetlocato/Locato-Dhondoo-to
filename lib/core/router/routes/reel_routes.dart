import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/forms/reels/reel_form_screen.dart';
import 'package:locato/features/reels/presentation/pages/interactions/comments_page.dart';
import 'package:locato/features/reels/presentation/pages/interactions/share_page.dart';
import 'package:locato/features/reels/presentation/pages/reels_page.dart';

final List<RouteBase> reelRoutes = [
  GoRoute(
    path: '/reel/:id',
    name: 'public-reel',
    builder: (context, state) {
      final id = state.pathParameters['id'] ?? '';
      return ReelsPage(initialReelId: id);
    },
  ),
  GoRoute(
    path: '${AppRoutes.reels}/${AppRoutes.comments}/:reelId',
    name: 'reel-comments',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        CommentsPage(reelId: state.pathParameters['reelId'] ?? ''),
  ),
  GoRoute(
    path: '${AppRoutes.reels}/${AppRoutes.share}/:reelId',
    name: 'reel-share',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        SharePage(reelId: state.pathParameters['reelId'] ?? ''),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.addReel}',
    name: 'add-reel',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ReelFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.editReel}',
    name: 'edit-reel',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ReelFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.formReel}',
    name: 'form-reel',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ReelFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
];
