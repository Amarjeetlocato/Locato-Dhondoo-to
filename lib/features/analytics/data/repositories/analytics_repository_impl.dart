import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/analytics/domain/entities/analytics_summary.dart';
import 'package:locato/features/analytics/domain/entities/sale_item.dart';
import 'package:locato/features/analytics/domain/repositories/analytics_repository.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepositoryImpl(ref.watch(dioProvider));
});

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final Dio _dio;

  AnalyticsRepositoryImpl(this._dio);

  @override
  Future<AnalyticsSummary> getSummary(String shopId,
      {String? dateFilter}) async {
    final response =
        await _dio.get('/api/analytics/summary/$shopId', queryParameters: {
      if (dateFilter != null) 'date': dateFilter,
    });

    final data = response.data;
    if (data is Map) {
      return AnalyticsSummary.fromJson(Map<String, dynamic>.from(data));
    }
    return AnalyticsSummary.empty();
  }

  @override
  Future<List<SaleItem>> getSales(String shopId,
      {String? dateFilter, int page = 0, int size = 20}) async {
    final response =
        await _dio.get('/api/analytics/sales/$shopId', queryParameters: {
      if (dateFilter != null) 'date': dateFilter,
      'page': page,
      'size': size,
    });

    final rawData = response.data;
    List dataList = [];
    if (rawData is List) {
      dataList = rawData;
    } else if (rawData is Map) {
      dataList =
          rawData['content'] ?? rawData['data'] ?? rawData['sales'] ?? [];
    }

    return dataList
        .map((e) => SaleItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
}
