import 'package:flutter/material.dart';
import 'social_media_widget.dart';
import 'footer_widget.dart';

class ProfileFooter extends StatelessWidget {
  final List<Map<String, String>> socialLinks;
  final String? shopName;

  const ProfileFooter({
    super.key,
    required this.socialLinks,
    this.shopName,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (socialLinks.isNotEmpty) ...[
          const SizedBox(height: 20),
          SocialMediaWidget(
            socialLinks: socialLinks,
            shopName: shopName,
          ),
        ],
        const SizedBox(height: 20),
        const FooterWidget(),
        const SizedBox(height: 32),
      ],
    );
  }
}
