import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class NotificationRouter {
  static void navigate(BuildContext context, NotificationType type, String? targetId, [WidgetRef? ref]) {
    if (targetId == null && 
        type != NotificationType.SYSTEM && 
        type != NotificationType.ADMIN &&
        type != NotificationType.PROMOTION) {
      return;
    }

    switch (type) {
      case NotificationType.ORDER:
      case NotificationType.ORDER_CREATED:
      case NotificationType.ORDER_ACCEPTED:
      case NotificationType.ORDER_COMPLETED:
      case NotificationType.ORDER_CANCELLED:
        context.go(AppRoutes.orders);
        break;

      case NotificationType.CHAT:
      case NotificationType.CHAT_MESSAGE:
      case NotificationType.CHAT_SHARED_SHOP:
      case NotificationType.CHAT_SHARED_PRODUCT:
      case NotificationType.CHAT_SHARED_SERVICE:
      case NotificationType.CHAT_SHARED_REEL:
        context.go('${AppRoutes.chat}/detail/$targetId');
        break;

      case NotificationType.SHOP:
      case NotificationType.SHOP_CREATED:
      case NotificationType.SHOP_OPENED:
      case NotificationType.SHOP_CLOSED:
        context.go('${AppRoutes.shop}/$targetId');
        break;

      case NotificationType.PRODUCT:
      case NotificationType.NEW_PRODUCT:
      case NotificationType.PRODUCT_HIDDEN:
      case NotificationType.PRODUCT_OUT_OF_STOCK:
      case NotificationType.PRODUCT_BACK_IN_STOCK:
        if (targetId != null && ref != null) {
          ref.read(shopRepositoryProvider).getProductDetail(targetId).then((product) {
            if (context.mounted) context.goNamed('product-detail', extra: product);
          });
        } else if (targetId != null) {
          context.go('${AppRoutes.shop}/$targetId?tab=products');
        }
        break;

      case NotificationType.SERVICE:
      case NotificationType.NEW_SERVICE:
      case NotificationType.SERVICE_UNAVAILABLE:
      case NotificationType.SERVICE_AVAILABLE:
        if (targetId != null && ref != null) {
          ref.read(shopRepositoryProvider).getServiceDetail(targetId).then((service) {
            if (context.mounted) context.goNamed('product-detail', extra: service);
          });
        } else if (targetId != null) {
          context.go('${AppRoutes.shop}/$targetId?tab=services');
        }
        break;

      case NotificationType.REEL:
      case NotificationType.NEW_REEL:
      case NotificationType.REEL_FEATURED:
      case NotificationType.REEL_UPDATED:
        context.go('${AppRoutes.reels}?reelId=$targetId');
        break;

      case NotificationType.FOLLOW:
        context.go(AppRoutes.account);
        break;

      case NotificationType.BUSINESS_VERIFICATION:
        context.go('${AppRoutes.account}/${AppRoutes.verificationDashboard}');
        break;

      case NotificationType.ADMIN:
      case NotificationType.SYSTEM:
      case NotificationType.PROMOTION:
        context.go(AppRoutes.notifications);
        break;
        
      // Added fallback to satisfy compiler if needed, although all cases are covered
      default:
        context.go(AppRoutes.notifications);
        break;
    }
  }
}
