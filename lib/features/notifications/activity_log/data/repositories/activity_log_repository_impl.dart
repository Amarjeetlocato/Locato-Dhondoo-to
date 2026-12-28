import 'package:dio/dio.dart';
import '../../domain/entities/activity_log_entity.dart';
import '../../domain/repositories/activity_log_repository.dart';

class ActivityLogRepositoryImpl implements ActivityLogRepository {
  final Dio _dio;

  ActivityLogRepositoryImpl(this._dio);

  @override
  Future<List<ActivityLogEntity>> getActivityLogs(
    String userId, {
    int page = 0,
    int size = 20,
  }) async {
    final response = await _dio.get(
      '/api/activity-logs/user/$userId',
      queryParameters: {'page': page, 'size': size},
    );
    final data = _extractData(response.data);
    final content = (data is Map && data['content'] is List)
        ? (data['content'] as List)
        : (data is List ? data : []);

    return content
        .whereType<Map>()
        .map((e) => ActivityLogEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<ActivityLogEntity> createActivityLog({
    required String userId,
    required String title,
    String? description,
  }) async {
    final response = await _dio.post(
      '/api/activity-logs',
      data: {
        'userId': userId,
        'title': title,
        'description': description,
      },
    );
    final data = _extractData(response.data);
    return ActivityLogEntity.fromJson(Map<String, dynamic>.from(data as Map));
  }

  dynamic _extractData(dynamic body) {
    if (body is Map && body.containsKey('data')) {
      return body['data'];
    }
    return body;
  }
}
