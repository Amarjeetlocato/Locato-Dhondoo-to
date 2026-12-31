import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

enum CropShape {
  square, // 1:1 Square (Products, Services, QR Codes)
  circle, // Round / Circular (Shop & User Profile Logos)
  banner, // 16:9 Landscape (Shop Banners)
  reelCover, // 9:16 Portrait (Reel Thumbnails & Vertical Covers)
}

class InteractiveSquareCropperDialog extends StatefulWidget {
  final Uint8List imageBytes;
  final String? title;
  final String? subtitle;
  final CropShape shape;

  const InteractiveSquareCropperDialog({
    super.key,
    required this.imageBytes,
    this.title,
    this.subtitle,
    this.shape = CropShape.square,
  });

  /// Displays the interactive cropper dialog and returns cropped high-res PNG bytes
  static Future<Uint8List?> show(
    BuildContext context,
    Uint8List imageBytes, {
    String? title,
    String? subtitle,
    CropShape shape = CropShape.square,
  }) {
    final l10n = context.l10n;
    String resolvedTitle = title ?? l10n.adjustImage;
    String resolvedSubtitle = subtitle ?? l10n.adjustImageSub;

    if (title == null) {
      switch (shape) {
        case CropShape.circle:
          resolvedTitle = l10n.adjustLogoCircle;
          resolvedSubtitle = l10n.adjustLogoCircleSub;
          break;
        case CropShape.banner:
          resolvedTitle = l10n.adjustShopBanner;
          resolvedSubtitle = l10n.adjustShopBannerSub;
          break;
        case CropShape.reelCover:
          resolvedTitle = l10n.adjustReelCover;
          resolvedSubtitle = l10n.adjustReelCoverSub;
          break;
        case CropShape.square:
          resolvedTitle = l10n.adjustSquare;
          resolvedSubtitle = l10n.adjustSquareSub;
          break;
      }
    }

    return showDialog<Uint8List>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => InteractiveSquareCropperDialog(
        imageBytes: imageBytes,
        title: resolvedTitle,
        subtitle: resolvedSubtitle,
        shape: shape,
      ),
    );
  }

  @override
  State<InteractiveSquareCropperDialog> createState() =>
      _InteractiveSquareCropperDialogState();
}

class _InteractiveSquareCropperDialogState
    extends State<InteractiveSquareCropperDialog> {
  final GlobalKey _repaintBoundaryKey = GlobalKey();
  final TransformationController _controller = TransformationController();
  bool _isProcessing = false;

  /// High-fidelity pixel-perfect capture of whatever is visible inside the frame
  Future<void> _cropAndConfirm() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    try {
      // Allow frame to render completely
      await Future.delayed(const Duration(milliseconds: 60));

      final boundary = _repaintBoundaryKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        throw Exception('Repaint boundary not ready');
      }

      // pixelRatio 3.5 gives super-sharp crystal clear image (up to 1200+ px)
      final ui.Image image = await boundary.toImage(pixelRatio: 3.5);
      final ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null && mounted) {
        Navigator.pop(context, byteData.buffer.asUint8List());
        return;
      }
    } catch (e) {
      debugPrint('Error capturing cropped image: $e');
      if (mounted) Navigator.pop(context, widget.imageBytes);
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Determine dimensions based on CropShape
    double frameWidth = 280.0;
    double frameHeight = 280.0;
    BorderRadius frameRadius = BorderRadius.circular(16);
    bool isCircle = false;

    switch (widget.shape) {
      case CropShape.circle:
        frameWidth = 260.0;
        frameHeight = 260.0;
        frameRadius = BorderRadius.circular(130);
        isCircle = true;
        break;
      case CropShape.banner:
        frameWidth = 320.0;
        frameHeight = 180.0; // 16:9 ratio
        frameRadius = BorderRadius.circular(16);
        break;
      case CropShape.reelCover:
        frameWidth = 190.0;
        frameHeight = 338.0; // 9:16 vertical ratio
        frameRadius = BorderRadius.circular(16);
        break;
      case CropShape.square:
        frameWidth = 280.0;
        frameHeight = 280.0; // 1:1 ratio
        frameRadius = BorderRadius.circular(16);
        break;
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 440),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2C),
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(color: Colors.black54, blurRadius: 20, spreadRadius: 4),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            isCircle
                                ? Icons.account_circle_outlined
                                : Icons.crop_rounded,
                            color: Colors.blueAccent,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            widget.title ?? context.l10n.adjustImage,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.pop(context, null),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                widget.subtitle ?? context.l10n.adjustImageSub,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),

            // Interactive Crop Area (WYSIWYG preview and capture)
            Center(
              child: Container(
                width: frameWidth,
                height: frameHeight,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: isCircle ? null : frameRadius,
                  border: Border.all(color: Colors.blueAccent, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withValues(alpha: 0.25),
                      blurRadius: 16,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: isCircle
                      ? BorderRadius.circular(frameWidth / 2)
                      : frameRadius,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // 1. Captured Area via RepaintBoundary
                      RepaintBoundary(
                        key: _repaintBoundaryKey,
                        child: Container(
                          color: Colors.white,
                          child: InteractiveViewer(
                            transformationController: _controller,
                            minScale: 0.5,
                            maxScale: 5.0,
                            panEnabled: true,
                            scaleEnabled: true,
                            boundaryMargin:
                                const EdgeInsets.all(double.infinity),
                            child: Center(
                              child: Image.memory(
                                widget.imageBytes,
                                fit: BoxFit.contain,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 2. Guide Overlay (Ignored during screenshot capture)
                      IgnorePointer(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (!isCircle) ...[
                              // Subtle 3x3 grid
                              Column(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                        Expanded(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Colors.black
                                                            .withValues(
                                                                alpha:
                                                                    0.08))))),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              // 4 Corner focus brackets
                              Positioned(
                                top: 6,
                                left: 6,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            top: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3),
                                            left: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3)))),
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            top: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3),
                                            right: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3)))),
                              ),
                              Positioned(
                                bottom: 6,
                                left: 6,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3),
                                            left: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3)))),
                              ),
                              Positioned(
                                bottom: 6,
                                right: 6,
                                child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            bottom: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3),
                                            right: BorderSide(
                                                color: Colors.blueAccent,
                                                width: 3)))),
                              ),
                            ] else ...[
                              // Circle inner subtle guide ring
                              Center(
                                child: Container(
                                  width: frameWidth - 4,
                                  height: frameHeight - 4,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.blueAccent
                                            .withValues(alpha: 0.4),
                                        width: 1.5),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Bottom Actions
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, null),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white70,
                        side: const BorderSide(color: Colors.white24),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(context.l10n.cancel),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _isProcessing ? null : _cropAndConfirm,
                      icon: _isProcessing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.check_rounded),
                      label: Text(_isProcessing
                          ? context.l10n.croppingProgress
                          : context.l10n.cropAndConfirm),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
