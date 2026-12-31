import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/status/presentation/controllers/status_editor_controller.dart';

class StatusCanvas extends ConsumerWidget {
  final String shopId;

  const StatusCanvas({
    super.key,
    required this.shopId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(statusEditorControllerProvider);
    final notifier = ref.read(statusEditorControllerProvider.notifier);
    final isDarkBg = state.selectedBgColor.computeLuminance() < 0.5;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Canvas Background Layer
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: state.selectedBgColor,
            border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          ),
        ),

        // Empty Canvas Placeholder Hint
        if (state.selectedImageBytes == null && state.statusText.isEmpty)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.touch_app_rounded,
                size: 44,
                color: isDarkBg ? Colors.white38 : Colors.black26,
              ),
              const SizedBox(height: 8),
              Text(
                'Select a photo below or tap "T" to add text',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: isDarkBg ? Colors.white54 : Colors.black45,
                ),
              ),
            ],
          ),

        // Selected Image Overlay with Scale Slider
        if (state.selectedImageBytes != null)
          Positioned.fill(
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Transform.scale(
                          scale: state.imageScale,
                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.85,
                              maxHeight:
                                  MediaQuery.of(context).size.height * 0.45,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.memory(
                                state.selectedImageBytes!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        // Remove Image Button
                        Positioned(
                          top: 4,
                          right: 4,
                          child: CircleAvatar(
                            radius: 14,
                            backgroundColor:
                                Colors.black.withValues(alpha: 0.7),
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.close,
                                  size: 16, color: Colors.white),
                              onPressed: notifier.removeImage,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Image Scale Controls
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.zoom_out,
                              color: Colors.white70, size: 16),
                          SizedBox(
                            width: 140,
                            child: Slider(
                              value: state.imageScale,
                              min: 0.5,
                              max: 1.6,
                              activeColor: Colors.orange,
                              inactiveColor: Colors.white30,
                              onChanged: notifier.setImageScale,
                            ),
                          ),
                          const Icon(Icons.zoom_in,
                              color: Colors.white70, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

        // Text Overlay Layer
        if (state.statusText.isNotEmpty)
          Positioned(
            bottom: state.selectedImageBytes != null ? 30 : null,
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.88,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: state.textBgColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: state.textBgColor != Colors.transparent
                    ? const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                        )
                      ]
                    : null,
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Text(
                    state.statusText,
                    textAlign: TextAlign.center,
                    style: state.selectedTextStyle,
                  ),
                  // Remove Text Icon
                  Positioned(
                    top: -12,
                    right: -12,
                    child: GestureDetector(
                      onTap: notifier.removeText,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

        // Floating Action Send Button
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton(
            backgroundColor: Colors.orange.shade800,
            foregroundColor: Colors.white,
            elevation: 6,
            onPressed: state.isPublishing
                ? null
                : () => notifier.publishDailyStatus(
                      shopId: shopId,
                      context: context,
                    ),
            child: state.isPublishing
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : const Icon(Icons.send_rounded, size: 24),
          ),
        ),
      ],
    );
  }
}
