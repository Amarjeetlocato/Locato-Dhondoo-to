import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';

class AppNav {

  /// 🔐 Login → Home
  static void toHome(BuildContext context) {
    context.go(AppRoutes.explore);
  }

  /// 🛍 Open shop detail
  static void toExploreDetail(BuildContext context, dynamic shop) {
    context.push('${AppRoutes.explore}/${AppRoutes.exploreDetail}', extra: shop);
  }

  /// 🎬 Open comments
  static void toComments(BuildContext context, String reelId) {
    context.push('${AppRoutes.reels}/comments/$reelId');
  }

  /// 💬 Open chat
  static void toChat(BuildContext context, Map<String, dynamic> data) {
    context.push('${AppRoutes.chat}/detail', extra: data);
  }

  /// 🏪 Open shop with tab
  static void toShop(BuildContext context, String id, {String? tab}) {
    final url = '${AppRoutes.shop}/$id?tab=${tab ?? ''}';
    context.push(url);
  }

  /// 🏪 Universal Shop Opener
  static void openShop(BuildContext context, String shopId) {
    toShop(context, shopId);
  }
}
