import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';

export 'nearby_controller.dart';
export 'shop_controller.dart';
export 'public_shop_provider.dart';
export 'shop_follow_controller.dart';
export 'shop_role_controller.dart';
export 'package:locato/features/customer_profile/presentation/controllers/customer_profile_controller.dart';
export 'package:locato/features/analytics/presentation/controllers/analytics_provider.dart';
export 'package:locato/features/products/presentation/controllers/product_controller.dart';
export 'package:locato/features/services/presentation/controllers/service_controller.dart';
export 'package:locato/features/reels/presentation/controllers/reels_controller.dart';

final shopRepositoryProvider =
    Provider<ShopRepository>((ref) => ShopRepositoryImpl(
          ref.watch(dioProvider),
          ref.watch(shopFollowServiceProvider),
        ));
