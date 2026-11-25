import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show File;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class CameraTestScreen extends StatefulWidget {
  const CameraTestScreen({super.key});

  @override
  State<CameraTestScreen> createState() => _CameraTestScreenState();
}

class _CameraTestScreenState extends State<CameraTestScreen> {
  final ImagePicker _picker = ImagePicker();
  CameraResult? _result;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _handleLostData();
  }

  Future<void> _handleLostData() async {
    if (kIsWeb) return;
    try {
      final response = await _picker.retrieveLostData();
      if (response.isEmpty || response.file == null) return;
      final file = response.file!;
      final stats = await File(file.path).stat();
      if (mounted) {
        setState(() {
          _result = CameraResult(
            path: file.path,
            name: file.name.isNotEmpty ? file.name : 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg',
            type: MediaType.image,
            size: stats.size,
            captureTime: DateTime.now(),
          );
        });
      }
    } catch (e) {
      debugPrint('Error retrieving lost camera data: $e');
    }
  }

  Future<void> _openCamera() async {
    if (kIsWeb) {
      // On Web, CamerAwesome is not supported, use ImagePicker fallback
      setState(() => _isLoading = true);
      try {
        final XFile? file = await _picker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1280,
          maxHeight: 1280,
          imageQuality: 75,
        );
        if (file != null) {
          final bytes = await file.readAsBytes();
          setState(() {
            _result = CameraResult(
              path: file.path,
              name: file.name.isNotEmpty ? file.name : 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg',
              type: MediaType.image,
              size: bytes.length,
              captureTime: DateTime.now(),
            );
          });
        }
      } catch (e) {
        debugPrint('Web camera error: $e');
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
      return;
    }

    // On Android/iOS: Open CamerAwesome embedded in-app camera (Never launches system OS camera)
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          initialMode: CameraMode.photo,
          onMediaCaptured: (CameraResult result) {
            Navigator.of(context).pop();
            setState(() {
              _result = result;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.cameraTest)),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Processing captured photo...'),
                ],
              ),
            )
          : _result == null
              ? Center(
                  child: ElevatedButton.icon(
                    onPressed: _openCamera,
                    icon: const Icon(Icons.camera_alt),
                    label: Text(l10n.openCamera),
                  ),
                )
              : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 300,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: kIsWeb 
                        ? Image.network(_result!.path, fit: BoxFit.contain)
                        : Image.file(File(_result!.path), fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 16),
                  Text(l10n.metadata, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Divider(),
                  _buildMetaItem(l10n.fileName, _result!.name),
                  _buildMetaItem(l10n.filePath, _result!.path),
                  _buildMetaItem(l10n.fileSize, '${(_result!.size / 1024).toStringAsFixed(2)} KB'),
                  _buildMetaItem(l10n.captureTime, _result!.captureTime.toString()),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => setState(() => _result = null),
                      child: Text(l10n.retakePhoto),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildMetaItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
