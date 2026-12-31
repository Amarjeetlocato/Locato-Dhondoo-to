import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/forms/common/common_media_picker_widget.dart';

/// Form Mode enum representing target creation flows
enum TargetFormMode {
  product,
  reels,
  services,
  shop,
}

extension TargetFormModeExtension on TargetFormMode {
  String get label {
    switch (this) {
      case TargetFormMode.product:
        return 'Product';
      case TargetFormMode.reels:
        return 'Reel';
      case TargetFormMode.services:
        return 'Service';
      case TargetFormMode.shop:
        return 'Shop';
    }
  }

  IconData get icon {
    switch (this) {
      case TargetFormMode.product:
        return Icons.shopping_bag_outlined;
      case TargetFormMode.reels:
        return Icons.movie_creation_outlined;
      case TargetFormMode.services:
        return Icons.build_circle_outlined;
      case TargetFormMode.shop:
        return Icons.storefront_outlined;
    }
  }

  Color get themeColor {
    switch (this) {
      case TargetFormMode.product:
        return Colors.blue.shade700;
      case TargetFormMode.reels:
        return Colors.purple.shade700;
      case TargetFormMode.services:
        return Colors.teal.shade700;
      case TargetFormMode.shop:
        return Colors.orange.shade800;
    }
  }
}

/// Screen containing the common media picker and a top-right context switcher
/// that seamlessly toggles target creation form mode between Product, Reels, Services, and Shop.
class FormMediaPickerScreen extends ConsumerStatefulWidget {
  final TargetFormMode initialMode;

  const FormMediaPickerScreen({
    super.key,
    this.initialMode = TargetFormMode.product,
  });

  @override
  ConsumerState<FormMediaPickerScreen> createState() =>
      _FormMediaPickerScreenState();
}

class _FormMediaPickerScreenState extends ConsumerState<FormMediaPickerScreen> {
  late TargetFormMode _selectedMode;
  List<SelectedMediaItem> _attachedMedia = [];
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedMode = widget.initialMode;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _onMediaSelected(List<SelectedMediaItem> mediaList) {
    setState(() {
      _attachedMedia = mediaList;
    });
  }

  void _proceedToForm() {
    final mediaPaths = _attachedMedia.map((m) => m.file.path).toList();

    final payload = <String, dynamic>{
      'title': _titleController.text.trim(),
      'description': _descController.text.trim(),
      'mediaPaths': mediaPaths,
      'attachedMedia': _attachedMedia,
    };

    switch (_selectedMode) {
      case TargetFormMode.product:
        context.push('${AppRoutes.account}/${AppRoutes.addProduct}',
            extra: payload);
        break;
      case TargetFormMode.reels:
        context.push('${AppRoutes.account}/${AppRoutes.addReel}',
            extra: payload);
        break;
      case TargetFormMode.services:
        context.push('${AppRoutes.account}/${AppRoutes.addService}',
            extra: payload);
        break;
      case TargetFormMode.shop:
        context.push('${AppRoutes.account}/${AppRoutes.createShop}',
            extra: payload);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Create ${_selectedMode.label}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Top-right dropdown mode switcher
          PopupMenuButton<TargetFormMode>(
            initialValue: _selectedMode,
            tooltip: 'Switch Creation Form',
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: _selectedMode.themeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(_selectedMode.icon,
                      color: _selectedMode.themeColor, size: 18),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_drop_down,
                      color: _selectedMode.themeColor, size: 18),
                ],
              ),
            ),
            onSelected: (TargetFormMode newMode) {
              setState(() {
                _selectedMode = newMode;
              });
            },
            itemBuilder: (BuildContext context) {
              return TargetFormMode.values.map((mode) {
                return PopupMenuItem<TargetFormMode>(
                  value: mode,
                  child: Row(
                    children: [
                      Icon(mode.icon, color: mode.themeColor, size: 20),
                      const SizedBox(width: 10),
                      Text(
                        mode.label,
                        style: TextStyle(
                          fontWeight: _selectedMode == mode
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: _selectedMode == mode ? mode.themeColor : null,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList();
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Target Form Banner Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _selectedMode.themeColor.withValues(alpha: 0.15),
                      _selectedMode.themeColor.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _selectedMode.themeColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(_selectedMode.icon,
                        color: _selectedMode.themeColor, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_selectedMode.label} Creation Mode',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: _selectedMode.themeColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Attach phone photos or videos to initialize your ${_selectedMode.label.toLowerCase()} form.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Reusable Common Media Picker Widget
              CommonMediaPickerWidget(
                mediaMode: _selectedMode == TargetFormMode.reels
                    ? FormMediaMode.videoOnly
                    : FormMediaMode.imageAndVideo,
                maxSelection: _selectedMode == TargetFormMode.reels ? 1 : 5,
                onMediaSelected: _onMediaSelected,
              ),
              const SizedBox(height: 20),

              // Quick Input Details
              Text(
                'Quick Setup',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: '${_selectedMode.label} Title / Name',
                  hintText: 'Enter name...',
                  border: const OutlineInputBorder(),
                  prefixIcon: Icon(_selectedMode.icon, size: 20),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _descController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  hintText: 'Enter description...',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.notes_rounded, size: 20),
                ),
              ),
              const SizedBox(height: 24),

              // Submit / Action Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedMode.themeColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _proceedToForm,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    'Proceed to ${_selectedMode.label} Form',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
