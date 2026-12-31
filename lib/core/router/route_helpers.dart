import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';

class AppNav {
  /// 🔐 Login → Home
  static void toHome(BuildContext context) {
    context.go(AppRoutes.explore);
  }

  /// 🛍 Open business detail
  static void toExploreDetail(BuildContext context, dynamic business) {
    context.push('${AppRoutes.explore}/${AppRoutes.exploreDetail}',
        extra: business);
  }

  /// 🎬 Open comments
  static void toComments(BuildContext context, String reelId) {
    context.push('${AppRoutes.reels}/comments/$reelId');
  }

  /// 💬 Open chat
  static void toChat(BuildContext context, Map<String, dynamic> data) {
    final id =
        (data['conversationId'] ?? data['id'] ?? data['receiverId'] ?? '')
            .toString()
            .trim();
    if (id.isNotEmpty) {
      context.push('${AppRoutes.chat}/detail/$id', extra: data);
    } else {
      context.go(AppRoutes.chat);
    }
  }

  /// 🏪 Open business with tab
  static void toBusiness(BuildContext context, String id, {String? tab}) {
    final url = '/business/$id?tab=${tab ?? ''}';
    context.push(url);
  }

  /// 🏪 Universal Business Opener
  static void openBusiness(BuildContext context, String businessId) {
    toBusiness(context, businessId);
  }

  /// Alias for backward compatibility
  static void openShop(BuildContext context, String shopId) {
    openBusiness(context, shopId);
  }

  static void toShop(BuildContext context, String id, {String? tab}) {
    toBusiness(context, id, tab: tab);
  }
}
