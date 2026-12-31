import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';

class ImagePreviewScreen extends StatelessWidget {
  final String imagePath;
  final String? heroTag;
  final VoidCallback onConfirm;

  const ImagePreviewScreen({
    super.key,
    required this.imagePath,
    this.heroTag,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Center(
            child: Hero(
              tag: heroTag ?? imagePath,
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: (kIsWeb ||
                        imagePath.startsWith('http') ||
                        imagePath.startsWith('blob:'))
                    ? CommonNetworkImage(imageUrl: imagePath)
                    : Image.file(File(imagePath)),
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {
                onConfirm();
                Navigator.pop(context);
              },
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(Icons.check_rounded, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
