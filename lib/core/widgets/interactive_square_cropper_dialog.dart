import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class InteractiveSquareCropperDialog extends StatefulWidget {
  final Uint8List imageBytes;
  final String title;

  const InteractiveSquareCropperDialog({
    super.key,
    required this.imageBytes,
    this.title = 'Adjust QR Code in Square',
  });

  static Future<Uint8List?> show(BuildContext context, Uint8List imageBytes) {
    return showDialog<Uint8List>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => InteractiveSquareCropperDialog(imageBytes: imageBytes),
    );
  }

  @override
  State<InteractiveSquareCropperDialog> createState() => _InteractiveSquareCropperDialogState();
}

class _InteractiveSquareCropperDialogState extends State<InteractiveSquareCropperDialog> {
  final GlobalKey _repaintBoundaryKey = GlobalKey();
  final TransformationController _controller = TransformationController();
  bool _isProcessing = false;

  /// High-fidelity pixel-perfect capture of whatever is visible inside the square frame
  Future<void> _cropAndConfirm() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    try {
      // Allow frame to render completely
      await Future.delayed(const Duration(milliseconds: 50));

      final boundary = _repaintBoundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) {
        throw Exception('Repaint boundary not ready');
      }

      // pixelRatio 3.5 gives super-sharp crystal clear QR matrix (around 1000x1000 px)
      final ui.Image image = await boundary.toImage(pixelRatio: 3.5);
      final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null && mounted) {
        Navigator.pop(context, byteData.buffer.asUint8List());
        return;
      }
    } catch (e) {
      debugPrint('Error capturing cropped square QR: $e');
      if (mounted) Navigator.pop(context, widget.imageBytes);
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const cropSize = 280.0;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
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
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.crop_rounded, color: Colors.blueAccent, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.pop(context, null),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Position the QR code inside the square. What you see inside the box is exactly what gets cut and uploaded with maximum sharpness.',
                style: TextStyle(color: Colors.white70, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),

            // Interactive Square Crop Area (Wrapped in RepaintBoundary for 100% WYSIWYG crop)
            Center(
              child: Container(
                width: cropSize,
                height: cropSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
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
                  borderRadius: BorderRadius.circular(13),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // 1. Exactly Captured Area via RepaintBoundary
                      RepaintBoundary(
                        key: _repaintBoundaryKey,
                        child: Container(
                          color: Colors.white, // Crisp white background for QR
                          child: InteractiveViewer(
                            transformationController: _controller,
                            minScale: 0.5,
                            maxScale: 5.0,
                            panEnabled: true,
                            scaleEnabled: true,
                            boundaryMargin: const EdgeInsets.all(double.infinity),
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

                      // 2. Square Grid & Corner Guides Overlay (Ignored during screenshot capture)
                      IgnorePointer(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Subtle 3x3 rule-of-thirds grid
                            Column(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    children: [
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                      Expanded(child: Container(decoration: BoxDecoration(border: Border.all(color: Colors.black.withValues(alpha: 0.08))))),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // 4 Corner focus brackets
                            Positioned(
                              top: 6,
                              left: 6,
                              child: Container(width: 18, height: 18, decoration: const BoxDecoration(border: Border(top: BorderSide(color: Colors.blueAccent, width: 3), left: BorderSide(color: Colors.blueAccent, width: 3)))),
                            ),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(width: 18, height: 18, decoration: const BoxDecoration(border: Border(top: BorderSide(color: Colors.blueAccent, width: 3), right: BorderSide(color: Colors.blueAccent, width: 3)))),
                            ),
                            Positioned(
                              bottom: 6,
                              left: 6,
                              child: Container(width: 18, height: 18, decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.blueAccent, width: 3), left: BorderSide(color: Colors.blueAccent, width: 3)))),
                            ),
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: Container(width: 18, height: 18, decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Colors.blueAccent, width: 3), right: BorderSide(color: Colors.blueAccent, width: 3)))),
                            ),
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
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _isProcessing ? null : _cropAndConfirm,
                      icon: _isProcessing
                          ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.check_rounded),
                      label: Text(_isProcessing ? 'Cropping...' : 'Crop & Upload'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
