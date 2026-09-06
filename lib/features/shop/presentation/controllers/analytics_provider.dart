import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/analytics_summary.dart';
import '../../domain/entities/sale_item.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../../data/repositories/analytics_repository_impl.dart';
import '../../../../core/api/api_client.dart';
import 'shop_provider.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepositoryImpl(ref.watch(dioProvider));
});

final analyticsFilterProvider = NotifierProvider<AnalyticsFilter, String>(AnalyticsFilter.new);

class AnalyticsFilter extends Notifier<String> {
  @override
  String build() => 'today';
  void setFilter(String filter) => state = filter;
}

final analyticsSummaryProvider = FutureProvider<AnalyticsSummary>((ref) async {
  final filter = ref.watch(analyticsFilterProvider);
  final dashboard = await ref.watch(shopkeeperDashboardControllerProvider.future);
  final shopId = dashboard['shopId']?.toString();
  
  if (shopId == null) return AnalyticsSummary.empty();
  
  return ref.watch(analyticsRepositoryProvider).getSummary(shopId, dateFilter: filter);
});

final analyticsSalesProvider = AsyncNotifierProvider<AnalyticsSalesNotifier, List<SaleItem>>(
  AnalyticsSalesNotifier.new,
);

class AnalyticsSalesNotifier extends AsyncNotifier<List<SaleItem>> {
  int _currentPage = 0;
  bool _hasMore = true;

  @override
  Future<List<SaleItem>> build() async {
    final filter = ref.watch(analyticsFilterProvider);
    final dashboard = await ref.watch(shopkeeperDashboardControllerProvider.future);
    final shopId = dashboard['shopId']?.toString();
    
    if (shopId == null) return [];
    
    _currentPage = 0;
    _hasMore = true;
    
    return ref.watch(analyticsRepositoryProvider).getSales(shopId, dateFilter: filter, page: _currentPage);
  }

  Future<void> fetchNextPage() async {
    if (!_hasMore || state.isLoading) return;
    
    final filter = ref.read(analyticsFilterProvider);
    final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
    final shopId = dashboard?['shopId']?.toString();
    
    if (shopId == null) return;

    _currentPage++;
    
    final nextList = await ref.read(analyticsRepositoryProvider).getSales(
      shopId, 
      dateFilter: filter, 
      page: _currentPage
    );

    if (nextList.isEmpty) {
      _hasMore = false;
      return;
    }

    state = AsyncValue.data([...(state.value ?? []), ...nextList]);
  }
}
