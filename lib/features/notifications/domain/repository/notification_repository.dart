import '../entities/notification_type.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/data/models/notification_preference_model.dart';
import 'package:locato/features/notifications/data/models/activity_log_model.dart';
import 'package:locato/features/notifications/data/models/device_token_model.dart';
import 'package:locato/features/notifications/data/models/unread_count_model.dart';

abstract class NotificationRepository {
  // Device Token Management
  Future<void> registerDeviceToken(String userId, String token, String deviceType);
  Future<DeviceTokenSyncResponseModel?> syncDeviceToken(String userId, String token, String deviceType);
  Future<List<DeviceTokenModel>> getDeviceTokens(String userId);
  Future<void> deactivateDeviceToken(String tokenId);
  Future<void> removeDeviceToken(String userId, String token);
  Future<bool> hasActiveTokens(String userId);
  Future<void> deleteAllDeviceTokens(String userId);

  // Notification Management
  Future<List<NotificationModel>> getNotifications(String userId, {int page = 0, int size = 20, NotificationType? type});
  Future<List<NotificationModel>> getUnreadNotifications(String userId, {int page = 0, int size = 20});
  Future<UnreadCountModel> getUnreadCount(String userId);
  Future<NotificationModel> getNotificationById(String notificationId);
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead(String userId);
  Future<void> deleteNotification(String notificationId);
  Future<bool> hasUnreadNotifications(String userId);
  
  // Notification Preferences
  Future<NotificationPreferenceModel> getPreferences(String userId);
  Future<void> updatePreferences(String userId, NotificationPreferenceModel preferences);
  Future<void> resetPreferences(String userId);
  Future<bool> checkPreference(String userId, NotificationType type);
  
  // Activity Logs
  Future<List<ActivityLogModel>> getActivityLogs(String userId, {int page = 0, int size = 20});
  Future<ActivityLogModel> getActivityLogById(String activityId);
  Future<int> getActivityCount(String userId);
  Future<void> deleteActivityLog(String activityId);


}
