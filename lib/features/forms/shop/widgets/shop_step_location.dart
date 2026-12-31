import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 3 Component: Address, 6-Digit Pincode, Live GPS Fetch & Live Customer Shop Header Simulator
class ShopStepLocation extends StatelessWidget {
  final TextEditingController villageController;
  final TextEditingController blockController;
  final TextEditingController districtController;
  final TextEditingController stateController;
  final TextEditingController countryController;
  final TextEditingController pincodeController;
  final double? latitude;
  final double? longitude;
  final bool isLoadingLocation;
  final String shopName;
  final String mobileNumber;
  final String businessType;
  final String? logoUrl;
  final String? localLogoPath;
  final String? bannerUrl;
  final String? localBannerPath;
  final bool isSaving;
  final bool isEditMode;
  final VoidCallback onFetchGpsLocation;
  final VoidCallback onBackStep;
  final VoidCallback onSubmit;

  const ShopStepLocation({
    super.key,
    required this.villageController,
    required this.blockController,
    required this.districtController,
    required this.stateController,
    required this.countryController,
    required this.pincodeController,
    required this.latitude,
    required this.longitude,
    required this.isLoadingLocation,
    required this.shopName,
    required this.mobileNumber,
    required this.businessType,
    required this.logoUrl,
    required this.localLogoPath,
    required this.bannerUrl,
    required this.localBannerPath,
    required this.isSaving,
    required this.isEditMode,
    required this.onFetchGpsLocation,
    required this.onBackStep,
    required this.onSubmit,
  });

  String? get _activeLogo =>
      (localLogoPath != null && localLogoPath!.isNotEmpty)
          ? localLogoPath
          : (logoUrl != null && logoUrl!.isNotEmpty ? logoUrl : null);

  String? get _activeBanner =>
      (localBannerPath != null && localBannerPath!.isNotEmpty)
          ? localBannerPath
          : (bannerUrl != null && bannerUrl!.isNotEmpty ? bannerUrl : null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeLogo = _activeLogo;
    final activeBanner = _activeBanner;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // GPS Location Fetch Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.orange.shade300),
            ),
            child: Row(
              children: [
                const Icon(Icons.my_location_rounded,
                    color: Colors.orange, size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (latitude != null && longitude != null)
                            ? 'GPS Location Captured ✓'
                            : 'Physical GPS Location *',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      Text(
                        (latitude != null && longitude != null)
                            ? 'Lat: ${latitude!.toStringAsFixed(4)}, Lng: ${longitude!.toStringAsFixed(4)}'
                            : 'Tap to fetch live GPS coordinates for local buyers.',
                        style:
                            const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: isLoadingLocation ? null : onFetchGpsLocation,
                  icon: isLoadingLocation
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                      : const Icon(Icons.gps_fixed, size: 14),
                  label: Text(latitude != null ? 'Re-Fetch' : 'Fetch GPS'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Village / Colony Input
          TextFormField(
            controller: villageController,
            decoration: const InputDecoration(
              labelText: 'Village / Colony / Locality *',
              hintText: 'e.g. Pocket A, Sector 12',
              prefixIcon: Icon(Icons.home_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Village / Locality is required'
                : null,
          ),
          const SizedBox(height: 12),

          // Block Input
          TextFormField(
            controller: blockController,
            decoration: const InputDecoration(
              labelText: 'Block / Area *',
              hintText: 'e.g. Block C',
              prefixIcon: Icon(Icons.location_city_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Block is required' : null,
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              // District
              Expanded(
                child: TextFormField(
                  controller: districtController,
                  decoration: const InputDecoration(
                    labelText: 'District *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
              const SizedBox(width: 10),
              // State
              Expanded(
                child: TextFormField(
                  controller: stateController,
                  decoration: const InputDecoration(
                    labelText: 'State *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              // Pincode (6-digit)
              Expanded(
                child: TextFormField(
                  controller: pincodeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: const InputDecoration(
                    labelText: '6-Digit Pincode *',
                    hintText: '110001',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || !RegExp(r'^\d{6}$').hasMatch(v.trim())) {
                      return 'Pincode must be 6 digits';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 10),
              // Country
              Expanded(
                child: TextFormField(
                  controller: countryController,
                  decoration: const InputDecoration(
                    labelText: 'Country *',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Live Customer Shop Card Simulator Title
          Text(
            'Live Customer Shop Header Simulator',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'This is how your shop storefront header will render to nearby buyers.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),

          // Live Customer Shop Header Card Simulator
          Center(
            child: Container(
              width: 290,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.orange.shade300, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.1),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Banner Header
                  SizedBox(
                    height: 110,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (activeBanner != null && activeBanner.isNotEmpty)
                          (activeBanner.startsWith('http')
                              ? CommonNetworkImage(
                                  imageUrl: activeBanner, fit: BoxFit.cover)
                              : (kIsWeb
                                  ? Image.network(activeBanner,
                                      fit: BoxFit.cover)
                                  : Image.file(File(activeBanner),
                                      fit: BoxFit.cover)))
                        else
                          Container(color: Colors.orange.shade200),

                        // Open Status Badge
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text('OPEN NOW',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Logo & Details Content
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CommonCircleAvatar(activeLogo,
                                radius: 22,
                                placeholderAsset:
                                    'assets/images/default_logo.png'),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          shopName.isNotEmpty
                                              ? shopName
                                              : 'My Business Name',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(Icons.verified,
                                          size: 14, color: Colors.orange),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(businessType.replaceAll('_', ' '),
                                      style: TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey.shade600)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.phone,
                                size: 12, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text('+91 $mobileNumber',
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.grey)),
                            const Spacer(),
                            const Icon(Icons.location_on,
                                size: 12, color: Colors.grey),
                            const SizedBox(width: 2),
                            Text('${pincodeController.text} • Nearby',
                                style: const TextStyle(
                                    fontSize: 10, color: Colors.grey)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange.shade800,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.storefront, size: 14),
                            label: const Text('Visit Storefront',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Action Submit Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: isSaving ? null : onSubmit,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  : const Icon(Icons.send),
              label: Text(
                isSaving
                    ? 'Publishing Shop...'
                    : (isEditMode ? 'Update Shop' : 'Publish Shop Now'),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
