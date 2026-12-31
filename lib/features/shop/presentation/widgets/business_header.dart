import 'package:flutter/material.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/animated_qr_scanner_box.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/core/utils/navigation_launcher.dart';

class BusinessHeader extends StatelessWidget {
  final String name;
  final String? shopName;
  final String? logoUrl;
  final String? bannerUrl;
  final String? slug;
  final String? phone;
  final String? address;
  final bool isVerified;
  final bool showBanner;
  final bool showQr;
  final String? verificationVideoUrl;
  final String? shopId;
  final String? dailyStatus;
  final bool? hasActiveStatus;
  final double? latitude;
  final double? longitude;
  final VoidCallback? onLogoTap;
  final VoidCallback? onBannerTap;
  final VoidCallback? onQrTap;
  final VoidCallback? onAddStatusTap;
  final Widget? actionWidget;

  const BusinessHeader({
    super.key,
    required this.name,
    this.shopName,
    this.logoUrl,
    this.bannerUrl,
    this.slug,
    this.phone,
    this.address,
    this.latitude,
    this.longitude,
    this.isVerified = false,
    this.showBanner = true,
    this.showQr = true,
    this.verificationVideoUrl,
    this.shopId,
    this.dailyStatus,
    this.hasActiveStatus,
    this.onLogoTap,
    this.onBannerTap,
    this.onQrTap,
    this.onAddStatusTap,
    this.actionWidget,
  });

  bool _isCleanSlug(String? value) {
    if (value == null) return false;
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed == 'null') return false;
    final upper = trimmed.toUpperCase();
    if (upper.startsWith('USER_') ||
        upper.startsWith('BUSINESS_') ||
        upper.startsWith('CUSTOMER_')) {
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cleanSlug =
        (slug != null && slug!.trim().isNotEmpty && slug!.trim() != 'null')
            ? slug!.trim()
            : (shopId != null &&
                    shopId!.trim().isNotEmpty &&
                    shopId!.trim() != 'null'
                ? shopId!.trim()
                : name);

    final qrData =
        cleanSlug.startsWith('http') ? cleanSlug : '$qrBaseUrl/shop/$cleanSlug';

    final hasDistinctShopName = shopName != null &&
        shopName!.trim().isNotEmpty &&
        shopName!.trim() != 'null' &&
        shopName!.trim().toLowerCase() != name.trim().toLowerCase();

    final shouldShowQr = showQr &&
        (onQrTap != null ||
            (shopId != null &&
                shopId!.trim().isNotEmpty &&
                shopId!.trim() != 'null'));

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
                          child: Icon(Icons.storefront,
                              size: 44, color: AppTheme.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // 2. Info Details Row: Logo Avatar (Left) + Name & Details (Middle) + Animated QR (Right)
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
                  dailyStatus: dailyStatus,
                  hasActiveStatus: hasActiveStatus ??
                      (dailyStatus != null &&
                          dailyStatus!.trim().isNotEmpty &&
                          dailyStatus!.trim() != 'null'),
                ),
                const SizedBox(width: 14),

                // Middle: Primary Name, Shop Name (if distinct), Slug, Phone, Address
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Primary Name (Customer or Shop Name) & Add Status Action Button
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (onAddStatusTap != null) ...[
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: onAddStatusTap,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade800,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 3,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.add,
                                        size: 13, color: Colors.white),
                                    SizedBox(width: 3),
                                    Text(
                                      'Status',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),

                      // Distinct Shop Name badge/row (when showing personal name on Profile tab)
                      if (hasDistinctShopName) ...[
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            const Icon(Icons.storefront_rounded,
                                size: 14, color: AppTheme.secondaryColor),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                shopName!.trim(),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.secondaryColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 4),

                      // Slug (only show human-readable slug, never raw USER_/BUSINESS_ ID)
                      if (_isCleanSlug(slug))
                        Row(
                          children: [
                            const Icon(Icons.link_rounded,
                                size: 14, color: AppTheme.primaryColor),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '@${slug!.trim()}',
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
                      if (_isCleanSlug(slug)) const SizedBox(height: 4),

                      // Contact Number
                      if (phone != null && phone!.isNotEmpty)
                        InkWell(
                          onTap: () => NavigationLauncher.makePhoneCall(phone!),
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Row(
                              children: [
                                const Icon(Icons.phone_outlined,
                                    size: 14, color: AppTheme.primaryColor),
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
                      if (phone != null && phone!.isNotEmpty)
                        const SizedBox(height: 4),

                      // Address
                      if (address != null && address!.isNotEmpty)
                        InkWell(
                          onTap: () {
                            NavigationLauncher.navigateToDestination(
                              latitude: latitude ?? 0.0,
                              longitude: longitude ?? 0.0,
                              name:
                                  hasDistinctShopName ? shopName!.trim() : name,
                              address: address,
                            );
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.location_on_outlined,
                                    size: 14, color: AppTheme.primaryColor),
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
                if (shouldShowQr) ...[
                  const SizedBox(width: 10),
                  // YONO SBI-inspired Animated Scan QR Code Box
                  InkWell(
                    onTap: onQrTap ?? () {},
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(6, 6, 6, 5),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFFFFFF),
                            Color(0xFFF3F6FF),
                          ],
                        ),
                        border: Border.all(
                          color: AppTheme.primaryColor.withValues(alpha: 0.25),
                          width: 1.2,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color:
                                AppTheme.primaryColor.withValues(alpha: 0.10),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedQrScannerBox(
                            data: qrData,
                            size: 56.0,
                            compact: true,
                            showCenterLogo: true,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppTheme.primaryColor,
                                  AppTheme.secondaryColor
                                ],
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'SCAN QR',
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
