import 'package:dio/dio.dart';
import '../../domain/entities/device_token_entity.dart';
import '../../domain/repositories/device_token_repository.dart';

class DeviceTokenRepositoryImpl implements DeviceTokenRepository {
  final Dio _dio;

  DeviceTokenRepositoryImpl(this._dio);

  @override
  Future<DeviceTokenEntity> registerDeviceToken({
    required String userId,
    required String deviceToken,
    String? deviceType,
  }) async {
    final response = await _dio.post(
      '/api/device-tokens/register',
      data: {
        'userId': userId,
        'deviceToken': deviceToken,
        'deviceType': deviceType ?? 'ANDROID',
      },
    );
    final data = _extractData(response.data);
    return DeviceTokenEntity.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<DeviceTokenSyncResponseEntity> syncDeviceToken({
    required String userId,
    required String deviceToken,
    String? deviceType,
  }) async {
    final response = await _dio.post(
      '/api/device-tokens/sync',
      data: {
        'userId': userId,
        'deviceToken': deviceToken,
        'deviceType': deviceType ?? 'ANDROID',
      },
    );
    final data = _extractData(response.data);
    return DeviceTokenSyncResponseEntity.fromJson(
        Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<List<DeviceTokenEntity>> getActiveDeviceTokens(String userId) async {
    final response = await _dio.get('/api/device-tokens/user/$userId');
    final data = _extractData(response.data);
    final list = data is List ? data : [];
    return list
        .whereType<Map>()
        .map((e) => DeviceTokenEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> deactivateDeviceToken(String deviceTokenId) async {
    await _dio.put('/api/device-tokens/deactivate/$deviceTokenId');
  }

  @override
  Future<void> removeDeviceToken({
    required String userId,
    required String deviceToken,
  }) async {
    await _dio.delete(
      '/api/device-tokens/remove',
      queryParameters: {
        'userId': userId,
        'deviceToken': deviceToken,
      },
    );
  }

  @override
  Future<bool> hasActiveTokens(String userId) async {
    final response = await _dio.get('/api/device-tokens/has-active/$userId');
    final data = _extractData(response.data);
    return data == true;
  }

  @override
  Future<void> deleteAllTokensForUser(String userId) async {
    await _dio.delete('/api/device-tokens/user/$userId');
  }

  dynamic _extractData(dynamic body) {
    if (body is Map && body.containsKey('data')) {
      return body['data'];
    }
    return body;
  }
}
