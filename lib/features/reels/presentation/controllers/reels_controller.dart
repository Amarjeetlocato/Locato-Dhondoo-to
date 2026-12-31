import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/domain/entities/reel_like.dart';
import 'package:locato/features/reels/domain/entities/reel_comment.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

export 'package:locato/features/reels/domain/entities/reel.dart';
export 'package:locato/features/reels/domain/entities/reel_like.dart';
export 'package:locato/features/reels/domain/entities/reel_comment.dart';

enum ReelFeedFilter { all, reels, status }

class ReelFeedFilterNotifier extends Notifier<ReelFeedFilter> {
  @override
  ReelFeedFilter build() => ReelFeedFilter.all;

  void setFilter(ReelFeedFilter filter) => state = filter;
}

final reelFeedFilterProvider =
    NotifierProvider<ReelFeedFilterNotifier, ReelFeedFilter>(
  ReelFeedFilterNotifier.new,
);

final blendedReelsFeedProvider = FutureProvider<List<dynamic>>((ref) async {
  final filter = ref.watch(reelFeedFilterProvider);
  final location = ref.watch(locationServiceProvider);
  final radius = ref.watch(nearbyRadiusProvider);

  if (filter == ReelFeedFilter.reels) {
    return ref.watch(reelsControllerProvider.future);
  }

  final pos = location.value;
  final lat = pos?.latitude ?? 28.6139;
  final lng = pos?.longitude ?? 77.2090;

  final feedItems = await ref.read(feedRepositoryProvider).getNearbyFeed(
        latitude: lat,
        longitude: lng,
        radiusKm: radius,
        limit: 30,
      );

  if (filter == ReelFeedFilter.status) {
    return feedItems
        .where((i) => i.itemType == FeedItemType.dailyStatus)
        .toList();
  }

  return feedItems;
});

// ================= READ (GET ALL & NEARBY) =================
// Matches Backend ReelController GET /api/reels & /api/nearby/reels
final reelsControllerProvider =
    AsyncNotifierProvider<ReelsController, List<Reel>>(ReelsController.new);

class ReelsController extends AsyncNotifier<List<Reel>> {
  @override
  FutureOr<List<Reel>> build() async {
    final location = ref.watch(locationServiceProvider);
    final radius = ref.watch(nearbyRadiusProvider);
    final search = ref.watch(shopSearchQueryProvider);
    final repository = ref.read(reelsRepositoryProvider);

    return location.when(
      data: (pos) => repository.getReels(
        lat: pos?.latitude,
        lon: pos?.longitude,
        radiusKm: radius,
        query: search,
      ),
      loading: () => repository.getReels(query: search, radiusKm: radius),
      error: (err, stack) =>
          repository.getReels(query: search, radiusKm: radius),
    );
  }

  Future<void> fetchMore() async {
    if (state.isLoading) return;
    ref.invalidateSelf();
  }
}

// ================= READ (GET BY ID) =================
// Matches Backend ReelController GET /api/reels/{reelId}
final reelDetailProvider =
    FutureProvider.family<Reel?, String>((ref, id) async {
  return ref.watch(reelsRepositoryProvider).getReelById(id);
});

final reelEntityProvider =
    FutureProvider.family<Reel?, String>((ref, id) async {
  return ref.watch(reelsRepositoryProvider).getReelById(id);
});

// ================= READ (GET BY BUSINESS) =================
// Matches Backend ReelController GET /api/businesses/{businessId}/reels
final businessReelsProvider =
    FutureProvider.family<List<Reel>, String>((ref, businessId) async {
  return ref.watch(reelsRepositoryProvider).getBusinessReels(businessId);
});

// ================= SEARCH =================
// Matches Backend ReelController GET /api/reels?query={query}
final searchReelsProvider =
    FutureProvider.family<List<Reel>, String>((ref, query) async {
  return ref.watch(reelsRepositoryProvider).getReels(query: query);
});

// ================= REEL LIKES CONTROLLER =================
// Matches Backend ReelLikeController POST /api/users/{userId}/reels/{reelId}/like
final reelLikesProvider =
    AsyncNotifierProvider.family<ReelLikesNotifier, ReelLike, String>(
  (arg) => ReelLikesNotifier(arg),
);

class ReelLikesNotifier extends AsyncNotifier<ReelLike> {
  final String arg;
  ReelLikesNotifier(this.arg);

  @override
  FutureOr<ReelLike> build() async {
    final reelId = arg;
    final user = ref.watch(authControllerProvider).value;
    final repo = ref.read(reelsRepositoryProvider);
    final userId = user?.userId ?? user?.email ?? '';

    if (userId.isEmpty) {
      final count = await repo.getLikeCount(reelId);
      return ReelLike(
          reelId: reelId, totalLikes: count, likedByCurrentUser: false);
    }

    final isLiked = await repo.isLiked(userId, reelId);
    final count = await repo.getLikeCount(reelId);
    return ReelLike(
        reelId: reelId, totalLikes: count, likedByCurrentUser: isLiked);
  }

  Future<void> toggleLike() async {
    final user = ref.read(authControllerProvider).value;
    final userId = user?.userId ?? user?.email ?? '';
    if (userId.isEmpty) return;

    final current = state.value;
    if (current != null) {
      // Optimistic UI Update
      final nextLiked = !current.likedByCurrentUser;
      final nextCount = nextLiked
          ? current.totalLikes + 1
          : (current.totalLikes > 0 ? current.totalLikes - 1 : 0);
      state = AsyncValue.data(current.copyWith(
          likedByCurrentUser: nextLiked, totalLikes: nextCount));
    }

    try {
      final updated =
          await ref.read(reelsRepositoryProvider).toggleLike(userId, arg);
      state = AsyncValue.data(updated);
      ref.invalidate(reelsControllerProvider);
    } catch (e) {
      if (current != null) state = AsyncValue.data(current);
    }
  }
}

// ================= REEL COMMENTS CONTROLLER =================
// Matches Backend ReelCommentController GET & POST /api/reels/{reelId}/comments
final reelCommentsProvider = AsyncNotifierProvider.family<ReelCommentsNotifier,
    List<ReelComment>, String>(
  (arg) => ReelCommentsNotifier(arg),
);

class ReelCommentsNotifier extends AsyncNotifier<List<ReelComment>> {
  final String arg;
  ReelCommentsNotifier(this.arg);

  @override
  FutureOr<List<ReelComment>> build() async {
    return ref.read(reelsRepositoryProvider).getComments(arg);
  }

  Future<void> addComment(String comment) async {
    final user = ref.read(authControllerProvider).value;
    final userId = user?.userId ?? user?.email ?? '';
    if (userId.isEmpty || comment.trim().isEmpty) return;

    final newComment = await ref
        .read(reelsRepositoryProvider)
        .addComment(userId, arg, comment.trim());
    state = AsyncValue.data([newComment, ...(state.value ?? [])]);
  }

  Future<void> updateComment(String commentId, String newComment) async {
    final user = ref.read(authControllerProvider).value;
    final userId = user?.userId ?? user?.email ?? '';
    if (userId.isEmpty || newComment.trim().isEmpty) return;

    final updated = await ref
        .read(reelsRepositoryProvider)
        .updateComment(userId, commentId, arg, newComment.trim());
    state = AsyncValue.data((state.value ?? [])
        .map((c) => c.commentId == commentId ? updated : c)
        .toList());
  }

  Future<void> deleteComment(String commentId) async {
    final user = ref.read(authControllerProvider).value;
    final userId = user?.userId ?? user?.email ?? '';
    if (userId.isEmpty) return;

    await ref.read(reelsRepositoryProvider).deleteComment(userId, commentId);
    state = AsyncValue.data(
        (state.value ?? []).where((c) => c.commentId != commentId).toList());
  }
}

// ================= CRUD CONTROLLER =================
// Matches Backend ReelController POST / PUT / DELETE /api/reels
final reelManagementControllerProvider =
    NotifierProvider<ReelManagementController, AsyncValue<void>>(
        ReelManagementController.new);

class ReelManagementController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  // CREATE (POST /api/reels/create)
  Future<void> createReel({
    required String title,
    required String videoUrl,
    String? thumbnail,
    String? caption,
    String? shopId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final user = ref.read(authControllerProvider).value;
      final bId = shopId ?? user?.userId ?? '';
      await ref.read(reelsRepositoryProvider).createReel(bId, {
        'businessId': bId,
        'reelTitle': title,
        'reelVideo': videoUrl,
        'reelThumbnail': thumbnail ?? '',
        'reelDescription': caption ?? '',
      });
      _invalidateRelatedProviders(bId);
    });
  }

  // UPDATE (PUT /api/reels/{reelId})
  Future<void> updateReel({
    required String id,
    required String title,
    required String videoUrl,
    String? thumbnail,
    String? caption,
    String? shopId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(reelsRepositoryProvider).updateReel(id, {
        'reelId': id,
        'businessId': shopId,
        'reelTitle': title,
        'reelVideo': videoUrl,
        'reelThumbnail': thumbnail ?? '',
        'reelDescription': caption ?? '',
      });
      _invalidateRelatedProviders(shopId, reelId: id);
    });
  }

  // DELETE (DELETE /api/reels/{reelId})
  Future<void> deleteReel(String reelId, {String? shopId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(reelsRepositoryProvider).deleteReel(reelId);
      _invalidateRelatedProviders(shopId, reelId: reelId);
    });
  }

  void _invalidateRelatedProviders(String? shopId, {String? reelId}) {
    ref.invalidate(nearbyReelsControllerProvider);
    ref.invalidate(reelsControllerProvider);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    if (shopId != null && shopId.isNotEmpty) {
      ref.invalidate(businessReelsProvider(shopId));
      ref.invalidate(shopDetailControllerProvider(shopId));
    }
    if (reelId != null && reelId.isNotEmpty) {
      ref.invalidate(reelDetailProvider(reelId));
      ref.invalidate(reelEntityProvider(reelId));
    }
  }
}
