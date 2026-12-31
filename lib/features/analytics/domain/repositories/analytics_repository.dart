import '../entities/analytics_summary.dart';
import '../entities/sale_item.dart';

abstract class AnalyticsRepository {
  Future<AnalyticsSummary> getSummary(String shopId, {String? dateFilter});
  Future<List<SaleItem>> getSales(String shopId,
      {String? dateFilter, int page = 0, int size = 20});
}
