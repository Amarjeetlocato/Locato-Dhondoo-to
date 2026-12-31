import 'package:flutter/material.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';

class SocialPreviewCardWidget extends StatelessWidget {
  final List<Map<String, String>> socialLinks;
  final String? shopName;

  const SocialPreviewCardWidget({
    super.key,
    required this.socialLinks,
    this.shopName,
  });

  @override
  Widget build(BuildContext context) {
    if (socialLinks.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Social Media Handles Preview',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        ShopSocialFooter(
          socialLinks: socialLinks,
          shopName: shopName ?? 'Business',
        ),
      ],
    );
  }
}
