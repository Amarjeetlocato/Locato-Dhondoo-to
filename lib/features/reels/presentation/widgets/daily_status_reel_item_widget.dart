import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:share_plus/share_plus.dart';

class DailyStatusReelItemWidget extends StatelessWidget {
  final FeedItem item;
  final bool isVisible;

  const DailyStatusReelItemWidget({
    super.key,
    required this.item,
    required this.isVisible,
  });

  String _formatDistance(double? km) {
    if (km == null) return '';
    if (km < 1.0) {
      return '${(km * 1000).round()} m';
    }
    return '${km.toStringAsFixed(1)} km';
  }

  String _formatTime(DateTime? dt) {
    if (dt == null) return 'Today';
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  Color _parseHexColor(String? colorStr, Color defaultColor) {
    if (colorStr == null || colorStr.isEmpty) return defaultColor;
    try {
      final hex = colorStr.replaceAll('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    } catch (_) {
      return defaultColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final payload = item.payload;
    final statusText = (payload['dailyStatus'] ??
            payload['dailyStatusText'] ??
            payload['statusText'] ??
            payload['text'] ??
            '')
        .toString()
        .trim();

    final imageUrl = CommonNetworkImage.cleanUrl(
      payload['dailyStatusImageUrl'] ?? payload['imageUrl'] ?? payload['image'],
    );
    final bgColorHex =
        (payload['dailyStatusBgColor'] ?? payload['bgColor'])?.toString();
    final bgColor = _parseHexColor(bgColorHex, const Color(0xFF1E293B));
    final isDarkBg = bgColor.computeLuminance() < 0.5;

    final shopName = item.businessName ??
        payload['businessName']?.toString() ??
        'Local Shop';
    final logoUrl =
        item.businessLogoUrl ?? payload['businessLogoUrl']?.toString();
    final timeLabel = _formatTime(item.createdAt);
    final distanceLabel = _formatDistance(item.distanceKm);

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: bgColor,
      child: Stack(
        children: [
          // Background Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.35),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
          ),

          // Main Center Content (Status Image & Text)
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 70, 60, 90),
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Status Image
                        if (imageUrl != null && imageUrl.isNotEmpty)
                          Container(
                            constraints: BoxConstraints(
                              maxHeight:
                                  MediaQuery.of(context).size.height * 0.42,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black38,
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CommonNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                        if (imageUrl != null &&
                            imageUrl.isNotEmpty &&
                            statusText.isNotEmpty)
                          const SizedBox(height: 16),

                        // Styled Status Text Card
                        if (statusText.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 14),
                            decoration: BoxDecoration(
                              color: isDarkBg
                                  ? Colors.black.withValues(alpha: 0.45)
                                  : Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.15),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: Text(
                              statusText,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                height: 1.35,
                                color: isDarkBg ? Colors.white : Colors.black87,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Top Shop Header (Animated Ring Accent)
          Positioned(
            top: MediaQuery.of(context).padding.top + 60,
            left: 16,
            right: 60,
            child: Row(
              children: [
                GestureDetector(
                  onTap: item.businessId.isNotEmpty
                      ? () => context.push('/business/${item.businessId}')
                      : null,
                  child: Container(
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: Colors.orange.shade700, width: 2.2),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.orange,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: CommonCircleAvatar(logoUrl, radius: 20),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        shopName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),
                      Row(
                        children: [
                          if (distanceLabel.isNotEmpty)
                            Text(
                              distanceLabel,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(blurRadius: 3, color: Colors.black)
                                ],
                              ),
                            ),
                          if (distanceLabel.isNotEmpty && timeLabel.isNotEmpty)
                            const Text(
                              ' • ',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.white60),
                            ),
                          if (timeLabel.isNotEmpty)
                            Text(
                              timeLabel,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.white70,
                                shadows: [
                                  Shadow(blurRadius: 3, color: Colors.black)
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade800,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'DAILY STATUS',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right Side Action Buttons
          Positioned(
            right: 12,
            bottom: 110,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Chat / Message Shop Action
                _buildSideActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: 'Chat',
                  onTap: () {
                    if (item.businessId.isNotEmpty) {
                      context.push('/chat/detail?shopId=${item.businessId}');
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Visit Shop Action
                _buildSideActionButton(
                  icon: Icons.storefront_rounded,
                  label: 'Shop',
                  onTap: () {
                    if (item.businessId.isNotEmpty) {
                      context.push('/business/${item.businessId}');
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Share Action
                _buildSideActionButton(
                  icon: Icons.share_rounded,
                  label: 'Share',
                  onTap: () {
                    final shareText =
                        'Check out $shopName\'s Daily Status: "$statusText" on Dhondoo To!';
                    Share.share(shareText);
                  },
                ),
              ],
            ),
          ),

          // Bottom Bar CTA Button
          Positioned(
            left: 16,
            right: 70,
            bottom: 24,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24)),
                elevation: 4,
              ),
              icon: const Icon(Icons.shopping_bag_outlined, size: 18),
              label: const Text(
                'Explore Shop Offers',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              onPressed: item.businessId.isNotEmpty
                  ? () => context.push('/business/${item.businessId}')
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [Shadow(blurRadius: 3, color: Colors.black)],
            ),
          ),
        ],
      ),
    );
  }
}
