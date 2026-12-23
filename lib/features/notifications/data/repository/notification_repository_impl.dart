import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/features/notifications/domain/repository/notification_repository.dart';
import 'package:locato/features/notifications/data/datasource/notification_api_service.dart';
import 'package:locato/features/notifications/data/models/activity_log_model.dart';
import 'package:locato/features/notifications/data/models/device_token_model.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/data/models/notification_preference_model.dart';
import 'package:locato/features/notifications/data/models/unread_count_model.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(ref.read(notificationApiServiceProvider));
});

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationApiService _apiService;

  NotificationRepositoryImpl(this._apiService);

  // Device Token Management
  @override
  Future<void> registerDeviceToken(String userId, String token, String deviceType) async {
    int retries = 3;
    while (retries > 0) {
      try {
        await _apiService.registerDeviceToken(userId, token, deviceType);
        return; // Success
      } catch (e) {
        retries--;
        if (retries == 0) rethrow;
        await Future.delayed(Duration(seconds: 2 * (3 - retries))); // Exponential backoff
      }
    }
  }

  @override
  Future<DeviceTokenSyncResponseModel?> syncDeviceToken(String userId, String token, String deviceType) async {
    int retries = 3;
    while (retries > 0) {
      try {
        return await _apiService.syncDeviceToken(userId, token, deviceType);
      } catch (e) {
        retries--;
        if (retries == 0) rethrow;
        await Future.delayed(Duration(seconds: 2 * (3 - retries)));
      }
    }
    return null;
  }

  @override
  Future<List<DeviceTokenModel>> getDeviceTokens(String userId) async {
    return _apiService.getDeviceTokens(userId);
  }

  @override
  Future<void> deactivateDeviceToken(String tokenId) async {
    await _apiService.deactivateDeviceToken(tokenId);
  }

  @override
  Future<void> removeDeviceToken(String userId, String token) async {
    await _apiService.removeDeviceToken(userId, token);
  }

  @override
  Future<bool> hasActiveTokens(String userId) async {
    return _apiService.hasActiveTokens(userId);
  }

  @override
  Future<void> deleteAllDeviceTokens(String userId) async {
    await _apiService.deleteAllDeviceTokens(userId);
  }

  // Notification Management
  @override
  Future<List<NotificationModel>> getNotifications(String userId, {int page = 0, int size = 20, NotificationType? type}) async {
    return _apiService.getNotifications(userId, page: page, size: size, type: type);
  }

  @override
  Future<List<NotificationModel>> getUnreadNotifications(String userId, {int page = 0, int size = 20}) async {
    return _apiService.getUnreadNotifications(userId, page: page, size: size);
  }

  @override
  Future<UnreadCountModel> getUnreadCount(String userId) async {
    final result = await _apiService.getUnreadCount(userId);
    return result;
  }

  @override
  Future<NotificationModel> getNotificationById(String notificationId) async {
    return _apiService.getNotificationById(notificationId);
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await _apiService.markAsRead(notificationId);
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    await _apiService.markAllAsRead(userId);
  }

  @override
  Future<void> deleteNotification(String notificationId) async {
    await _apiService.deleteNotification(notificationId);
  }

  @override
  Future<bool> hasUnreadNotifications(String userId) async {
    return _apiService.hasUnreadNotifications(userId);
  }

  // Notification Preferences
  @override
  Future<NotificationPreferenceModel> getPreferences(String userId) async {
    return _apiService.getPreferences(userId);
  }

  @override
  Future<void> updatePreferences(String userId, NotificationPreferenceModel preferences) async {
    await _apiService.updatePreferences(userId, preferences);
  }

  @override
  Future<void> resetPreferences(String userId) async {
    await _apiService.resetPreferences(userId);
  }

  @override
  Future<bool> checkPreference(String userId, NotificationType type) async {
    return _apiService.checkPreference(userId, type);
  }

  // Activity Logs
  @override
  Future<List<ActivityLogModel>> getActivityLogs(String userId, {int page = 0, int size = 20}) async {
    return _apiService.getActivityLogs(userId, page: page, size: size);
  }

  @override
  Future<ActivityLogModel> getActivityLogById(String activityId) async {
    return _apiService.getActivityLogById(activityId);
  }

  @override
  Future<int> getActivityCount(String userId) async {
    return _apiService.getActivityCount(userId);
  }

  @override
  Future<void> deleteActivityLog(String activityId) async {
    await _apiService.deleteActivityLog(activityId);
  }
}
