import 'dart:io' show Directory;
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:locato/core/l10n/l10n_extension.dart';
import 'camera_controller.dart';
import 'camera_service.dart';
import 'camera_result.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class CameraScreen extends ConsumerStatefulWidget {
  final CameraMode initialMode;
  final CameraAspectRatios? aspectRatio;
  final Function(CameraResult) onMediaCaptured;

  const CameraScreen({
    super.key,
    this.initialMode = CameraMode.photo,
    this.aspectRatio,
    required this.onMediaCaptured,
  });

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> {
  late final CameraService _cameraService;
  bool _handled = false;

  @override
  void initState() {
    super.initState();
    _cameraService = ref.read(cameraServiceProvider);
    _cameraService.logEvent('Camera Opened');
  }

  @override
  void dispose() {
    _cameraService.logEvent('Camera Closed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return Scaffold(
        body: Center(
          child: Text(context.l10n.cameraNotSupportedOnWeb),
        ),
      );
    }

    final service = ref.read(cameraServiceProvider);
    
    return Scaffold(
      body: Stack(
        children: [
          CameraAwesomeBuilder.awesome(
            saveConfig: widget.initialMode == CameraMode.photo 
                ? SaveConfig.photo(
                    pathBuilder: (sensors) async {
                      final extDir = await getTemporaryDirectory();
                      final testPath = p.join(extDir.path, 'test');
                      await Directory(testPath).create(recursive: true);
                      final String filePath = p.join(testPath, '${DateTime.now().millisecondsSinceEpoch}.jpg');
                      return SingleCaptureRequest(filePath, sensors.first);
                    },
                  ) 
                : SaveConfig.video(
                    pathBuilder: (sensors) async {
                      final extDir = await getTemporaryDirectory();
                      final testPath = p.join(extDir.path, 'test');
                      await Directory(testPath).create(recursive: true);
                      final String filePath = p.join(testPath, '${DateTime.now().millisecondsSinceEpoch}.mp4');
                      return SingleCaptureRequest(filePath, sensors.first);
                    },
                  ),
            onMediaTap: (mediaCapture) {
              if (_handled) return;
              mediaCapture.captureRequest.when(
                single: (request) async {
                  final file = request.file;
                  if (file != null && !_handled) {
                    _handled = true;
                    final result = await service.processCapturedMedia(
                      file.path,
                      widget.initialMode == CameraMode.photo ? MediaType.image : MediaType.video,
                    );
                    widget.onMediaCaptured(result);
                  }
                },
                multiple: (_) {},
              );
            },
            onMediaCaptureEvent: (mediaCapture) {
              if (_handled) return;
              if (mediaCapture.status == MediaCaptureStatus.capturing) return;
              if (mediaCapture.status == MediaCaptureStatus.success) {
                mediaCapture.captureRequest.when(
                  single: (request) async {
                    final file = request.file;
                    if (file != null && !_handled) {
                      _handled = true;
                      final result = await service.processCapturedMedia(
                        file.path,
                        widget.initialMode == CameraMode.photo ? MediaType.image : MediaType.video,
                      );
                      widget.onMediaCaptured(result);
                    }
                  },
                  multiple: (_) {},
                );
              }
            },
            sensorConfig: SensorConfig.single(
              sensor: Sensor.position(SensorPosition.back),
              flashMode: FlashMode.none,
              aspectRatio: widget.aspectRatio ?? (widget.initialMode == CameraMode.video ? CameraAspectRatios.ratio_16_9 : CameraAspectRatios.ratio_4_3),
            ),
            previewFit: CameraPreviewFit.fitWidth,
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 12,
            child: SafeArea(
              child: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black54,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.close_rounded, size: 28),
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
