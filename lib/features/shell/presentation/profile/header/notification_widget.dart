import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      icon: Icon(Icons.notifications_none_outlined,
          color: theme.colorScheme.onSurface),
      tooltip: 'Activity Feed',
      onPressed: () => context.push(AppRoutes.activityFeed),
    );
  }
}
