import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_type.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';

class NotificationRouter {
  static String? normalizeDeepLink(String? deepLink) {
    if (deepLink == null || deepLink.trim().isEmpty) return null;
    var normalized = deepLink.trim();

    if (normalized.startsWith('http://') || normalized.startsWith('https://')) {
      final uri = Uri.tryParse(normalized);
      if (uri != null && uri.path.isNotEmpty) {
        normalized = uri.path + (uri.hasQuery ? '?${uri.query}' : '');
      }
    }

    if (!normalized.startsWith('/')) {
      normalized = '/$normalized';
    }

    if (normalized == '/shop/account') {
      return AppRoutes.account;
    }
    if (normalized == '/billing') {
      return AppRoutes.orders;
    }

    return normalized;
  }

  static void navigate(
    BuildContext context,
    NotificationType type,
    String? targetId, [
    WidgetRef? ref,
    String? deepLink,
    String? targetType,
    NotificationType? subType,
  ]) {
    final normalizedDeepLink = normalizeDeepLink(deepLink);
    if (normalizedDeepLink != null && normalizedDeepLink.isNotEmpty) {
      context.go(normalizedDeepLink);
      return;
    }

    final cleanTargetId = (targetId != null && targetId.trim().isNotEmpty)
        ? targetId.trim()
        : null;
    final upperTargetType = targetType?.trim().toUpperCase();

    if (subType == NotificationType.BUSINESS_VERIFICATION ||
        type == NotificationType.BUSINESS_VERIFICATION ||
        upperTargetType == 'BUSINESS_VERIFICATION') {
      final query = cleanTargetId != null ? '?businessId=$cleanTargetId' : '';
      context
          .go('${AppRoutes.account}/${AppRoutes.verificationDashboard}$query');
      return;
    }

    final effectiveType = subType ?? type;

    if (cleanTargetId == null &&
        effectiveType != NotificationType.SYSTEM &&
        effectiveType != NotificationType.ADMIN &&
        effectiveType != NotificationType.PROMOTION) {
      if (effectiveType.isOrder) {
        context.go(AppRoutes.orders);
      } else if (effectiveType.isChat) {
        context.go(AppRoutes.chat);
      } else if (effectiveType.isReel) {
        context.go(AppRoutes.reels);
      } else if (effectiveType.isShop ||
          effectiveType == NotificationType.FOLLOW) {
        context.go(AppRoutes.account);
      } else {
        context.go(AppRoutes.notifications);
      }
      return;
    }

    if (effectiveType.isOrder) {
      context.go(
        cleanTargetId != null
            ? '${AppRoutes.orders}/$cleanTargetId'
            : AppRoutes.orders,
      );
      return;
    }

    if (effectiveType.isChat) {
      context.go(
        cleanTargetId != null
            ? '${AppRoutes.chat}/detail/$cleanTargetId'
            : AppRoutes.chat,
      );
      return;
    }

    if (effectiveType.isShop) {
      context.go(
        cleanTargetId != null && cleanTargetId != 'account'
            ? '${AppRoutes.shop}/$cleanTargetId'
            : AppRoutes.account,
      );
      return;
    }

    if (effectiveType.isProduct) {
      if (cleanTargetId != null && ref != null) {
        ref
            .read(productRepositoryProvider)
            .getProductDetail(cleanTargetId)
            .then((product) {
          if (context.mounted) {
            context.goNamed('product-detail', extra: product.toJson());
          }
        }).catchError((_) {
          if (context.mounted) {
            context.go('/product/$cleanTargetId');
          }
        });
      } else if (cleanTargetId != null) {
        context.go('/product/$cleanTargetId');
      } else {
        context.go(AppRoutes.explore);
      }
      return;
    }

    if (effectiveType.isService) {
      if (cleanTargetId != null && ref != null) {
        ref
            .read(serviceRepositoryProvider)
            .getServiceDetail(cleanTargetId)
            .then((service) {
          if (context.mounted) {
            context.goNamed('product-detail', extra: service.toJson());
          }
        }).catchError((_) {
          if (context.mounted) {
            context.go('/service/$cleanTargetId');
          }
        });
      } else if (cleanTargetId != null) {
        context.go('/service/$cleanTargetId');
      } else {
        context.go(AppRoutes.explore);
      }
      return;
    }

    if (effectiveType.isReel) {
      context.go(
        cleanTargetId != null
            ? '${AppRoutes.reels}?reelId=$cleanTargetId'
            : AppRoutes.reels,
      );
      return;
    }

    if (effectiveType == NotificationType.FOLLOW) {
      if (cleanTargetId != null &&
          (cleanTargetId.startsWith('BUSINESS_') ||
              upperTargetType == 'SHOP' ||
              upperTargetType == 'BUSINESS')) {
        context.go('${AppRoutes.shop}/$cleanTargetId');
      } else {
        context.go(AppRoutes.account);
      }
      return;
    }

    context.go(AppRoutes.notifications);
  }
}
