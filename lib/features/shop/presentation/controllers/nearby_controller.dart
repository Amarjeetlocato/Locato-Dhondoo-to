import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'shop_provider.dart';

// 1. Search Query
final shopSearchQueryProvider = NotifierProvider<ShopSearchQuery, String>(ShopSearchQuery.new);

class ShopSearchQuery extends Notifier<String> {
  @override
  String build() => '';
  void updateQuery(String query) => state = query;
}

// 📍 User-adjustable Distance Radius Filter (in Kilometers)
final nearbyRadiusProvider = NotifierProvider<NearbyRadiusNotifier, double>(NearbyRadiusNotifier.new);

class NearbyRadiusNotifier extends Notifier<double> {
  bool _isManualSelection = false;
  bool get isManualSelection => _isManualSelection;

  @override
  double build() => 1.0;

  void setRadius(double radius, {bool isManual = true}) {
    _isManualSelection = isManual;
    state = radius;
  }

  void resetToAuto() {
    _isManualSelection = false;
    state = 1.0;
  }
}

// 2. Main Nearby Shop List (Matches Backend NearbyController GET /api/nearby/shops)
final shopControllerProvider = AsyncNotifierProvider<ShopController, List<Shop>>(ShopController.new);

class ShopController extends AsyncNotifier<List<Shop>> {
  @override
  FutureOr<List<Shop>> build() async {
    final userAsync = ref.watch(authControllerProvider);
    final userId = userAsync.value?.userId;

    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);

    final results = await repo.getNearbyShops(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      userId: userId,
      query: query,
    );

    return results;
  }

  Future<void> refresh() async {
    debugPrint('🔄 [SHOP CTRL] Refreshing shops');
    ref.invalidateSelf();
    await future;
  }
}

// 3. Nearby Products (Matches Backend NearbyController GET /api/nearby/products)
final nearbyProductsControllerProvider = AsyncNotifierProvider<NearbyProductsController, List<dynamic>>(NearbyProductsController.new);

class NearbyProductsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(productRepositoryProvider);

    final results = await repo.getProducts(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      query: query,
    );

    return results.map((p) => p.toJson()).toList();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 4. Nearby Services (Matches Backend NearbyController GET /api/nearby/services)
final nearbyServicesControllerProvider = AsyncNotifierProvider<NearbyServicesController, List<dynamic>>(NearbyServicesController.new);

class NearbyServicesController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(serviceRepositoryProvider);

    final results = await repo.getServices(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      query: query,
    );

    return results.map((s) => s.toJson()).toList();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 5. Nearby Reels (Matches Backend NearbyController GET /api/nearby/reels)
final nearbyReelsControllerProvider = AsyncNotifierProvider<NearbyReelsController, List<dynamic>>(NearbyReelsController.new);

class NearbyReelsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(reelsRepositoryProvider);

    final results = await repo.getReels(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      query: query,
    );

    return results.map((r) => r.toJson()).toList();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}
