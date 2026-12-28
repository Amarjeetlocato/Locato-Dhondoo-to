import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/notifications/activity_log/presentation/screens/activity_feed_screen.dart';
import 'package:locato/features/notifications/notification/presentation/screens/notification_screen.dart';
import 'package:locato/features/notifications/notification/presentation/screens/notification_settings_screen.dart';

final List<RouteBase> notificationRoutes = [
  GoRoute(
    path: AppRoutes.notifications,
    name: 'notifications',
    builder: (context, state) => const NotificationScreen(),
  ),
  GoRoute(
    path: AppRoutes.notificationSettings,
    name: 'notification-settings',
    builder: (context, state) => const NotificationSettingsScreen(),
  ),
  GoRoute(
    path: AppRoutes.activityFeed,
    name: 'activity-feed',
    builder: (context, state) => const ActivityFeedScreen(),
  ),
];
