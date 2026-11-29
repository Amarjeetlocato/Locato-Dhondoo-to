import 'package:flutter/material.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/camera/camera_result.dart';

class WebCameraScreen extends StatelessWidget {
  final CameraMode initialMode;
  final Function(CameraResult) onMediaCaptured;

  const WebCameraScreen({
    super.key,
    this.initialMode = CameraMode.photo,
    required this.onMediaCaptured,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
