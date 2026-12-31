import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> getUserNotifications(String userId,
      {int page = 0, int size = 20});
  Future<List<NotificationEntity>> getUnreadNotifications(String userId,
      {int page = 0, int size = 20});
  Future<List<NotificationEntity>> getNotificationsByType(
      String userId, String type,
      {int page = 0, int size = 20});
  Future<NotificationEntity> getNotificationById(String notificationId);
  Future<UnreadCountEntity> getUnreadCount(String userId);
  Future<NotificationEntity> markAsRead(String notificationId);
  Future<void> markAllAsRead(String userId);
  Future<void> deleteNotification(String notificationId);
  Future<bool> hasUnreadNotifications(String userId);

  Future<NotificationPreferencesEntity> getPreferences(String userId);
  Future<NotificationPreferencesEntity> updatePreferences(
      String userId, NotificationPreferencesEntity preferences);
  Future<NotificationPreferencesEntity> resetPreferences(String userId);
}
