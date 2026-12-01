import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import '../controllers/shop_provider.dart';

class ShopFollowState {
  final bool isLoading;
  final bool following;
  final int followersCount;
  final String? error;

  ShopFollowState({
    this.isLoading = false,
    this.following = false,
    this.followersCount = 0,
    this.error,
  });

  ShopFollowState copyWith({
    bool? isLoading,
    bool? following,
    int? followersCount,
    String? error,
  }) {
    return ShopFollowState(
      isLoading: isLoading ?? this.isLoading,
      following: following ?? this.following,
      followersCount: followersCount ?? this.followersCount,
      error: error,
    );
  }
}

class ShopFollowController extends Notifier<ShopFollowState> {
  final String shopId;
  ShopFollowController(this.shopId);

  @override
  ShopFollowState build() {
    final user = ref.watch(authControllerProvider).value;
    
    // Read cached shop detail snapshot instead of watching it synchronously,
    // preventing TickerMode-resume flush() from triggering cross-provider
    // invalidateSelf() during widget build.
    final shopDetail = ref.read(shopDetailControllerProvider(shopId)).value;
    
    if (shopDetail != null) {
      if (user != null && user.userId != null) {
        Future.microtask(() {
          if (ref.mounted) loadStatus(user.userId!);
        });
      }
      
      return ShopFollowState(
        following: shopDetail['isFollowing'] ?? false,
        followersCount: (shopDetail['followerCount'] ?? 0).toInt(),
      );
    }

    if (user != null && user.userId != null) {
      Future.microtask(() {
        if (ref.mounted) loadStatus(user.userId!);
      });
    }

    return ShopFollowState();
  }

  Future<void> loadStatus(String userId) async {
    if (!ref.mounted) return;
    state = state.copyWith(isLoading: true);
    try {
      final res = await ref.read(shopRepositoryProvider).getFollowStatus(shopId, userId);
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        following: res.following,
        followersCount: res.followersCount,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> toggleFollow(String userId) async {
    if (state.isLoading) return;

    final oldState = state;
    final isFollowing = state.following;
    
    // Optimistic Update
    state = state.copyWith(
      following: !isFollowing,
      followersCount: isFollowing ? state.followersCount - 1 : state.followersCount + 1,
    );

    try {
      if (isFollowing) {
        await ref.read(shopRepositoryProvider).unfollowShop(shopId, userId);
      } else {
        await ref.read(shopRepositoryProvider).followShop(shopId, userId);
      }
      
      // Invalidate shop details to keep other components in sync
      if (ref.mounted) {
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
    } catch (e) {
      // Rollback on error
      if (ref.mounted) {
        state = oldState.copyWith(error: 'Failed to update follow status');
      }
    }
  }
}

final shopFollowControllerProvider = NotifierProvider.family<ShopFollowController, ShopFollowState, String>(
  (arg) => ShopFollowController(arg),
);
