import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:locato/core/services/ocr_service.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../controllers/shopping_list_controller.dart';
import '../../../../l10n/app_localizations.dart';

class ListScannerBottomSheet extends ConsumerStatefulWidget {
  const ListScannerBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const ListScannerBottomSheet(),
    );
  }

  @override
  ConsumerState<ListScannerBottomSheet> createState() =>
      _ListScannerBottomSheetState();
}

class _ListScannerBottomSheetState
    extends ConsumerState<ListScannerBottomSheet> {
  TextRecognitionScript _selectedScript = TextRecognitionScript.latin;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.createShoppingList,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text('${l10n.ocrLanguage}: ',
                      style: const TextStyle(fontSize: 14)),
                  ChoiceChip(
                    label: Text(l10n.english,
                        style: const TextStyle(fontSize: 12)),
                    selected: _selectedScript == TextRecognitionScript.latin,
                    onSelected: (val) => setState(
                        () => _selectedScript = TextRecognitionScript.latin),
                  ),
                  ChoiceChip(
                    label:
                        Text(l10n.hindi, style: const TextStyle(fontSize: 12)),
                    selected:
                        _selectedScript == TextRecognitionScript.devanagiri,
                    onSelected: (val) => setState(() =>
                        _selectedScript = TextRecognitionScript.devanagiri),
                  ),
                ],
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: Text(l10n.fromCamera),
              onTap: () => _handleCamera(context, ref),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(l10n.fromGallery),
              onTap: () => _handleGallery(context, ref),
            ),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: Text(l10n.manualEntry),
              onTap: () {
                Navigator.pop(context);
                context.push('/shopping-list/manual');
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCamera(BuildContext context, WidgetRef ref) async {
    final ocrService = ref.read(ocrServiceProvider);
    final listNotifier = ref.read(shoppingListControllerProvider.notifier);

    final result = await Navigator.of(context).push<CameraResult>(
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          initialMode: CameraMode.photo,
          onMediaCaptured: (result) => Navigator.of(context).pop(result),
        ),
      ),
    );

    if (result != null && mounted) {
      final croppedPath = await _cropImage(result.path);
      if (croppedPath != null && mounted) {
        final navigator = Navigator.of(context);
        navigator.pop(); // Close bottom sheet
        _processImage(navigator.context, croppedPath, ocrService, listNotifier);
      }
    }
  }

  Future<void> _handleGallery(BuildContext context, WidgetRef ref) async {
    try {
      final picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null && mounted) {
        final croppedPath = await _cropImage(image.path);
        if (croppedPath != null && mounted) {
          final ocrService = ref.read(ocrServiceProvider);
          final listNotifier =
              ref.read(shoppingListControllerProvider.notifier);
          final navigator = Navigator.of(context);
          navigator.pop(); // Close bottom sheet
          _processImage(
              navigator.context, croppedPath, ocrService, listNotifier);
        }
      }
    } catch (e) {
      debugPrint('ListScannerBottomSheet: Error picking image: $e');
    }
  }

  Future<String?> _cropImage(String path) async {
    final l10n = AppLocalizations.of(context)!;
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: l10n.cropImage,
          toolbarColor: Colors.deepPurple,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false,
        ),
        IOSUiSettings(
          title: l10n.cropImage,
        ),
      ],
    );
    return croppedFile?.path;
  }

  Future<void> _processImage(
    BuildContext context,
    String path,
    OCRService ocrService,
    ShoppingListNotifier listNotifier,
  ) async {
    // Show loading dialog on the root navigator to ensure it's on top of everything
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final text =
          await ocrService.recognizeText(path, script: _selectedScript);
      debugPrint('Raw OCR Text: $text');
      listNotifier.parseAndSet(text);

      // Dismiss loading dialog using root navigator
      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
        context.push('/shopping-list/review');
      }
    } catch (e) {
      debugPrint('OCR Error: $e');
      // Dismiss loading dialog using root navigator
      if (context.mounted) {
        final l10n = AppLocalizations.of(context)!;
        Navigator.of(context, rootNavigator: true).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.somethingWentWrong}: $e')),
        );
      }
    }
  }
}
