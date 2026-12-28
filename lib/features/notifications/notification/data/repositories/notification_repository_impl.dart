import 'package:dio/dio.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final Dio _dio;

  NotificationRepositoryImpl(this._dio);

  @override
  Future<List<NotificationEntity>> getUserNotifications(
    String userId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/notifications/user/$userId',
      queryParameters: {'page': page, 'size': size},
    );
    final data = _extractData(response.data);
    final content = (data is Map && data['content'] is List)
        ? (data['content'] as List)
        : (data is List ? data : []);

    return content
        .whereType<Map>()
        .map((e) => NotificationEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<List<NotificationEntity>> getUnreadNotifications(
    String userId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/notifications/unread/$userId',
      queryParameters: {'page': page, 'size': size},
    );
    final data = _extractData(response.data);
    final content = (data is Map && data['content'] is List)
        ? (data['content'] as List)
        : (data is List ? data : []);

    return content
        .whereType<Map>()
        .map((e) => NotificationEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<List<NotificationEntity>> getNotificationsByType(
    String userId,
    String type, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/notifications/user/$userId/type',
      queryParameters: {'type': type, 'page': page, 'size': size},
    );
    final data = _extractData(response.data);
    final content = (data is Map && data['content'] is List)
        ? (data['content'] as List)
        : (data is List ? data : []);

    return content
        .whereType<Map>()
        .map((e) => NotificationEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<NotificationEntity> getNotificationById(String notificationId) async {
    final response = await _dio.get('/api/notifications/$notificationId');
    final data = _extractData(response.data);
    return NotificationEntity.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<UnreadCountEntity> getUnreadCount(String userId) async {
    final response = await _dio.get('/api/notifications/unread-count/$userId');
    final data = _extractData(response.data);
    return UnreadCountEntity.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<NotificationEntity> markAsRead(String notificationId) async {
    final response = await _dio.put('/api/notifications/read/$notificationId');
    final data = _extractData(response.data);
    return NotificationEntity.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> markAllAsRead(String userId) async {
    await _dio.put('/api/notifications/read-all/$userId');
  }

  @override
  Future<void> deleteNotification(String notificationId) async {
    await _dio.delete('/api/notifications/$notificationId');
  }

  @override
  Future<bool> hasUnreadNotifications(String userId) async {
    final response = await _dio.get('/api/notifications/has-unread/$userId');
    final data = _extractData(response.data);
    if (data is bool) return data;
    return data == true;
  }

  @override
  Future<NotificationPreferencesEntity> getPreferences(String userId) async {
    final response = await _dio.get('/api/preferences/$userId');
    final data = _extractData(response.data);
    return NotificationPreferencesEntity.fromJson(
        Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<NotificationPreferencesEntity> updatePreferences(
    String userId,
    NotificationPreferencesEntity preferences,
  ) async {
    final response = await _dio.put(
      '/api/preferences/$userId',
      data: preferences.toJson(),
    );
    final data = _extractData(response.data);
    return NotificationPreferencesEntity.fromJson(
        Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<NotificationPreferencesEntity> resetPreferences(String userId) async {
    final response = await _dio.post('/api/preferences/reset/$userId');
    final data = _extractData(response.data);
    return NotificationPreferencesEntity.fromJson(
        Map<String, dynamic>.from(data as Map));
  }

  dynamic _extractData(dynamic body) {
    if (body is Map && body.containsKey('data')) {
      return body['data'];
    }
    return body;
  }
}
