import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'camera_service.dart';

enum CameraMode { photo, video }

class CameraState {
  final CameraMode mode;
  final bool isRecording;
  final bool isFlashOn;
  final bool isFrontCamera;
  final double zoom;

  CameraState({
    this.mode = CameraMode.photo,
    this.isRecording = false,
    this.isFlashOn = false,
    this.isFrontCamera = false,
    this.zoom = 0.0,
  });

  CameraState copyWith({
    CameraMode? mode,
    bool? isRecording,
    bool? isFlashOn,
    bool? isFrontCamera,
    double? zoom,
  }) {
    return CameraState(
      mode: mode ?? this.mode,
      isRecording: isRecording ?? this.isRecording,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      zoom: zoom ?? this.zoom,
    );
  }
}

final cameraControllerProvider =
    NotifierProvider<CameraController, CameraState>(CameraController.new);

class CameraController extends Notifier<CameraState> {
  @override
  CameraState build() => CameraState();

  CameraService get _service => ref.read(cameraServiceProvider);

  void setMode(CameraMode mode) {
    state = state.copyWith(mode: mode);
    _service.logEvent('Camera mode changed to $mode');
  }

  void toggleFlash() {
    state = state.copyWith(isFlashOn: !state.isFlashOn);
    _service.logEvent('Flash toggled: ${state.isFlashOn}');
  }

  void toggleCamera() {
    state = state.copyWith(isFrontCamera: !state.isFrontCamera);
    _service
        .logEvent('Camera switched: ${state.isFrontCamera ? 'Front' : 'Back'}');
  }

  void setRecording(bool isRecording) {
    state = state.copyWith(isRecording: isRecording);
    _service.logEvent(
        isRecording ? 'Video recording started' : 'Video recording stopped');
  }

  void setZoom(double zoom) {
    state = state.copyWith(zoom: zoom);
  }
}
