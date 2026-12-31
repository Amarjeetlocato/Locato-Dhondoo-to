import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 3 Component: Product Name, Description & Live Customer Product Card Simulator
class ProductStepReview extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController categoryController;
  final TextEditingController descController;
  final String price;
  final String quantity;
  final String stockStatus;
  final String quality;
  final List<String> networkImageUrls;
  final List<String> localImagePaths;
  final String shopName;
  final String? shopLogoUrl;
  final bool isSaving;
  final bool isEditMode;
  final VoidCallback onBackStep;
  final VoidCallback onSubmit;

  const ProductStepReview({
    super.key,
    required this.nameController,
    required this.categoryController,
    required this.descController,
    required this.price,
    required this.quantity,
    required this.stockStatus,
    required this.quality,
    required this.networkImageUrls,
    required this.localImagePaths,
    this.shopName = 'My Shop',
    this.shopLogoUrl,
    required this.isSaving,
    required this.isEditMode,
    required this.onBackStep,
    required this.onSubmit,
  });

  String get _primaryImage {
    if (networkImageUrls.isNotEmpty) return networkImageUrls.first;
    if (localImagePaths.isNotEmpty) return localImagePaths.first;
    return '';
  }

  int get totalImages => networkImageUrls.length + localImagePaths.length;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pName = nameController.text.trim();
    final pCategory = categoryController.text.trim();
    final pDesc = descController.text.trim();
    final primaryImg = _primaryImage;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Title/Name Input
          TextFormField(
            controller: nameController,
            maxLength: 150,
            decoration: const InputDecoration(
              labelText: 'Product Title / Name *',
              hintText: 'e.g. Fresh Organic Apples...',
              prefixIcon: Icon(Icons.shopping_bag_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().length < 2)
                ? 'Product name must be at least 2 characters'
                : null,
          ),
          const SizedBox(height: 12),

          // Category Input
          TextFormField(
            controller: categoryController,
            decoration: const InputDecoration(
              labelText: 'Category *',
              hintText: 'e.g. Fruits, Electronics, Clothing...',
              prefixIcon: Icon(Icons.category_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Category is required' : null,
          ),
          const SizedBox(height: 12),

          // Product Description Input
          TextFormField(
            controller: descController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Product Description *',
              hintText: 'Describe details about this product...',
              prefixIcon: Icon(Icons.notes_rounded),
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Product description is required'
                : null,
          ),
          const SizedBox(height: 20),

          // Live Customer Product Card Simulator Title
          Text(
            'Live Customer Product Card Simulator',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'This is how your Product card will render on customer feeds in Dhondoo To.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),

          // Customer Feed Product Card Container
          Center(
            child: Container(
              width: 270,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue.shade300, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.1),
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
                  // Photo Viewfinder
                  SizedBox(
                    height: 170,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (primaryImg.isNotEmpty)
                          (primaryImg.startsWith('http')
                              ? CommonNetworkImage(
                                  imageUrl: primaryImg, fit: BoxFit.cover)
                              : (kIsWeb
                                  ? Image.network(primaryImg, fit: BoxFit.cover)
                                  : Image.file(File(primaryImg),
                                      fit: BoxFit.cover)))
                        else
                          Container(
                            color: Colors.grey.shade200,
                            child: const Icon(Icons.image_outlined,
                                size: 40, color: Colors.grey),
                          ),

                        // Image Counter Badge
                        if (totalImages > 1)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '1/$totalImages Photos',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),

                        // Quality Badge
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade700,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              quality,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Card Content Details
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Shop Header Bar
                        Row(
                          children: [
                            CommonCircleAvatar(shopLogoUrl,
                                radius: 11,
                                placeholderAsset:
                                    'assets/images/default_logo.png'),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                shopName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 11),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.verified,
                                size: 12, color: Colors.blue),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Title & Category
                        Text(
                          pName.isNotEmpty ? pName : 'Product Name Title',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        if (pCategory.isNotEmpty)
                          Text(pCategory,
                              style: TextStyle(
                                  fontSize: 10, color: Colors.grey.shade600)),
                        const SizedBox(height: 4),
                        Text(
                          pDesc.isNotEmpty
                              ? pDesc
                              : 'Product description preview...',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 10),

                        // Pricing & Stock Status
                        Row(
                          children: [
                            Text(
                              '₹${price.isNotEmpty ? price : '0'}',
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue.shade800),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: stockStatus == 'AVAILABLE'
                                    ? Colors.green.withValues(alpha: 0.1)
                                    : Colors.red.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                stockStatus.replaceAll('_', ' '),
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: stockStatus == 'AVAILABLE'
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Simulated "Add to Cart" Button
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade700,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.shopping_cart_outlined,
                                size: 14),
                            label: const Text('Add to Cart',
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
                    ? 'Publishing Product...'
                    : (isEditMode ? 'Update Product' : 'Publish Product Now'),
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
