// ignore_for_file: avoid_web_libraries_in_flutter
import 'dart:async';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class WebCameraScreen extends StatefulWidget {
  final CameraMode initialMode;
  final Function(CameraResult) onMediaCaptured;

  const WebCameraScreen({
    super.key,
    this.initialMode = CameraMode.photo,
    required this.onMediaCaptured,
  });

  @override
  State<WebCameraScreen> createState() => _WebCameraScreenState();
}

class _WebCameraScreenState extends State<WebCameraScreen> {
  html.VideoElement? _videoElement;
  html.MediaStream? _mediaStream;
  html.MediaRecorder? _mediaRecorder;
  final List<html.Blob> _recordedBlobs = [];

  bool _isInitialized = false;
  bool _hasError = false;
  String _errorCode = '';
  String _errorDetail = '';
  bool _isUsingFrontCamera = false;
  bool _isRecording = false;
  int _recordingSeconds = 0;
  Timer? _recordingTimer;
  late final String _viewTypeId;

  @override
  void initState() {
    super.initState();
    _viewTypeId = 'web-camera-view-${DateTime.now().microsecondsSinceEpoch}';
    _initWebCamera();
  }

  Future<void> _initWebCamera() async {
    try {
      _stopExistingStream();

      final videoElement = html.VideoElement()
        ..autoplay = true
        ..muted = true
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = 'cover';

      // Attach playsinline for iOS Safari
      videoElement.setAttribute('playsinline', 'true');
      videoElement.setAttribute('webkit-playsinline', 'true');

      // Register platform view for HTML video element
      ui_web.platformViewRegistry.registerViewFactory(
        _viewTypeId,
        (int viewId) => videoElement,
      );

      final constraints = {
        'video': {
          'facingMode': _isUsingFrontCamera ? 'user' : 'environment',
          'width': {'ideal': 1920},
          'height': {'ideal': 1080},
        },
        'audio': widget.initialMode == CameraMode.video,
      };

      final stream =
          await html.window.navigator.mediaDevices?.getUserMedia(constraints);
      if (stream == null) {
        if (mounted) {
          setState(() {
            _hasError = true;
            _errorCode = 'NOT_ACCESSIBLE';
          });
        }
        return;
      }

      _mediaStream = stream;
      videoElement.srcObject = stream;
      _videoElement = videoElement;

      if (mounted) {
        setState(() {
          _isInitialized = true;
          _hasError = false;
        });
      }
    } catch (e) {
      debugPrint('Web camera initialization failed: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          if (e.toString().contains('NotAllowedError')) {
            _errorCode = 'PERMISSION_DENIED';
          } else {
            _errorCode = 'CONNECT_ERROR';
            _errorDetail = e.toString();
          }
        });
      }
    }
  }

  void _stopExistingStream() {
    if (_mediaStream != null) {
      for (final track in _mediaStream!.getTracks()) {
        track.stop();
      }
      _mediaStream = null;
    }
  }

  Future<void> _switchCamera() async {
    setState(() {
      _isUsingFrontCamera = !_isUsingFrontCamera;
      _isInitialized = false;
    });
    await _initWebCamera();
  }

  Future<void> _takePhoto() async {
    if (_videoElement == null) return;
    try {
      final video = _videoElement!;
      final videoWidth = video.videoWidth > 0 ? video.videoWidth : 1280;
      final videoHeight = video.videoHeight > 0 ? video.videoHeight : 720;

      final canvas = html.CanvasElement(width: videoWidth, height: videoHeight);
      final ctx = canvas.context2D;

      if (_isUsingFrontCamera) {
        // Mirror front camera horizontally
        ctx.translate(videoWidth, 0);
        ctx.scale(-1, 1);
      }

      ctx.drawImage(video, 0, 0);

      final blob = await canvas.toBlob('image/jpeg', 0.85);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final size = blob.size;

      final result = CameraResult(
        path: url,
        name: 'photo_${DateTime.now().millisecondsSinceEpoch}.jpg',
        type: MediaType.image,
        size: size,
        width: videoWidth,
        height: videoHeight,
        captureTime: DateTime.now(),
      );

      _stopExistingStream();
      widget.onMediaCaptured(result);
    } catch (e) {
      debugPrint('Error taking photo on web: $e');
    }
  }

  void _startVideoRecording() {
    if (_mediaStream == null) return;
    _recordedBlobs.clear();
    try {
      final recorder = html.MediaRecorder(_mediaStream!);
      recorder.addEventListener('dataavailable', (event) {
        final html.Blob? blob = (event as dynamic).data;
        if (blob != null && blob.size > 0) {
          _recordedBlobs.add(blob);
        }
      });

      recorder.addEventListener('stop', (_) {
        final videoBlob = html.Blob(_recordedBlobs, 'video/mp4');
        final url = html.Url.createObjectUrlFromBlob(videoBlob);
        final result = CameraResult(
          path: url,
          name: 'video_${DateTime.now().millisecondsSinceEpoch}.mp4',
          type: MediaType.video,
          size: videoBlob.size,
          captureTime: DateTime.now(),
          duration: Duration(seconds: _recordingSeconds),
        );
        _stopExistingStream();
        widget.onMediaCaptured(result);
      });

      recorder.start(100);
      _mediaRecorder = recorder;
      _recordingSeconds = 0;
      _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (mounted) {
          setState(() {
            _recordingSeconds++;
          });
        }
      });

      setState(() {
        _isRecording = true;
      });
    } catch (e) {
      debugPrint('Error starting video recording on web: $e');
    }
  }

  void _stopVideoRecording() {
    _recordingTimer?.cancel();
    _recordingTimer = null;
    if (_mediaRecorder != null && _isRecording) {
      _mediaRecorder!.stop();
      setState(() {
        _isRecording = false;
      });
    }
  }

  @override
  void dispose() {
    _recordingTimer?.cancel();
    _stopExistingStream();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Live Video Viewfinder
          if (_isInitialized)
            HtmlElementView(viewType: _viewTypeId)
          else if (_hasError)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.videocam_off_outlined,
                        color: Colors.white70, size: 64),
                    const SizedBox(height: 16),
                    Text(
                      _errorCode == 'NOT_ACCESSIBLE'
                          ? context.l10n.cameraNotAccessible
                          : (_errorCode == 'PERMISSION_DENIED'
                              ? context.l10n.cameraPermissionDeniedBrowser
                              : context.l10n
                                  .couldNotConnectCamera(_errorDetail)),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _initWebCamera,
                      icon: const Icon(Icons.refresh),
                      label: Text(context.l10n.tryAgain),
                    ),
                  ],
                ),
              ),
            )
          else
            const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),

          // Top Header (Close button & timer)
          Positioned(
            top: 40,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.close_rounded,
                      color: Colors.white, size: 30),
                  onPressed: () {
                    _stopExistingStream();
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                  },
                ),
                if (_isRecording)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.fiber_manual_record,
                            color: Colors.white, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          '${(_recordingSeconds ~/ 60).toString().padLeft(2, '0')}:${(_recordingSeconds % 60).toString().padLeft(2, '0')}',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  )
                else
                  const SizedBox(width: 48),
              ],
            ),
          ),

          // Bottom Control Actions
          if (_isInitialized)
            Positioned(
              bottom: 36,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(width: 56), // spacer

                  // Center Shutter Button
                  if (widget.initialMode == CameraMode.photo)
                    GestureDetector(
                      onTap: _takePhoto,
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          color: Colors.white.withOpacity(0.3),
                        ),
                        child: Center(
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    GestureDetector(
                      onTap: _isRecording
                          ? _stopVideoRecording
                          : _startVideoRecording,
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          color: Colors.red.withOpacity(0.3),
                        ),
                        child: Center(
                          child: Container(
                            width: _isRecording ? 32 : 60,
                            height: _isRecording ? 32 : 60,
                            decoration: BoxDecoration(
                              borderRadius: _isRecording
                                  ? BorderRadius.circular(6)
                                  : BorderRadius.circular(30),
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // Camera Switch Button (Front / Back)
                  IconButton(
                    icon: const Icon(Icons.flip_camera_ios_rounded,
                        color: Colors.white, size: 32),
                    onPressed: _isRecording ? null : _switchCamera,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
