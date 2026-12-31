import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 1 Component: Shop Logo (1:1 Square) & Shop Banner (16:9) Cropper Pickers
class ShopStepMedia extends StatelessWidget {
  final String? logoUrl;
  final String? localLogoPath;
  final String? bannerUrl;
  final String? localBannerPath;
  final VoidCallback onPickLogo;
  final VoidCallback onClearLogo;
  final VoidCallback onPickBanner;
  final VoidCallback onClearBanner;
  final VoidCallback onNextStep;

  const ShopStepMedia({
    super.key,
    required this.logoUrl,
    required this.localLogoPath,
    required this.bannerUrl,
    required this.localBannerPath,
    required this.onPickLogo,
    required this.onClearLogo,
    required this.onPickBanner,
    required this.onClearBanner,
    required this.onNextStep,
  });

  String? get _activeLogoSource =>
      (localLogoPath != null && localLogoPath!.isNotEmpty)
          ? localLogoPath
          : (logoUrl != null && logoUrl!.isNotEmpty ? logoUrl : null);

  String? get _activeBannerSource =>
      (localBannerPath != null && localBannerPath!.isNotEmpty)
          ? localBannerPath
          : (bannerUrl != null && bannerUrl!.isNotEmpty ? bannerUrl : null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeLogo = _activeLogoSource;
    final activeBanner = _activeBannerSource;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Shop Banner Picker Container (16:9 Ratio)
          Text(
            '1. Shop Header Banner (16:9) *',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          InkWell(
            onTap: onPickBanner,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange.shade300, width: 1.5),
              ),
              clipBehavior: Clip.antiAlias,
              child: activeBanner != null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        activeBanner.startsWith('http')
                            ? CommonNetworkImage(
                                imageUrl: activeBanner, fit: BoxFit.cover)
                            : (kIsWeb
                                ? Image.network(activeBanner, fit: BoxFit.cover)
                                : Image.file(File(activeBanner),
                                    fit: BoxFit.cover)),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleAvatar(
                            backgroundColor: Colors.black54,
                            radius: 14,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.close,
                                  color: Colors.white, size: 16),
                              onPressed: onClearBanner,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_photo_alternate_outlined,
                            size: 40, color: Colors.orange.shade800),
                        const SizedBox(height: 6),
                        Text(
                          'Select Shop Banner Photo *',
                          style: TextStyle(
                              color: Colors.orange.shade900,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          '16:9 header banner image for shop storefront.',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),

          // 2. Shop Logo Picker Container (1:1 Square Ratio)
          Text(
            '2. Shop Logo Avatar (1:1 Square) *',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Center(
            child: InkWell(
              onTap: onPickLogo,
              borderRadius: BorderRadius.circular(75),
              child: Container(
                width: 130,
                height: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.orange.withValues(alpha: 0.08),
                  border: Border.all(color: Colors.orange.shade400, width: 2),
                ),
                child: ClipOval(
                  child: activeLogo != null
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            activeLogo.startsWith('http')
                                ? CommonNetworkImage(
                                    imageUrl: activeLogo, fit: BoxFit.cover)
                                : (kIsWeb
                                    ? Image.network(activeLogo,
                                        fit: BoxFit.cover)
                                    : Image.file(File(activeLogo),
                                        fit: BoxFit.cover)),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: CircleAvatar(
                                backgroundColor: Colors.black54,
                                radius: 13,
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(Icons.close,
                                      color: Colors.white, size: 14),
                                  onPressed: onClearLogo,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.storefront_outlined,
                                size: 36, color: Colors.orange.shade800),
                            const SizedBox(height: 4),
                            Text(
                              'Add Logo *',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.orange.shade900,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Next Step Action Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onNextStep,
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Next: Business Info & Hours',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
