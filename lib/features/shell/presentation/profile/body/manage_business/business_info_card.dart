import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';

class BusinessInfoCard extends StatelessWidget {
  final Map<String, dynamic> dashboard;

  const BusinessInfoCard({
    super.key,
    required this.dashboard,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final businessId = (dashboard['businessId'] ??
            dashboard['shopId'] ??
            dashboard['id'] ??
            '')
        .toString();
    final shopName = (dashboard['businessName'] ??
            dashboard['shopName'] ??
            dashboard['name'] ??
            'Business')
        .toString();
    final address = (dashboard['address'] ?? '').toString();
    final phone =
        (dashboard['mobileNumber'] ?? dashboard['phone'] ?? '').toString();

    final logoUrl = CommonNetworkImage.cleanUrl(
      dashboard['businessLogoUrl'] ?? dashboard['logoUrl'],
    );

    final bannerUrl = CommonNetworkImage.cleanUrl(
      dashboard['bannerUrl'],
    );

    return Card(
      elevation: isDark ? 0 : 2,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Image Header (if present)
          if (bannerUrl != null && bannerUrl.isNotEmpty)
            SizedBox(
              height: 120,
              width: double.infinity,
              child: CommonNetworkImage(
                imageUrl: bannerUrl,
                fit: BoxFit.cover,
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo Avatar & Shop Name Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    BusinessAvatarWidget(
                      shopId: businessId,
                      shopName: shopName,
                      logoUrl: logoUrl,
                      bannerUrl: bannerUrl,
                      radius: 24,
                      showName: false,
                      showStatusRing: true,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            shopName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: theme.colorScheme.onSurface,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (businessId.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            InkWell(
                              onTap: () {
                                Clipboard.setData(
                                    ClipboardData(text: businessId));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('Copied Business ID: $businessId'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(4),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primaryContainer
                                      .withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.storefront_rounded,
                                      size: 11,
                                      color: theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      businessId,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.copy_rounded,
                                      size: 10,
                                      color: theme.colorScheme.primary
                                          .withValues(alpha: 0.7),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const Divider(height: 1, thickness: 0.5),
                const SizedBox(height: 10),

                // Address Row
                if (address.isNotEmpty) ...[
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          address,
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.75),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],

                // Phone Row
                if (phone.isNotEmpty)
                  Row(
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 16,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        phone,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
