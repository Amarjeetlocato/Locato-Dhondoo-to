import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// YouTube Shorts / Instagram style Video Frame Scrubber & Cover Photo selector
class ReelFrameScrubber extends StatefulWidget {
  final String? videoPath;
  final String? currentCoverUrl;
  final ValueChanged<String>? onCoverSelected;
  final VoidCallback? onPickCustomCover;

  const ReelFrameScrubber({
    super.key,
    this.videoPath,
    this.currentCoverUrl,
    this.onCoverSelected,
    this.onPickCustomCover,
  });

  @override
  State<ReelFrameScrubber> createState() => _ReelFrameScrubberState();
}

class _ReelFrameScrubberState extends State<ReelFrameScrubber> {
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasCover =
        widget.currentCoverUrl != null && widget.currentCoverUrl!.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.movie_filter_outlined,
                  color: Colors.purple, size: 20),
              const SizedBox(width: 8),
              Text(
                'Reel Cover (9:16 Vertical)',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: widget.onPickCustomCover,
                icon: const Icon(Icons.photo_camera_outlined, size: 15),
                label:
                    const Text('Custom Photo', style: TextStyle(fontSize: 12)),
                style: TextButton.styleFrom(foregroundColor: Colors.purple),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Main 9:16 Vertical Preview Container
          Row(
            children: [
              Container(
                width: 100,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.purple.shade300, width: 2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: hasCover
                      ? CommonNetworkImage(
                          imageUrl: widget.currentCoverUrl,
                          fit: BoxFit.cover,
                        )
                      : (widget.videoPath != null &&
                              widget.videoPath!.isNotEmpty
                          ? (kIsWeb
                              ? const Center(
                                  child: Icon(Icons.play_circle_outline,
                                      size: 32, color: Colors.purple),
                                )
                              : Image.file(
                                  File(widget.videoPath!),
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Center(
                                    child: Icon(Icons.video_file_outlined,
                                        size: 32, color: Colors.grey),
                                  ),
                                ))
                          : const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_outlined,
                                      size: 28, color: Colors.grey),
                                  SizedBox(height: 4),
                                  Text(
                                    'No Cover',
                                    style: TextStyle(
                                        fontSize: 10, color: Colors.grey),
                                  ),
                                ],
                              ),
                            )),
                ),
              ),
              const SizedBox(width: 16),

              // Timeline Scrubber Controls
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Video Frame Cover',
                      style:
                          TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Slide along the video timeline to select your cover frame preview.',
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 12),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: Colors.purple,
                        inactiveTrackColor:
                            Colors.purple.withValues(alpha: 0.15),
                        thumbColor: Colors.purple,
                        overlayColor: Colors.purple.withValues(alpha: 0.2),
                        trackHeight: 6,
                      ),
                      child: Slider(
                        value: _sliderValue,
                        onChanged: widget.videoPath != null
                            ? (val) {
                                setState(() => _sliderValue = val);
                              }
                            : null,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('0:00',
                            style: TextStyle(
                                fontSize: 10, color: Colors.grey.shade600)),
                        Text('Frame Preview',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple.shade700)),
                        Text('End',
                            style: TextStyle(
                                fontSize: 10, color: Colors.grey.shade600)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
