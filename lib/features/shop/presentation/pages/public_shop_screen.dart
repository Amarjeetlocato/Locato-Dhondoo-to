import 'package:flutter/material.dart';
import 'shop_page.dart';

class PublicShopScreen extends StatelessWidget {
  final String slug;
  const PublicShopScreen({super.key, required this.slug});

  @override
  Widget build(BuildContext context) {
    return ShopPage(shopId: slug);
  }
}
