import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/data/models/activity_log_model.dart';
import 'package:locato/features/notifications/data/models/device_token_model.dart';
import 'package:locato/features/notifications/data/models/notification_preference_model.dart';
import 'package:locato/features/notifications/data/models/unread_count_model.dart';

final notificationApiServiceProvider = Provider<NotificationApiService>((ref) {
  return NotificationApiService(ref.read(dioProvider));
});

class NotificationApiService {
  final Dio _dio;

  NotificationApiService(this._dio);

  // --- Device Token Management (/api/device-tokens) ---

  Future<void> registerDeviceToken(String userId, String token, String deviceType) async {
    if (userId.isEmpty || userId == 'null' || token.isEmpty) return;
    try {
      await _dio.post('/api/device-tokens/register', queryParameters: {
        'userId': userId,
        'deviceToken': token,
        'deviceType': deviceType,
      });
    } catch (_) {}
  }

  Future<DeviceTokenSyncResponseModel?> syncDeviceToken(String userId, String token, String deviceType) async {
    if (userId.isEmpty || userId == 'null' || token.isEmpty) return null;
    try {
      final response = await _dio.post('/api/device-tokens/sync', queryParameters: {
        'userId': userId,
        'deviceToken': token,
        'deviceType': deviceType,
      });
      final data = response.data?['data'] ?? response.data;
      if (data is Map) {
        return DeviceTokenSyncResponseModel.fromJson(Map<String, dynamic>.from(data));
      }
    } catch (e) {
      // Fallback or ignore exception
    }
    return null;
  }

  Future<List<DeviceTokenModel>> getDeviceTokens(String userId) async {
    final response = await _dio.get('/api/device-tokens/user/$userId');
    return (response.data['data'] as List).map((e) => DeviceTokenModel.fromJson(e)).toList();
  }

  Future<void> deactivateDeviceToken(String tokenId) async {
    await _dio.put('/api/device-tokens/deactivate/$tokenId');
  }

  Future<void> removeDeviceToken(String userId, String token) async {
    await _dio.delete('/api/device-tokens/remove', queryParameters: {
      'userId': userId,
      'deviceToken': token,
    });
  }

  Future<bool> hasActiveTokens(String userId) async {
    final response = await _dio.get('/api/device-tokens/has-active/$userId');
    return response.data['data'] as bool;
  }

  Future<void> deleteAllDeviceTokens(String userId) async {
    await _dio.delete('/api/device-tokens/user/$userId');
  }

  // --- Notification Management (/api/notifications) ---

  Future<List<NotificationModel>> getNotifications(String userId, {int page = 0, int size = 20, NotificationType? type}) async {
    try {
      final String path = type == null 
          ? '/api/notifications/user/$userId' 
          : '/api/notifications/user/$userId/type';
      
      final response = await _dio.get(path, queryParameters: {
        'page': page,
        'size': size,
        if (type != null) 'type': type.name,
      });

      final rawData = response.data?['data'] ?? response.data;
      List dataList = [];
      if (rawData is List) {
        dataList = rawData;
      } else if (rawData is Map) {
        if (rawData.containsKey('content') && rawData['content'] is List) {
          dataList = rawData['content'] as List;
        } else if (rawData.containsKey('notifications') && rawData['notifications'] is List) {
          dataList = rawData['notifications'] as List;
        }
      }

      return dataList.map((e) => NotificationModel.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } catch (_) {
      return [];
    }
  }

  Future<List<NotificationModel>> getUnreadNotifications(String userId, {int page = 0, int size = 20}) async {
    try {
      final response = await _dio.get('/api/notifications/unread/$userId', queryParameters: {
        'page': page,
        'size': size,
      });

      final rawData = response.data?['data'] ?? response.data;
      List dataList = [];
      if (rawData is List) {
        dataList = rawData;
      } else if (rawData is Map && rawData.containsKey('content') && rawData['content'] is List) {
        dataList = rawData['content'] as List;
      }

      return dataList.map((e) => NotificationModel.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } catch (_) {
      return [];
    }
  }

  Future<UnreadCountModel> getUnreadCount(String userId) async {
    try {
      final response = await _dio.get('/api/notifications/unread-count/$userId');
      final data = response.data?['data'] ?? response.data;
      if (data is Map) {
        return UnreadCountModel.fromJson(Map<String, dynamic>.from(data));
      } else if (data is num) {
        return UnreadCountModel(unreadCount: data.toInt(), totalCount: data.toInt());
      }
      return UnreadCountModel(unreadCount: 0, totalCount: 0);
    } catch (_) {
      return UnreadCountModel(unreadCount: 0, totalCount: 0);
    }
  }

  Future<NotificationModel> getNotificationById(String notificationId) async {
    final response = await _dio.get('/api/notifications/$notificationId');
    return NotificationModel.fromJson(response.data['data']);
  }

  Future<void> markAsRead(String notificationId) async {
    await _dio.put('/api/notifications/read/$notificationId');
  }

  Future<void> markAllAsRead(String userId) async {
    await _dio.put('/api/notifications/read-all/$userId');
  }

  Future<void> deleteNotification(String notificationId) async {
    await _dio.delete('/api/notifications/$notificationId');
  }

  Future<bool> hasUnreadNotifications(String userId) async {
    final response = await _dio.get('/api/notifications/has-unread/$userId');
    return response.data['data'] as bool;
  }

  // --- Notification Preferences (/api/preferences) ---

  Future<NotificationPreferenceModel> getPreferences(String userId) async {
    final response = await _dio.get('/api/preferences/$userId');
    return NotificationPreferenceModel.fromJson(response.data['data']);
  }

  Future<void> updatePreferences(String userId, NotificationPreferenceModel preferences) async {
    await _dio.put('/api/preferences/$userId', data: preferences.toJson());
  }

  Future<void> resetPreferences(String userId) async {
    await _dio.post('/api/preferences/reset/$userId');
  }

  Future<bool> checkPreference(String userId, NotificationType type) async {
    final response = await _dio.get('/api/preferences/$userId/check/${type.name}');
    return response.data['data'] as bool;
  }

  // --- Activity Logs (/api/activity-logs) ---

  Future<List<ActivityLogModel>> getActivityLogs(String userId, {int page = 0, int size = 20}) async {
    final response = await _dio.get('/api/activity-logs/user/$userId', queryParameters: {
      'page': page,
      'size': size,
    });
    return (response.data['data']['content'] as List).map((e) => ActivityLogModel.fromJson(e)).toList();
  }

  Future<ActivityLogModel> getActivityLogById(String activityId) async {
    final response = await _dio.get('/api/activity-logs/$activityId');
    return ActivityLogModel.fromJson(response.data['data']);
  }

  Future<int> getActivityCount(String userId) async {
    final response = await _dio.get('/api/activity-logs/count/$userId');
    return response.data['data'] as int;
  }

  Future<void> deleteActivityLog(String activityId) async {
    await _dio.delete('/api/activity-logs/$activityId');
  }
}
