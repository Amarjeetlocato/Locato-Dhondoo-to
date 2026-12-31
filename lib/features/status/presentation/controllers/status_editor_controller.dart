import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/features/shop/presentation/controllers/shop_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class StatusEditorState {
  final bool? isEditingMode;
  final Color selectedBgColor;
  final XFile? selectedImageFile;
  final Uint8List? selectedImageBytes;
  final double imageScale;
  final String statusText;
  final TextStyle selectedTextStyle;
  final Color textBgColor;
  final String fontFamilyName;
  final bool isPublishing;
  final List<XFile> recentGalleryImages;
  final bool isLoadingGallery;

  const StatusEditorState({
    this.isEditingMode,
    this.selectedBgColor = Colors.white,
    this.selectedImageFile,
    this.selectedImageBytes,
    this.imageScale = 1.0,
    this.statusText = '',
    this.selectedTextStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.black87,
    ),
    this.textBgColor = Colors.transparent,
    this.fontFamilyName = 'Modern',
    this.isPublishing = false,
    this.recentGalleryImages = const [],
    this.isLoadingGallery = false,
  });

  StatusEditorState copyWith({
    bool? isEditingMode,
    Color? selectedBgColor,
    XFile? selectedImageFile,
    bool clearImage = false,
    Uint8List? selectedImageBytes,
    double? imageScale,
    String? statusText,
    TextStyle? selectedTextStyle,
    Color? textBgColor,
    String? fontFamilyName,
    bool? isPublishing,
    List<XFile>? recentGalleryImages,
    bool? isLoadingGallery,
  }) {
    return StatusEditorState(
      isEditingMode: isEditingMode ?? this.isEditingMode,
      selectedBgColor: selectedBgColor ?? this.selectedBgColor,
      selectedImageFile:
          clearImage ? null : (selectedImageFile ?? this.selectedImageFile),
      selectedImageBytes:
          clearImage ? null : (selectedImageBytes ?? this.selectedImageBytes),
      imageScale: imageScale ?? this.imageScale,
      statusText: statusText ?? this.statusText,
      selectedTextStyle: selectedTextStyle ?? this.selectedTextStyle,
      textBgColor: textBgColor ?? this.textBgColor,
      fontFamilyName: fontFamilyName ?? this.fontFamilyName,
      isPublishing: isPublishing ?? this.isPublishing,
      recentGalleryImages: recentGalleryImages ?? this.recentGalleryImages,
      isLoadingGallery: isLoadingGallery ?? this.isLoadingGallery,
    );
  }
}

class StatusEditorNotifier extends Notifier<StatusEditorState> {
  @override
  StatusEditorState build() => const StatusEditorState();

  void setEditingMode(bool isEditing) {
    state = state.copyWith(isEditingMode: isEditing);
  }

  void setBgColor(Color color) {
    state = state.copyWith(selectedBgColor: color);
  }

  void setImage(XFile file, Uint8List bytes) {
    final updatedList = List<XFile>.from(state.recentGalleryImages);
    if (!updatedList.any((img) => img.path == file.path)) {
      updatedList.insert(0, file);
    }
    state = state.copyWith(
      selectedImageFile: file,
      selectedImageBytes: bytes,
      recentGalleryImages: updatedList,
    );
  }

  void removeImage() {
    state = state.copyWith(clearImage: true);
  }

  void setImageScale(double scale) {
    state = state.copyWith(imageScale: scale);
  }

  void setText({
    required String text,
    required TextStyle style,
    required Color bgColor,
    required String fontFamily,
  }) {
    state = state.copyWith(
      statusText: text,
      selectedTextStyle: style,
      textBgColor: bgColor,
      fontFamilyName: fontFamily,
    );
  }

  void removeText() {
    state = state.copyWith(statusText: '');
  }

  void resetCanvas() {
    state = state.copyWith(
      isEditingMode: true,
      statusText: '',
      clearImage: true,
      selectedBgColor: Colors.white,
      imageScale: 1.0,
    );
  }

  Future<void> loadRecentGalleryImages() async {
    state = state.copyWith(isLoadingGallery: true);
    try {
      final picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage(
        limit: 10,
        requestFullMetadata: false,
      );
      if (images.isNotEmpty) {
        state = state.copyWith(recentGalleryImages: images);
      }
    } catch (_) {
    } finally {
      state = state.copyWith(isLoadingGallery: false);
    }
  }

  Future<void> pickSingleImage() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (picked != null) {
        final bytes = await picked.readAsBytes();
        setImage(picked, bytes);
      }
    } catch (_) {}
  }

  String colorToHex(Color color) {
    return '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  Future<bool> publishDailyStatus({
    required String shopId,
    required BuildContext context,
  }) async {
    if (state.statusText.isEmpty && state.selectedImageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select an image or add status text')),
      );
      return false;
    }

    state = state.copyWith(isPublishing: true);

    try {
      String imageUrl = '';

      if (state.selectedImageFile != null) {
        final mediaService = ref.read(mediaServiceProvider);
        final uploadRes = await mediaService.uploadXFile(
          state.selectedImageFile!,
          folder: 'daily_status',
        );

        if (uploadRes != null && uploadRes.url.isNotEmpty) {
          imageUrl = uploadRes.url;
        }
      }

      final bgColorHex = colorToHex(state.selectedBgColor);
      await ref.read(shopManagementControllerProvider.notifier).patchShop(
        shopId: shopId,
        details: {
          'dailyStatus': state.statusText,
          'dailyStatusText': state.statusText,
          'dailyStatusImageUrl': imageUrl,
          'dailyStatusBgColor': bgColorHex,
          'dailyStatusUpdatedAt': DateTime.now().toIso8601String(),
        },
      );

      state = state.copyWith(
        isPublishing: false,
        isEditingMode: false,
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('⚡ Daily Status Published! Live ring activated.'),
            backgroundColor: Colors.green,
          ),
        );
      }
      return true;
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to publish status: $e')),
        );
      }
      return false;
    } finally {
      state = state.copyWith(isPublishing: false);
    }
  }
}

final statusEditorControllerProvider =
    NotifierProvider<StatusEditorNotifier, StatusEditorState>(
  StatusEditorNotifier.new,
);
