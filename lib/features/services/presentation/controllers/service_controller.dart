import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/services/domain/entities/service_model.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

// ================= READ (GET BY ID) =================
// Matches Backend ServiceController GET /api/services/{serviceId}
final serviceDetailProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, id) async {
  final service =
      await ref.watch(serviceRepositoryProvider).getServiceDetail(id);
  return service?.toJson() ?? {};
});

final serviceEntityProvider =
    FutureProvider.family<ServiceModel?, String>((ref, id) async {
  return ref.watch(serviceRepositoryProvider).getServiceDetail(id);
});

// ================= READ (GET BY BUSINESS) =================
// Matches Backend ServiceController GET /api/services/business/{businessId}
final businessServicesProvider =
    FutureProvider.family<List<ServiceModel>, String>((ref, businessId) async {
  return ref
      .watch(serviceRepositoryProvider)
      .getServices(businessId: businessId);
});

// ================= SEARCH =================
// Matches Backend ServiceController GET /api/services/search/query?query={query}
final searchServicesProvider =
    FutureProvider.family<List<ServiceModel>, String>((ref, query) async {
  return ref.watch(serviceRepositoryProvider).getServices(query: query);
});

// ================= CRUD CONTROLLER =================
// Matches Backend ServiceController POST / PUT / DELETE /api/services
final serviceControllerProvider =
    NotifierProvider<ServiceController, AsyncValue<void>>(
        ServiceController.new);

class ServiceController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  // CREATE (POST /api/services)
  Future<void> createService({
    required String name,
    required double price,
    String? duration,
    String? description,
    String? thumbnailUrl,
    String? promoVideoUrl,
    String? suggestion,
    dynamic badges,
    String? visibility,
    String? shopId,
    String? orderType,
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRepositoryProvider).addService({
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
        'visibility': visibility ?? 'PUBLIC',
        'orderType': orderType ?? 'STANDARD',
        'category': category ?? 'General',
      });
      _invalidateRelatedProviders(shopId);
    });
  }

  // UPDATE (PUT /api/services/{serviceId})
  Future<void> updateService({
    required String id,
    required String name,
    required double price,
    String? duration,
    String? description,
    String? thumbnailUrl,
    String? promoVideoUrl,
    String? suggestion,
    dynamic badges,
    String? visibility,
    String? shopId,
    String? orderType,
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRepositoryProvider).updateService(id, {
        'serviceId': id,
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
        'visibility': visibility ?? 'PUBLIC',
        'orderType': orderType ?? 'STANDARD',
        'category': category ?? 'General',
      });
      _invalidateRelatedProviders(shopId, serviceId: id);
    });
  }

  // DELETE (DELETE /api/services/{serviceId})
  Future<void> deleteService(String serviceId, {String? shopId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(serviceRepositoryProvider).deleteService(serviceId);
      _invalidateRelatedProviders(shopId, serviceId: serviceId);
    });
  }

  void _invalidateRelatedProviders(String? shopId, {String? serviceId}) {
    ref.invalidate(nearbyServicesControllerProvider);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    if (shopId != null && shopId.isNotEmpty) {
      ref.invalidate(businessServicesProvider(shopId));
      ref.invalidate(shopDetailControllerProvider(shopId));
    }
    if (serviceId != null && serviceId.isNotEmpty) {
      ref.invalidate(serviceDetailProvider(serviceId));
      ref.invalidate(serviceEntityProvider(serviceId));
    }
  }
}
