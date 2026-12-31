import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class StickyShopSocialBottomBar extends StatelessWidget {
  final List<Map<String, String>> socialLinks;
  final String shopName;

  const StickyShopSocialBottomBar({
    super.key,
    required this.socialLinks,
    this.shopName = '',
  });

  @override
  Widget build(BuildContext context) {
    if (socialLinks.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Ribbon Accent Line
            Container(
              width: 32,
              height: 3,
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ShopSocialFooter(
              socialLinks: socialLinks,
              shopName: shopName,
              isCompact: true,
            ),
          ],
        ),
      ),
    );
  }
}

class ShopSocialFooter extends StatelessWidget {
  final List<Map<String, String>> socialLinks;
  final String shopName;
  final bool isCompact;

  const ShopSocialFooter({
    super.key,
    required this.socialLinks,
    this.shopName = '',
    this.isCompact = false,
  });

  static String getOfficialLogoUrl(String platform) {
    switch (platform.toLowerCase().trim()) {
      case 'youtube':
        return 'https://cdn-icons-png.flaticon.com/512/1384/1384060.png';
      case 'instagram':
        return 'https://cdn-icons-png.flaticon.com/512/1384/1384063.png';
      case 'facebook':
        return 'https://cdn-icons-png.flaticon.com/512/124/124010.png';
      case 'snapchat':
        return 'https://cdn-icons-png.flaticon.com/512/3670/3670325.png';
      case 'linkedin':
        return 'https://cdn-icons-png.flaticon.com/512/174/174857.png';
      case 'gmail':
      case 'email':
        return 'https://cdn-icons-png.flaticon.com/512/732/732200.png';
      case 'whatsapp':
        return 'https://cdn-icons-png.flaticon.com/512/3670/3670051.png';
      case 'website':
      default:
        return 'https://cdn-icons-png.flaticon.com/512/1006/1006771.png';
    }
  }

  static IconData getFallbackIcon(String platform) {
    switch (platform.toLowerCase().trim()) {
      case 'youtube':
        return Icons.play_circle_fill_rounded;
      case 'instagram':
        return Icons.camera_alt_rounded;
      case 'facebook':
        return Icons.facebook_rounded;
      case 'snapchat':
        return Icons.chat_bubble_rounded;
      case 'linkedin':
        return Icons.work_rounded;
      case 'gmail':
      case 'email':
        return Icons.email_rounded;
      case 'whatsapp':
        return Icons.phone_android_rounded;
      case 'website':
      default:
        return Icons.language_rounded;
    }
  }

  Future<void> _launchSocialUrl(
      BuildContext context, String rawUrl, String platform) async {
    if (rawUrl.trim().isEmpty) return;

    String cleanUrl = rawUrl.trim();
    if (platform.toLowerCase() == 'gmail' ||
        platform.toLowerCase() == 'email') {
      if (!cleanUrl.startsWith('mailto:')) {
        cleanUrl = 'mailto:$cleanUrl';
      }
    } else if (!cleanUrl.startsWith('http://') &&
        !cleanUrl.startsWith('https://')) {
      cleanUrl = 'https://$cleanUrl';
    }

    final Uri uri = Uri.parse(cleanUrl);
    try {
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        await launchUrl(uri);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text(context.l10n.couldNotOpenLink(e.toString(), cleanUrl))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (socialLinks.isEmpty) return const SizedBox.shrink();

    final links = socialLinks.take(5).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isCompact) ...[
          Text(
            shopName.isNotEmpty ? 'Connect with $shopName' : 'Connect with Us',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 10),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Wrap(
              spacing: 18,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: links.map((item) {
                final platform = (item['platform'] ?? 'website').toString();
                final url = (item['url'] ?? '').toString();
                final logoUrl = getOfficialLogoUrl(platform);
                final fallbackIcon = getFallbackIcon(platform);

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _launchSocialUrl(context, url, platform),
                    borderRadius: BorderRadius.circular(24),
                    child: Tooltip(
                      message: '$platform: $url',
                      child: Container(
                        width: isCompact ? 42 : 46,
                        height: isCompact ? 42 : 46,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.grey.shade300, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: CachedNetworkImage(
                          imageUrl: logoUrl,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            fallbackIcon,
                            color: Colors.blue.shade800,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ],
    );
  }
}
