import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'shop_provider.dart';

// 1. Search Query
final shopSearchQueryProvider =
    NotifierProvider<ShopSearchQuery, String>(ShopSearchQuery.new);

class ShopSearchQuery extends Notifier<String> {
  @override
  String build() => '';
  void updateQuery(String query) => state = query;
}

// 📍 User-adjustable Distance Radius Filter (in Kilometers)
final nearbyRadiusProvider =
    NotifierProvider<NearbyRadiusNotifier, double>(NearbyRadiusNotifier.new);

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
final shopControllerProvider =
    AsyncNotifierProvider<ShopController, List<Shop>>(ShopController.new);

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

// 2b. Unified Blended Feed (Matches Backend NearbyController GET /api/nearby/feed)
final nearbyFeedControllerProvider =
    AsyncNotifierProvider<NearbyFeedController, List<FeedItem>>(
        NearbyFeedController.new);

class NearbyFeedController extends AsyncNotifier<List<FeedItem>> {
  @override
  FutureOr<List<FeedItem>> build() async {
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return const [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    if (lat == null || lon == null) {
      return const [];
    }

    final radius = ref.watch(nearbyRadiusProvider);
    final repo = ref.watch(feedRepositoryProvider);

    return repo.getNearbyFeed(
      latitude: lat,
      longitude: lon,
      radiusKm: radius,
      limit: 50,
    );
  }

  Future<void> refresh() async {
    debugPrint('🔄 [FEED CTRL] Refreshing blended feed');
    ref.invalidateSelf();
    await future;
  }
}

// 3. Nearby Products (Derived from GET /api/nearby/feed when not searching)
final nearbyProductsControllerProvider =
    AsyncNotifierProvider<NearbyProductsController, List<dynamic>>(
        NearbyProductsController.new);

class NearbyProductsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final query = ref.watch(shopSearchQueryProvider);
    if (query.isEmpty) {
      final feed = await ref.watch(nearbyFeedControllerProvider.future);
      return feed
          .where((item) => item.itemType == FeedItemType.product)
          .map((item) => item.toNormalizedPayload())
          .toList();
    }

    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);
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
    if (ref.read(shopSearchQueryProvider).isEmpty) {
      await ref.read(nearbyFeedControllerProvider.notifier).refresh();
    } else {
      ref.invalidateSelf();
    }
    await future;
  }
}

// 4. Nearby Services (Derived from GET /api/nearby/feed when not searching)
final nearbyServicesControllerProvider =
    AsyncNotifierProvider<NearbyServicesController, List<dynamic>>(
        NearbyServicesController.new);

class NearbyServicesController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final query = ref.watch(shopSearchQueryProvider);
    if (query.isEmpty) {
      final feed = await ref.watch(nearbyFeedControllerProvider.future);
      return feed
          .where((item) => item.itemType == FeedItemType.service)
          .map((item) => item.toNormalizedPayload())
          .toList();
    }

    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);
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
    if (ref.read(shopSearchQueryProvider).isEmpty) {
      await ref.read(nearbyFeedControllerProvider.notifier).refresh();
    } else {
      ref.invalidateSelf();
    }
    await future;
  }
}

// 5. Nearby Reels (Derived from GET /api/nearby/feed when not searching)
final nearbyReelsControllerProvider =
    AsyncNotifierProvider<NearbyReelsController, List<dynamic>>(
        NearbyReelsController.new);

class NearbyReelsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final query = ref.watch(shopSearchQueryProvider);
    if (query.isEmpty) {
      final feed = await ref.watch(nearbyFeedControllerProvider.future);
      return feed
          .where((item) => item.itemType == FeedItemType.reel)
          .map((item) => item.toNormalizedPayload())
          .toList();
    }

    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);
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
    if (ref.read(shopSearchQueryProvider).isEmpty) {
      await ref.read(nearbyFeedControllerProvider.notifier).refresh();
    } else {
      ref.invalidateSelf();
    }
    await future;
  }
}
