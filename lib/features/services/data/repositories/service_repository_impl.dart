import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/services/domain/entities/service_model.dart';
import 'package:locato/features/services/domain/repositories/service_repository.dart';

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepositoryImpl(ref.watch(dioProvider));
});

class ServiceRepositoryImpl implements ServiceRepository {
  final Dio _dio;

  ServiceRepositoryImpl(this._dio);

  @override
  Future<List<ServiceModel>> getServices({
    String? businessId,
    double? lat,
    double? lon,
    double? radiusKm,
    String? query,
  }) async {
    final String url;
    final Map<String, dynamic> params = {};

    if (query != null && query.trim().isNotEmpty) {
      url = '/api/services/search/query';
      params['query'] = query.trim();
    } else if (businessId != null && businessId.isNotEmpty) {
      url = '/api/services/business/$businessId';
    } else if (lat != null && lon != null) {
      url = '/api/nearby/services';
      params['latitude'] = lat;
      params['longitude'] = lon;
      params['radiusKm'] = radiusKm ?? 1.0;
      params['limit'] = 50;
    } else {
      // Hyperlocal integrity: Do not fetch global catalog fallback when location is missing
      debugPrint(
          '📍 [SERVICE REPO] Coordinates null & no search query; returning [] to preserve local integrity');
      return [];
    }

    final res =
        await _dio.get(url, queryParameters: params.isNotEmpty ? params : null);
    final list = res.data is List ? res.data : (res.data['data'] ?? []);
    if (list is List) {
      return list
          .map((item) =>
              ServiceModel.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
    }
    return [];
  }

  @override
  Future<ServiceModel> getServiceDetail(String serviceId) async {
    final res = await _dio.get('/api/services/$serviceId');
    final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
    return ServiceModel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> addService(Map<String, dynamic> serviceData) async {
    await _dio.post('/api/services/create', data: serviceData);
  }

  @override
  Future<void> updateService(
      String serviceId, Map<String, dynamic> serviceData) async {
    await _dio.put('/api/services/$serviceId', data: serviceData);
  }

  @override
  Future<void> deleteService(String serviceId) async {
    await _dio.delete('/api/services/$serviceId');
  }
}
