import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

final reelsControllerProvider = AsyncNotifierProvider<ReelsController, List<Reel>>(ReelsController.new);

class ReelsController extends AsyncNotifier<List<Reel>> {
  @override
  FutureOr<List<Reel>> build() async {
    final location = ref.watch(locationServiceProvider);
    final radius = ref.watch(nearbyRadiusProvider);
    final search = ref.watch(shopSearchQueryProvider);
    final user = ref.watch(authControllerProvider).value;
    final repository = ref.read(shopRepositoryProvider);

    final List<dynamic> reelsData = await location.when(
      data: (pos) => repository.getReels(
        lat: pos?.latitude,
        lon: pos?.longitude,
        radiusKm: radius,
        query: search,
        userId: user?.userId,
      ),
      loading: () => repository.getReels(query: search, userId: user?.userId, radiusKm: radius),
      error: (err, stack) => repository.getReels(query: search, userId: user?.userId, radiusKm: radius),
    );

    return reelsData.map((json) {
      if (json is Map) {
        return Reel.fromJson(Map<String, dynamic>.from(json));
      }
      return Reel.fromJson(json as Map<String, dynamic>);
    }).toList();
  }

  Future<void> fetchMore() async {
    if (state.isLoading) return;
    ref.invalidateSelf();
  }

  Future<void> toggleLike(String reelId) async {
    // Optimistic UI updates could go here
  }
}
