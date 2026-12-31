import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';

/// Enum to specify supported media modes in form picker
enum FormMediaMode {
  imageOnly,
  videoOnly,
  imageAndVideo,
}

/// Selected media item wrapper containing XFile, bytes and type metadata
class SelectedMediaItem {
  final XFile file;
  final Uint8List? bytes;
  final MediaType type;
  final String? previewPath;

  SelectedMediaItem({
    required this.file,
    this.bytes,
    required this.type,
    this.previewPath,
  });

  bool get isVideo => type == MediaType.video;
  bool get isImage => type == MediaType.image;
}

/// Reusable Form Media Picker Widget providing recent phone media selection,
/// camera integration, and multi-file tray preview.
class CommonMediaPickerWidget extends ConsumerStatefulWidget {
  final FormMediaMode mediaMode;
  final int maxSelection;
  final ValueChanged<List<SelectedMediaItem>>? onMediaSelected;
  final List<SelectedMediaItem> initialSelectedMedia;

  const CommonMediaPickerWidget({
    super.key,
    this.mediaMode = FormMediaMode.imageAndVideo,
    this.maxSelection = 5,
    this.onMediaSelected,
    this.initialSelectedMedia = const [],
  });

  @override
  ConsumerState<CommonMediaPickerWidget> createState() =>
      _CommonMediaPickerWidgetState();
}

class _CommonMediaPickerWidgetState
    extends ConsumerState<CommonMediaPickerWidget> {
  final List<SelectedMediaItem> _selectedMedia = [];
  final List<XFile> _recentPhoneMedia = [];
  bool _isLoadingRecent = false;

  @override
  void initState() {
    super.initState();
    _selectedMedia.addAll(widget.initialSelectedMedia);
    _loadRecentPhoneMedia();
  }

  Future<void> _loadRecentPhoneMedia() async {
    setState(() => _isLoadingRecent = true);
    try {
      final picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage(
        limit: 10,
        requestFullMetadata: false,
      );
      if (mounted && images.isNotEmpty) {
        setState(() {
          _recentPhoneMedia.clear();
          _recentPhoneMedia.addAll(images);
        });
      }
    } catch (e) {
      debugPrint('CommonMediaPickerWidget: Error loading recent media: $e');
    } finally {
      if (mounted) setState(() => _isLoadingRecent = false);
    }
  }

  Future<void> _addXFile(XFile file, MediaType type) async {
    if (_selectedMedia.length >= widget.maxSelection) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Maximum ${widget.maxSelection} items allowed'),
        ),
      );
      return;
    }

    final bytes = await file.readAsBytes();
    final item = SelectedMediaItem(
      file: file,
      bytes: bytes,
      type: type,
      previewPath: file.path,
    );

    setState(() {
      _selectedMedia.add(item);
    });

    widget.onMediaSelected?.call(List.unmodifiable(_selectedMedia));
  }

  void _removeItem(int index) {
    setState(() {
      _selectedMedia.removeAt(index);
    });
    widget.onMediaSelected?.call(List.unmodifiable(_selectedMedia));
  }

  Future<void> _showSourceBottomSheet() async {
    final allowVideo = widget.mediaMode != FormMediaMode.imageOnly;
    final allowImage = widget.mediaMode != FormMediaMode.videoOnly;

    final mediaFile = await MediaSourceBottomSheet.show(
      context,
      allowVideo: allowVideo,
      allowImage: allowImage,
    );

    if (mediaFile != null && mounted) {
      final xFile = XFile(mediaFile.path);
      await _addXFile(xFile, mediaFile.type);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.mediaMode == FormMediaMode.videoOnly
                      ? Icons.videocam_rounded
                      : Icons.perm_media_rounded,
                  color: Colors.orange.shade800,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Media Attachments',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Selected ${_selectedMedia.length} of ${widget.maxSelection}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _showSourceBottomSheet,
                icon: const Icon(Icons.add_a_photo_outlined, size: 16),
                label: const Text('Add Media', style: TextStyle(fontSize: 12)),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.orange.shade800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Selected Media Grid/List (If any items selected)
          if (_selectedMedia.isNotEmpty) ...[
            SizedBox(
              height: 90,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedMedia.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final item = _selectedMedia[index];
                  return Stack(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.orange, width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: item.bytes != null
                              ? Image.memory(
                                  item.bytes!,
                                  fit: BoxFit.cover,
                                )
                              : (kIsWeb
                                  ? Container(
                                      color: Colors.grey.shade300,
                                      child: const Icon(Icons.image),
                                    )
                                  : Image.file(
                                      File(item.file.path),
                                      fit: BoxFit.cover,
                                    )),
                        ),
                      ),
                      if (item.isVideo)
                        Positioned.fill(
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () => _removeItem(index),
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Phone Recent Media Quick Tray
          Row(
            children: [
              const Icon(Icons.photo_library_outlined,
                  size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                'Recent Phone Storage',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
              const Spacer(),
              if (_isLoadingRecent)
                const SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(strokeWidth: 1.5),
                ),
            ],
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 76,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _recentPhoneMedia.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return GestureDetector(
                    onTap: _showSourceBottomSheet,
                    child: Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.orange.shade300,
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.orange.shade800,
                            size: 22,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Choose',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final xFile = _recentPhoneMedia[index - 1];
                final isVideo = xFile.path.toLowerCase().endsWith('.mp4') ||
                    xFile.path.toLowerCase().endsWith('.mov');

                return GestureDetector(
                  onTap: () => _addXFile(
                    xFile,
                    isVideo ? MediaType.video : MediaType.image,
                  ),
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: kIsWeb
                                ? Image.network(xFile.path, fit: BoxFit.cover)
                                : Image.file(File(xFile.path),
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                          color: Colors.grey.shade200,
                                          child: const Icon(Icons.broken_image,
                                              size: 20, color: Colors.grey),
                                        )),
                          ),
                          if (isVideo)
                            Positioned.fill(
                              child: Container(
                                color: Colors.black26,
                                child: const Center(
                                  child: Icon(Icons.play_circle_fill,
                                      color: Colors.white, size: 24),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
