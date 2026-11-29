import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/notifications/data/models/activity_log_model.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/data/models/notification_preference_model.dart';
import 'package:locato/features/notifications/data/repository/notification_repository_impl.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';

import 'package:locato/features/notifications/services/firebase_notification_service.dart';

final firebaseNotificationServiceProvider = Provider<FirebaseNotificationService>((ref) {
  return FirebaseNotificationService(ref);
});

final unreadCountProvider = FutureProvider<int>((ref) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null || user.userId == null) return 0;
  final result = await ref.watch(notificationRepositoryProvider).getUnreadCount(user.userId!);
  return result.unreadCount;
});

final notificationListProvider = AsyncNotifierProvider.family<NotificationList, List<NotificationModel>, NotificationType?>(
  (arg) => NotificationList(arg),
);

class NotificationList extends AsyncNotifier<List<NotificationModel>> {
  final NotificationType? arg;
  NotificationList(this.arg);

  void _invalidateSiblingLists() {
    if (arg != null) {
      ref.invalidate(notificationListProvider(null));
    }
    for (final tabType in NotificationType.filterTabs) {
      if (tabType != arg) {
        ref.invalidate(notificationListProvider(tabType));
      }
    }
  }

  @override
  FutureOr<List<NotificationModel>> build() async {
    final user = await ref.watch(authControllerProvider.future);
    if (user == null || user.userId == null) return [];
    return ref.watch(notificationRepositoryProvider).getNotifications(user.userId!, type: arg);
  }

  Future<void> fetchNextPage({int page = 0, int size = 20}) async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    state = await AsyncValue.guard(() async {
      final List<NotificationModel> currentList = state.value ?? [];
      final List<NotificationModel> newList = await ref.read(notificationRepositoryProvider).getNotifications(
        user.userId!,
        page: page,
        size: size,
        type: arg,
      );
      return [...currentList, ...newList];
    });
  }

  Future<void> markAsRead(String notificationId) async {
    await ref.read(notificationRepositoryProvider).markAsRead(notificationId);
    ref.invalidate(unreadCountProvider);

    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.map((NotificationModel n) {
          if (n.notificationId == notificationId) {
            return n.copyWith(isRead: true);
          }
          return n;
        }).toList(),
      );
    }
    _invalidateSiblingLists();
  }

  Future<void> markAllAsRead() async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    await ref.read(notificationRepositoryProvider).markAllAsRead(user.userId!);
    ref.invalidate(unreadCountProvider);

    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.map((NotificationModel n) => n.copyWith(isRead: true)).toList(),
      );
    }
    _invalidateSiblingLists();
  }

  Future<void> deleteNotification(String notificationId) async {
    await ref.read(notificationRepositoryProvider).deleteNotification(notificationId);
    ref.invalidate(unreadCountProvider);

    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!.where((NotificationModel n) => n.notificationId != notificationId).toList(),
      );
    }
    _invalidateSiblingLists();
  }
}

final notificationPreferencesProvider = AsyncNotifierProvider<NotificationPreferences, NotificationPreferenceModel>(
  NotificationPreferences.new,
);

class NotificationPreferences extends AsyncNotifier<NotificationPreferenceModel> {
  @override
  FutureOr<NotificationPreferenceModel> build() async {
    final user = await ref.watch(authControllerProvider.future);
    if (user == null || user.userId == null) throw Exception('User not logged in');
    return ref.watch(notificationRepositoryProvider).getPreferences(user.userId!);
  }

  Future<void> updatePreference(NotificationPreferenceModel preferences) async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    state = await AsyncValue.guard(() async {
      await ref.read(notificationRepositoryProvider).updatePreferences(user.userId!, preferences);
      return preferences;
    });
  }
}

final activityLogsProvider = AsyncNotifierProvider<ActivityLogs, List<ActivityLogModel>>(
  ActivityLogs.new,
);

class ActivityLogs extends AsyncNotifier<List<ActivityLogModel>> {
  @override
  FutureOr<List<ActivityLogModel>> build() async {
    final user = await ref.watch(authControllerProvider.future);
    if (user == null || user.userId == null) return [];
    return ref.watch(notificationRepositoryProvider).getActivityLogs(user.userId!);
  }

  Future<void> fetchNextPage({int page = 0, int size = 20}) async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    state = await AsyncValue.guard(() async {
      final List<ActivityLogModel> currentList = state.value ?? [];
      final List<ActivityLogModel> newList = await ref.read(notificationRepositoryProvider).getActivityLogs(
        user.userId!,
        page: page,
        size: size,
      );
      return [...currentList, ...newList];
    });
  }
}
