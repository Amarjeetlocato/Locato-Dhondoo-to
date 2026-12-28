import 'package:flutter/material.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';

class SocialMediaWidget extends StatelessWidget {
  final List<Map<String, String>> socialLinks;
  final String? shopName;

  const SocialMediaWidget({
    super.key,
    required this.socialLinks,
    this.shopName,
  });

  @override
  Widget build(BuildContext context) {
    if (socialLinks.isEmpty) return const SizedBox.shrink();
    return ShopSocialFooter(
      socialLinks: socialLinks,
      shopName: shopName ?? '',
    );
  }
}
