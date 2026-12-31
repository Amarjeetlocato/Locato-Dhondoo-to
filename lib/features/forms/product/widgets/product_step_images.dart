import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 1 Component: Dynamic Growing Product Image Grid (Starts with 1 photo tile, expands up to 4)
class ProductStepImages extends StatelessWidget {
  final List<String> networkImageUrls;
  final List<String> localImagePaths;
  final VoidCallback onAddImage;
  final ValueChanged<int> onRemoveImage;
  final VoidCallback onNextStep;

  const ProductStepImages({
    super.key,
    required this.networkImageUrls,
    required this.localImagePaths,
    required this.onAddImage,
    required this.onRemoveImage,
    required this.onNextStep,
  });

  int get totalImages => networkImageUrls.length + localImagePaths.length;
  bool get canAddMore => totalImages < 4;

  String getImageAt(int index) {
    if (index < networkImageUrls.length) {
      return networkImageUrls[index];
    }
    return localImagePaths[index - networkImageUrls.length];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Product Photos (1 to 4) *',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Text(
                '$totalImages of 4 Photos',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'First photo will be used as the primary catalog cover. Crop photos to 1:1 square.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 16),

          // Dynamic Growing Image Grid (Starts with 1 tile, expands dynamically up to 4)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0, // 1:1 Square Aspect Ratio
            ),
            itemCount: totalImages + (canAddMore ? 1 : 0),
            itemBuilder: (context, index) {
              // Plus Add Photo Tile
              if (index == totalImages && canAddMore) {
                return InkWell(
                  onTap: onAddImage,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(16),
                      border:
                          Border.all(color: Colors.blue.shade300, width: 1.5),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          totalImages == 0
                              ? Icons.add_a_photo_outlined
                              : Icons.add_photo_alternate_outlined,
                          size: 38,
                          color: Colors.blue.shade700,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          totalImages == 0
                              ? 'Add First Photo *'
                              : 'Add Photo ${totalImages + 1}',
                          style: TextStyle(
                            color: Colors.blue.shade900,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          '1:1 Square Crop',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Selected Image Tile
              final pathOrUrl = getImageAt(index);
              final isNetwork = pathOrUrl.startsWith('http');
              final isPrimary = index == 0;

              return Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isPrimary
                            ? Colors.blue.shade700
                            : Colors.grey.shade300,
                        width: isPrimary ? 2.5 : 1.0,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: isNetwork
                          ? CommonNetworkImage(
                              imageUrl: pathOrUrl, fit: BoxFit.cover)
                          : (kIsWeb
                              ? Image.network(pathOrUrl, fit: BoxFit.cover)
                              : Image.file(File(pathOrUrl), fit: BoxFit.cover)),
                    ),
                  ),

                  // Primary Badge
                  if (isPrimary)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade700,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'MAIN COVER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                  // Delete Image Button
                  Positioned(
                    top: 6,
                    right: 6,
                    child: CircleAvatar(
                      backgroundColor: Colors.black54,
                      radius: 14,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.close,
                            color: Colors.white, size: 16),
                        onPressed: () => onRemoveImage(index),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),

          // Next Step Action Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onNextStep,
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Next: Price & Inventory',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
