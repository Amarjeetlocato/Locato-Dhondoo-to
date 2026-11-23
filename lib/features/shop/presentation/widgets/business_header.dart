import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/core/utils/navigation_launcher.dart';

class BusinessHeader extends StatelessWidget {
  final String name;
  final String? logoUrl;
  final String? bannerUrl;
  final String? slug;
  final String? phone;
  final String? address;
  final bool isVerified;
  final bool showBanner;
  final String? verificationVideoUrl;
  final String? shopId;
  final double? latitude;
  final double? longitude;
  final VoidCallback? onLogoTap;
  final VoidCallback? onBannerTap;
  final VoidCallback? onQrTap;
  final Widget? actionWidget;

  const BusinessHeader({
    super.key,
    required this.name,
    this.logoUrl,
    this.bannerUrl,
    this.slug,
    this.phone,
    this.address,
    this.latitude,
    this.longitude,
    this.isVerified = false,
    this.showBanner = true,
    this.verificationVideoUrl,
    this.shopId,
    this.onLogoTap,
    this.onBannerTap,
    this.onQrTap,
    this.actionWidget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cleanSlug = (slug != null && slug!.trim().isNotEmpty)
        ? slug!.trim()
        : (shopId != null && shopId!.trim().isNotEmpty ? shopId!.trim() : name);

    final qrData = cleanSlug.startsWith('http')
        ? cleanSlug
        : '$qrBaseUrl/shop/$cleanSlug';

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Proportional Banner Image (if showBanner is true)
          if (showBanner)
            InkWell(
              onTap: onBannerTap,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  width: double.infinity,
                  color: theme.colorScheme.primaryContainer,
                  child: CommonNetworkImage(
                    imageUrl: bannerUrl,
                    placeholderAsset: 'assets/images/default_banner.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorWidget: Image.asset(
                      'assets/images/default_banner.png',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (_, __, ___) => Container(
                        width: double.infinity,
                        color: theme.colorScheme.primaryContainer,
                        child: const Center(
                          child: Icon(Icons.storefront, size: 44, color: AppTheme.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // 2. Info Details Row: Logo Avatar (Left) + Full Business Name & Details (Middle) + QR Code (Right)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo Avatar with Verified Badge
                VerifiedBadgeAvatar(
                  logoUrl: logoUrl,
                  radius: 36,
                  isVerified: isVerified,
                  verificationVideoUrl: verificationVideoUrl,
                  shopName: name,
                  onLogoTap: onLogoTap,
                  shopId: shopId,
                ),
                const SizedBox(width: 14),

                // Middle: Full Business Name (Right side of Logo), Slug, Phone, Address
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Business Name
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),

                      // Slug
                      if (slug != null && slug!.isNotEmpty)
                        Row(
                          children: [
                            const Icon(Icons.link_rounded, size: 14, color: AppTheme.primaryColor),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '@$slug',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.primaryColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      if (slug != null && slug!.isNotEmpty) const SizedBox(height: 4),

                      // Contact Number
                      if (phone != null && phone!.isNotEmpty)
                        InkWell(
                          onTap: () => NavigationLauncher.makePhoneCall(phone!),
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 14, color: AppTheme.primaryColor),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    phone!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondaryColor,
                                      decoration: TextDecoration.underline,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (phone != null && phone!.isNotEmpty) const SizedBox(height: 4),

                      // Address
                      if (address != null && address!.isNotEmpty)
                        InkWell(
                          onTap: () {
                            NavigationLauncher.navigateToDestination(
                              latitude: latitude ?? 0.0,
                              longitude: longitude ?? 0.0,
                              name: name,
                              address: address,
                            );
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.location_on_outlined, size: 14, color: AppTheme.primaryColor),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    address!,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondaryColor,
                                      decoration: TextDecoration.underline,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Scan QR Code Box
                if (onQrTap != null || qrData.isNotEmpty)
                  InkWell(
                    onTap: onQrTap ?? () {},
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: AppTheme.borderColor, width: 1.5),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          QrImageView(
                            data: qrData,
                            version: QrVersions.auto,
                            size: 58.0,
                            padding: EdgeInsets.zero,
                            eyeStyle: const QrEyeStyle(
                              eyeShape: QrEyeShape.square,
                              color: AppTheme.primaryColor,
                            ),
                            dataModuleStyle: const QrDataModuleStyle(
                              dataModuleShape: QrDataModuleShape.square,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'SCAN QR',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (actionWidget != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: actionWidget!,
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
