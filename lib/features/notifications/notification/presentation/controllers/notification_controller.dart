import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/entities/notification_type.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../data/repositories/notification_repository_impl.dart';
import '../../../services/notification_action_executor.dart';
import '../../../services/notification_action_executor_impl.dart';
import '../../../services/notification_action_handler.dart';

typedef NotificationModel = NotificationEntity;
typedef NotificationPreferenceModel = NotificationPreferencesEntity;

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return NotificationRepositoryImpl(dio);
});

final notificationActionExecutorProvider =
    Provider<NotificationActionExecutor>((ref) {
  return NotificationActionExecutorImpl();
});

final notificationActionHandlerProvider =
    Provider<NotificationActionHandler>((ref) {
  return NotificationActionHandler(
      ref.read(notificationActionExecutorProvider));
});

final unreadCountProvider = FutureProvider<int>((ref) async {
  final user = await ref.watch(authControllerProvider.future);
  if (user == null || user.userId == null) return 0;
  final result = await ref
      .watch(notificationRepositoryProvider)
      .getUnreadCount(user.userId!);
  return result.unreadCount;
});

final notificationListProvider = AsyncNotifierProvider.family<NotificationList,
    List<NotificationModel>, NotificationType?>(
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
    if (arg != null) {
      return ref
          .watch(notificationRepositoryProvider)
          .getNotificationsByType(user.userId!, arg!.name);
    }
    return ref
        .watch(notificationRepositoryProvider)
        .getUserNotifications(user.userId!);
  }

  Future<void> fetchNextPage({int page = 0, int size = 20}) async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    state = await AsyncValue.guard(() async {
      final List<NotificationModel> currentList = state.value ?? [];
      final List<NotificationModel> newList = arg != null
          ? await ref
              .read(notificationRepositoryProvider)
              .getNotificationsByType(user.userId!, arg!.name,
                  page: page, size: size)
          : await ref
              .read(notificationRepositoryProvider)
              .getUserNotifications(user.userId!, page: page, size: size);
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
        state.value!
            .map((NotificationModel n) => n.copyWith(isRead: true))
            .toList(),
      );
    }
    _invalidateSiblingLists();
  }

  Future<void> deleteNotification(String notificationId) async {
    await ref
        .read(notificationRepositoryProvider)
        .deleteNotification(notificationId);
    ref.invalidate(unreadCountProvider);

    if (state.hasValue) {
      state = AsyncValue.data(
        state.value!
            .where((NotificationModel n) => n.notificationId != notificationId)
            .toList(),
      );
    }
    _invalidateSiblingLists();
  }
}

final notificationPreferencesProvider =
    AsyncNotifierProvider<NotificationPreferences, NotificationPreferenceModel>(
  NotificationPreferences.new,
);

class NotificationPreferences
    extends AsyncNotifier<NotificationPreferenceModel> {
  @override
  FutureOr<NotificationPreferenceModel> build() async {
    final user = await ref.watch(authControllerProvider.future);
    if (user == null || user.userId == null)
      throw Exception('User not logged in');
    return ref
        .watch(notificationRepositoryProvider)
        .getPreferences(user.userId!);
  }

  Future<void> updatePreference(NotificationPreferenceModel preferences) async {
    final user = await ref.read(authControllerProvider.future);
    if (user == null || user.userId == null) return;

    state = await AsyncValue.guard(() async {
      await ref
          .read(notificationRepositoryProvider)
          .updatePreferences(user.userId!, preferences);
      return preferences;
    });
  }
}

class NotificationState {
  final bool isLoading;
  final List<NotificationEntity> notifications;
  final UnreadCountEntity? unreadCount;
  final NotificationPreferencesEntity? preferences;
  final String? error;

  const NotificationState({
    this.isLoading = false,
    this.notifications = const [],
    this.unreadCount,
    this.preferences,
    this.error,
  });

  NotificationState copyWith({
    bool? isLoading,
    List<NotificationEntity>? notifications,
    UnreadCountEntity? unreadCount,
    NotificationPreferencesEntity? preferences,
    String? error,
  }) {
    return NotificationState(
      isLoading: isLoading ?? this.isLoading,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      preferences: preferences ?? this.preferences,
      error: error ?? this.error,
    );
  }
}

final notificationControllerProvider =
    NotifierProvider.family<NotificationController, NotificationState, String>(
  (userId) => NotificationController(userId),
);

class NotificationController extends Notifier<NotificationState> {
  final String userId;

  NotificationController(this.userId);

  @override
  NotificationState build() {
    loadNotifications();
    loadUnreadCount();
    return const NotificationState();
  }

  Future<void> loadNotifications({int page = 0, int size = 20}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(notificationRepositoryProvider);
      final list =
          await repo.getUserNotifications(userId, page: page, size: size);
      state = state.copyWith(isLoading: false, notifications: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadUnreadCount() async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      final count = await repo.getUnreadCount(userId);
      state = state.copyWith(unreadCount: count);
    } catch (_) {}
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      final updated = await repo.markAsRead(notificationId);
      final list = state.notifications.map((n) {
        return n.notificationId == notificationId ? updated : n;
      }).toList();
      state = state.copyWith(notifications: list);
      loadUnreadCount();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      await repo.markAllAsRead(userId);
      final list =
          state.notifications.map((n) => n.copyWith(isRead: true)).toList();
      state = state.copyWith(notifications: list);
      loadUnreadCount();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      await repo.deleteNotification(notificationId);
      final list = state.notifications
          .where((n) => n.notificationId != notificationId)
          .toList();
      state = state.copyWith(notifications: list);
      loadUnreadCount();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadPreferences() async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      final prefs = await repo.getPreferences(userId);
      state = state.copyWith(preferences: prefs);
    } catch (_) {}
  }

  Future<void> updatePreferences(
      NotificationPreferencesEntity preferences) async {
    try {
      final repo = ref.read(notificationRepositoryProvider);
      final updated = await repo.updatePreferences(userId, preferences);
      state = state.copyWith(preferences: updated);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}
