import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/media/services/media_permission_service.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/quick_status_composer_modal.dart';

enum StudioMediaTypeFilter { all, videos, photos }

enum TargetFormMode { product, services, reels, status }

extension TargetFormModeExtension on TargetFormMode {
  String get label {
    switch (this) {
      case TargetFormMode.product:
        return 'Product';
      case TargetFormMode.services:
        return 'Service';
      case TargetFormMode.reels:
        return 'Reel';
      case TargetFormMode.status:
        return 'Status';
    }
  }

  IconData get icon {
    switch (this) {
      case TargetFormMode.product:
        return Icons.shopping_bag_outlined;
      case TargetFormMode.services:
        return Icons.build_circle_outlined;
      case TargetFormMode.reels:
        return Icons.movie_creation_outlined;
      case TargetFormMode.status:
        return Icons.bolt_outlined;
    }
  }
}

class CreatorStudioScreen extends ConsumerStatefulWidget {
  final TargetFormMode initialMode;

  const CreatorStudioScreen({
    super.key,
    this.initialMode = TargetFormMode.product,
  });

  @override
  ConsumerState<CreatorStudioScreen> createState() =>
      _CreatorStudioScreenState();
}

class _CreatorStudioScreenState extends ConsumerState<CreatorStudioScreen> {
  late TargetFormMode _currentMode;
  StudioMediaTypeFilter _mediaFilter = StudioMediaTypeFilter.all;
  final List<XFile> _galleryItems = [];
  XFile? _selectedFile;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _currentMode = widget.initialMode;
    _requestPermissionAndLoadMedia();
  }

  Future<void> _requestPermissionAndLoadMedia() async {
    setState(() => _isLoading = true);
    try {
      final granted = await MediaPermissionService.requestGalleryPermission();
      if (!granted) {
        debugPrint('CreatorStudioScreen: Gallery permission denied');
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      final picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage(
        limit: 20,
        requestFullMetadata: false,
      );
      if (mounted) {
        setState(() {
          _galleryItems.clear();
          _galleryItems.addAll(images);
          if (images.isNotEmpty) {
            _selectedFile = images.first;
          }
        });
      }
    } catch (e) {
      debugPrint('CreatorStudioScreen: Permission / Load Error: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _captureFromCamera() async {
    final cameraGranted =
        await MediaPermissionService.requestCameraPermission();
    if (!cameraGranted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Camera permission required')),
        );
      }
      return;
    }

    try {
      if (!mounted) return;
      final isVideoMode = _currentMode == TargetFormMode.reels;
      final mediaFile = isVideoMode
          ? await MediaPickerService.pickVideoFromCamera(context)
          : await MediaPickerService.pickImageFromCamera(context);

      if (mediaFile != null && mounted) {
        final xFile = XFile(mediaFile.path);
        setState(() {
          _selectedFile = xFile;
          _galleryItems.insert(0, xFile);
        });
      }
    } catch (e) {
      debugPrint('CreatorStudioScreen camera capture error: $e');
    }
  }

  void _proceedToForm() {
    if (_selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select or capture a media item')),
      );
      return;
    }

    final payload = <String, dynamic>{
      'mediaPaths': [_selectedFile!.path],
      'filePath': _selectedFile!.path,
    };

    switch (_currentMode) {
      case TargetFormMode.product:
        context.push('${AppRoutes.account}/${AppRoutes.addProduct}',
            extra: payload);
        break;
      case TargetFormMode.services:
        context.push('${AppRoutes.account}/${AppRoutes.addService}',
            extra: payload);
        break;
      case TargetFormMode.reels:
        context.push('${AppRoutes.account}/${AppRoutes.addReel}',
            extra: payload);
        break;
      case TargetFormMode.status:
        Navigator.pop(context);
        final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
        final shopId = (dashboard?['shopId'] ??
                dashboard?['businessId'] ??
                dashboard?['id'] ??
                '')
            .toString();
        QuickStatusComposerModal.show(context, ref, shopId: shopId);
        break;
    }
  }

  bool _isVideoFile(String path) {
    final lower = path.toLowerCase();
    return lower.endsWith('.mp4') ||
        lower.endsWith('.mov') ||
        lower.endsWith('.avi') ||
        lower.endsWith('.mkv') ||
        lower.endsWith('.webm');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final filteredItems = _galleryItems.where((item) {
      final isVid = _isVideoFile(item.path);
      if (_mediaFilter == StudioMediaTypeFilter.videos) return isVid;
      if (_mediaFilter == StudioMediaTypeFilter.photos) return !isVid;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: isDark ? Colors.black : Colors.grey.shade900,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Top Bar Header (YouTube Creator Studio Style)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded,
                        color: Colors.white, size: 26),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Upload from gallery',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  // Filter Dropdown: Videos v | Photos v | All v
                  DropdownButton<StudioMediaTypeFilter>(
                    value: _mediaFilter,
                    dropdownColor: Colors.grey.shade900,
                    underline: const SizedBox.shrink(),
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: Colors.white70, size: 20),
                    items: const [
                      DropdownMenuItem(
                        value: StudioMediaTypeFilter.all,
                        child: Text('All Media',
                            style:
                                TextStyle(color: Colors.white, fontSize: 13)),
                      ),
                      DropdownMenuItem(
                        value: StudioMediaTypeFilter.videos,
                        child: Text('Videos ˅',
                            style:
                                TextStyle(color: Colors.white, fontSize: 13)),
                      ),
                      DropdownMenuItem(
                        value: StudioMediaTypeFilter.photos,
                        child: Text('Photos ˅',
                            style:
                                TextStyle(color: Colors.white, fontSize: 13)),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _mediaFilter = val);
                    },
                  ),
                ],
              ),
            ),

            // 2. Media Grid Viewport (3-Column YouTube Gallery Grid)
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.orange))
                  : GridView.builder(
                      padding: const EdgeInsets.all(4),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 3,
                        mainAxisSpacing: 3,
                      ),
                      itemCount: filteredItems.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          // Camera Capture Action Tile
                          return GestureDetector(
                            onTap: _captureFromCamera,
                            child: Container(
                              color: Colors.grey.shade800,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt_rounded,
                                      color: Colors.white, size: 30),
                                  SizedBox(height: 4),
                                  Text(
                                    'Camera',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        final item = filteredItems[index - 1];
                        final isSelected = _selectedFile?.path == item.path;
                        final isVid = _isVideoFile(item.path);

                        return GestureDetector(
                          onTap: () => setState(() => _selectedFile = item),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.file(
                                File(item.path),
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: Colors.grey.shade800,
                                  child: const Icon(Icons.broken_image_rounded,
                                      color: Colors.white38),
                                ),
                              ),

                              // Duration Badge for Videos (e.g. 0:10, 0:48)
                              if (isVid)
                                Positioned(
                                  bottom: 4,
                                  right: 4,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.black.withValues(alpha: 0.75),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: const Text(
                                      '0:15',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                              // Selected Overlay Border & Checkmark
                              if (isSelected)
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.orange, width: 3),
                                    color: Colors.orange.withValues(alpha: 0.2),
                                  ),
                                  child: const Align(
                                    alignment: Alignment.topRight,
                                    child: Padding(
                                      padding: EdgeInsets.all(4),
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.orange,
                                        child: Icon(Icons.check,
                                            size: 12, color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
            ),

            // 3. YouTube-Style Bottom Creator Mode Slider Bar
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              color: Colors.black,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: TargetFormMode.values.map((mode) {
                        final isCurrent = _currentMode == mode;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentMode = mode;
                                if (mode == TargetFormMode.reels) {
                                  _mediaFilter = StudioMediaTypeFilter.videos;
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? Colors.grey.shade800
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                mode.label,
                                style: TextStyle(
                                  color:
                                      isCurrent ? Colors.white : Colors.white54,
                                  fontSize: 14,
                                  fontWeight: isCurrent
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Proceed Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                        onPressed: _proceedToForm,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                        label: Text(
                          'Next (${_currentMode.label})',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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
