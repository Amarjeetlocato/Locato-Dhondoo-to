import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:screenshot/screenshot.dart';
import 'package:video_player/video_player.dart';

enum EditorTheme { whatsApp, grounded, frostedGlass }

enum VideoFilterEffect { none, grayscale, sepia, vintage, highContrast }

enum PhotoFrameStyle { none, polaroid, circle, rounded, goldBadge }

class EditorLayerItem {
  String id;
  String type; // 'text' or 'sticker'
  String text;
  IconData? icon;
  Color color;
  Color backgroundColor;
  Offset position;
  double scale;
  double rotation;
  double fontSize;

  EditorLayerItem({
    required this.id,
    required this.type,
    required this.text,
    this.icon,
    required this.color,
    required this.backgroundColor,
    required this.position,
    this.scale = 1.0,
    this.rotation = 0.0,
    this.fontSize = 20.0,
  });

  EditorLayerItem copy() {
    return EditorLayerItem(
      id: id,
      type: type,
      text: text,
      icon: icon,
      color: color,
      backgroundColor: backgroundColor,
      position: Offset(position.dx, position.dy),
      scale: scale,
      rotation: rotation,
      fontSize: fontSize,
    );
  }
}

class ImageOverlayItem {
  String id;
  Uint8List bytes;
  Offset position;
  double scale;
  double rotation;
  PhotoFrameStyle frameStyle;

  ImageOverlayItem({
    required this.id,
    required this.bytes,
    required this.position,
    this.scale = 1.0,
    this.rotation = 0.0,
    this.frameStyle = PhotoFrameStyle.rounded,
  });

  ImageOverlayItem copy() {
    return ImageOverlayItem(
      id: id,
      bytes: bytes,
      position: Offset(position.dx, position.dy),
      scale: scale,
      rotation: rotation,
      frameStyle: frameStyle,
    );
  }
}

class AudioTrackItem {
  String title;
  String duration;
  double volume;
  bool isPlaying;

  AudioTrackItem({
    required this.title,
    required this.duration,
    this.volume = 0.8,
    this.isPlaying = true,
  });
}

class EditorStateSnapshot {
  final List<EditorLayerItem> layers;
  final List<ImageOverlayItem> imageLayers;
  final List<List<Offset>> strokes;
  final VideoFilterEffect filter;
  final double playbackSpeed;
  final bool isMuted;

  EditorStateSnapshot({
    required this.layers,
    required this.imageLayers,
    required this.strokes,
    required this.filter,
    required this.playbackSpeed,
    required this.isMuted,
  });
}

class StoryEditorTestScreen extends ConsumerStatefulWidget {
  const StoryEditorTestScreen({super.key});

  @override
  ConsumerState<StoryEditorTestScreen> createState() =>
      _StoryEditorTestScreenState();
}

class _StoryEditorTestScreenState extends ConsumerState<StoryEditorTestScreen> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final ImagePicker _picker = ImagePicker();

  Uint8List? _bgImageBytes;
  VideoPlayerController? _videoController;
  AudioTrackItem? _activeAudioTrack;

  EditorTheme _currentTheme = EditorTheme.whatsApp;
  VideoFilterEffect _currentFilter = VideoFilterEffect.none;

  List<EditorLayerItem> _layers = [];
  List<ImageOverlayItem> _imageLayers = [];
  final List<List<Offset>> _strokes = [];

  final List<EditorStateSnapshot> _undoStack = [];
  final List<EditorStateSnapshot> _redoStack = [];

  String? _selectedLayerId;
  final Color _selectedBrushColor = Colors.green;
  bool _isCanvasZoomMode = false;
  bool _isExporting = false;

  // Video Tools State
  bool _isMuted = false;
  double _playbackSpeed = 1.0;
  double _videoRotationDegrees = 0.0;
  bool _isFlipped = false;
  RangeValues _trimRange = const RangeValues(0.0, 1.0);

  final List<Color> _palette = [
    Colors.white,
    Colors.black,
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
  ];

  final List<Map<String, String>> _sampleAudioTracks = [
    {'title': '🔊 Hindi Daily Special Announcement', 'duration': '00:15'},
    {'title': '🎵 Festive Market Music (Bhangra/Garba)', 'duration': '00:30'},
    {'title': '🎶 Soft Ambient Shop Track', 'duration': '00:20'},
    {'title': '📢 Street Hawker Call-out Sound', 'duration': '00:10'},
  ];

  @override
  void initState() {
    super.initState();
    // Default preset overlays
    _layers.add(
      EditorLayerItem(
        id: '1',
        type: 'text',
        text: '🔥 Fresh Samosas Ready!',
        color: Colors.white,
        backgroundColor: Colors.green.shade800,
        position: const Offset(40, 120),
        fontSize: 22,
      ),
    );
    _layers.add(
      EditorLayerItem(
        id: '2',
        type: 'sticker',
        text: '📍 Tehla Location: Sector 62',
        icon: Icons.directions_walk_rounded,
        color: Colors.orange.shade900,
        backgroundColor: Colors.orange.shade900,
        position: const Offset(30, 240),
      ),
    );
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  void _saveSnapshot() {
    _undoStack.add(
      EditorStateSnapshot(
        layers: _layers.map((l) => l.copy()).toList(),
        imageLayers: _imageLayers.map((img) => img.copy()).toList(),
        strokes: _strokes.map((s) => List<Offset>.from(s)).toList(),
        filter: _currentFilter,
        playbackSpeed: _playbackSpeed,
        isMuted: _isMuted,
      ),
    );
    _redoStack.clear();
  }

  void _undo() {
    if (_undoStack.isEmpty) return;
    final current = EditorStateSnapshot(
      layers: _layers.map((l) => l.copy()).toList(),
      imageLayers: _imageLayers.map((img) => img.copy()).toList(),
      strokes: _strokes.map((s) => List<Offset>.from(s)).toList(),
      filter: _currentFilter,
      playbackSpeed: _playbackSpeed,
      isMuted: _isMuted,
    );
    _redoStack.add(current);

    final previous = _undoStack.removeLast();
    setState(() {
      _layers = previous.layers;
      _imageLayers = previous.imageLayers;
      _currentFilter = previous.filter;
      _playbackSpeed = previous.playbackSpeed;
      _isMuted = previous.isMuted;
    });
  }

  void _redo() {
    if (_redoStack.isEmpty) return;
    final next = _redoStack.removeLast();
    setState(() {
      _undoStack.add(EditorStateSnapshot(
        layers: _layers.map((l) => l.copy()).toList(),
        imageLayers: _imageLayers.map((img) => img.copy()).toList(),
        strokes: _strokes.map((s) => List<Offset>.from(s)).toList(),
        filter: _currentFilter,
        playbackSpeed: _playbackSpeed,
        isMuted: _isMuted,
      ));
      _layers = next.layers;
      _imageLayers = next.imageLayers;
      _currentFilter = next.filter;
      _playbackSpeed = next.playbackSpeed;
      _isMuted = next.isMuted;
    });
  }

  Future<void> _pickBackgroundImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked != null) {
        _saveSnapshot();
        final bytes = await picked.readAsBytes();
        setState(() {
          _bgImageBytes = bytes;
          _videoController?.dispose();
          _videoController = null;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to pick image: $e')));
      }
    }
  }

  Future<void> _pickMultipleImages() async {
    try {
      final List<XFile> pickedList = await _picker.pickMultiImage();
      if (pickedList.isNotEmpty) {
        _saveSnapshot();
        for (int i = 0; i < pickedList.length; i++) {
          final bytes = await pickedList[i].readAsBytes();
          setState(() {
            _imageLayers.add(
              ImageOverlayItem(
                id: DateTime.now().millisecondsSinceEpoch.toString() + '_$i',
                bytes: bytes,
                position: Offset(50.0 + (i * 30), 180.0 + (i * 30)),
                frameStyle:
                    PhotoFrameStyle.values[i % PhotoFrameStyle.values.length],
              ),
            );
          });
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to pick multiple images: $e')));
      }
    }
  }

  Future<void> _pickVideo(ImageSource source) async {
    try {
      final picked = await _picker.pickVideo(source: source);
      if (picked != null) {
        _saveSnapshot();
        final controller =
            VideoPlayerController.networkUrl(Uri.parse(picked.path));
        await controller.initialize();
        controller.setLooping(true);
        controller.play();

        setState(() {
          _videoController = controller;
          _bgImageBytes = null;
          _trimRange = const RangeValues(0.0, 1.0);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to pick video: $e')));
      }
    }
  }

  void _addTextLayer() {
    final textCtrl = TextEditingController();
    Color textColor = Colors.white;
    Color bgColor = Colors.black87;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Movable Text Layer',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),
              TextField(
                controller: textCtrl,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Type daily status, menu, or offer...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              const Text('Text Color:',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Row(
                children: _palette
                    .map((c) => GestureDetector(
                          onTap: () => setModalState(() => textColor = c),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color:
                                    textColor == c ? Colors.amber : Colors.grey,
                                width: textColor == c ? 3 : 1,
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  final txt = textCtrl.text.trim();
                  if (txt.isNotEmpty) {
                    _saveSnapshot();
                    setState(() {
                      _layers.add(
                        EditorLayerItem(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          type: 'text',
                          text: txt,
                          color: textColor,
                          backgroundColor: bgColor,
                          position: const Offset(60, 160),
                        ),
                      );
                    });
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('Add Layer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAudioPickerModal() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.audiotrack_rounded, color: Colors.purple),
                    const SizedBox(width: 8),
                    const Text('Insert Audio / Voice Note',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const Spacer(),
                    if (_activeAudioTrack != null)
                      IconButton(
                        icon:
                            const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () {
                          setState(() => _activeAudioTrack = null);
                          Navigator.pop(ctx);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: _sampleAudioTracks.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final track = _sampleAudioTracks[index];
                      final isSelected =
                          _activeAudioTrack?.title == track['title'];
                      return ListTile(
                        selected: isSelected,
                        leading: const Icon(Icons.music_note_rounded,
                            color: Colors.purple),
                        title: Text(track['title']!),
                        subtitle: Text('Duration: ${track['duration']}'),
                        trailing: Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.add_circle_outline,
                            color: isSelected ? Colors.green : Colors.grey),
                        onTap: () {
                          setState(() {
                            _activeAudioTrack = AudioTrackItem(
                              title: track['title']!,
                              duration: track['duration']!,
                            );
                          });
                          Navigator.pop(ctx);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLayerOrderingManager() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.layers_outlined, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('Layer Manager (Images & Text)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 12),
                if (_layers.isEmpty && _imageLayers.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No active text, sticker, or image layers.'),
                  )
                else
                  Expanded(
                    child: ListView(
                      children: [
                        ..._imageLayers.map((img) => ListTile(
                              leading:
                                  const Icon(Icons.image, color: Colors.amber),
                              title:
                                  Text('Image Layer (${img.frameStyle.name})'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                        Icons.crop_original_rounded,
                                        size: 20),
                                    tooltip: 'Change Frame Style',
                                    onPressed: () {
                                      setState(() {
                                        final nextIdx =
                                            (img.frameStyle.index + 1) %
                                                PhotoFrameStyle.values.length;
                                        img.frameStyle =
                                            PhotoFrameStyle.values[nextIdx];
                                      });
                                      setModalState(() {});
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline,
                                        color: Colors.red, size: 18),
                                    onPressed: () {
                                      _saveSnapshot();
                                      setState(() => _imageLayers.removeWhere(
                                          (item) => item.id == img.id));
                                      setModalState(() {});
                                    },
                                  ),
                                ],
                              ),
                            )),
                        ..._layers.map((item) => ListTile(
                              leading: Icon(
                                  item.type == 'text'
                                      ? Icons.title
                                      : (item.icon ?? Icons.label),
                                  color: item.color),
                              title: Text(item.text,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline,
                                    color: Colors.red, size: 18),
                                onPressed: () {
                                  _saveSnapshot();
                                  setState(() => _layers
                                      .removeWhere((l) => l.id == item.id));
                                  setModalState(() {});
                                },
                              ),
                            )),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showVideoToolsModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.video_settings_rounded, color: Colors.purple),
                    SizedBox(width: 8),
                    Text('Video Editing & Effects Studio',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Playback Speed:',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                Row(
                  children: [0.5, 1.0, 1.5, 2.0].map((spd) {
                    final selected = (_playbackSpeed - spd).abs() < 0.1;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0, top: 6),
                      child: ChoiceChip(
                        label: Text('${spd}x'),
                        selected: selected,
                        onSelected: (val) {
                          if (val) {
                            _saveSnapshot();
                            setState(() {
                              _playbackSpeed = spd;
                              _videoController?.setPlaybackSpeed(spd);
                            });
                            setModalState(() {});
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                const Text('Color Filter Effects:',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: VideoFilterEffect.values.map((fx) {
                    return ChoiceChip(
                      label: Text(fx.name.toUpperCase()),
                      selected: _currentFilter == fx,
                      onSelected: (val) {
                        if (val) {
                          _saveSnapshot();
                          setState(() => _currentFilter = fx);
                          setModalState(() {});
                        }
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.rotate_right_rounded),
                      tooltip: 'Rotate 90°',
                      onPressed: () {
                        setState(() {
                          _videoRotationDegrees =
                              (_videoRotationDegrees + 90) % 360;
                        });
                        setModalState(() {});
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.flip_rounded),
                      tooltip: 'Flip Horizontal',
                      onPressed: () {
                        setState(() {
                          _isFlipped = !_isFlipped;
                        });
                        setModalState(() {});
                      },
                    ),
                    const Spacer(),
                    IconButton(
                      icon: Icon(_isMuted ? Icons.volume_off : Icons.volume_up),
                      tooltip: 'Mute Audio',
                      onPressed: () {
                        _saveSnapshot();
                        setState(() {
                          _isMuted = !_isMuted;
                          _videoController?.setVolume(_isMuted ? 0.0 : 1.0);
                        });
                        setModalState(() {});
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Video Trim Range (0.0 - 1.0):',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                RangeSlider(
                  values: _trimRange,
                  onChanged: (vals) {
                    setState(() => _trimRange = vals);
                    setModalState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ColorFilter? _getFilterMatrix(VideoFilterEffect effect) {
    switch (effect) {
      case VideoFilterEffect.grayscale:
        return const ColorFilter.matrix([
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      case VideoFilterEffect.sepia:
        return const ColorFilter.matrix([
          0.393,
          0.769,
          0.189,
          0,
          0,
          0.349,
          0.686,
          0.168,
          0,
          0,
          0.272,
          0.534,
          0.131,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      case VideoFilterEffect.vintage:
        return const ColorFilter.matrix([
          0.9,
          0,
          0,
          0,
          0,
          0,
          0.7,
          0,
          0,
          0,
          0,
          0,
          0.5,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]);
      case VideoFilterEffect.highContrast:
        return const ColorFilter.matrix([
          1.5,
          0,
          0,
          0,
          -50,
          0,
          1.5,
          0,
          0,
          -50,
          0,
          0,
          1.5,
          0,
          -50,
          0,
          0,
          0,
          1,
          0,
        ]);
      case VideoFilterEffect.none:
        return null;
    }
  }

  Future<void> _exportAndPreview() async {
    setState(() => _isExporting = true);
    try {
      final bytes = await _screenshotController.capture(pixelRatio: 2.0);
      if (bytes != null && mounted) {
        setState(() => _isExporting = false);
        showDialog(
          context: context,
          builder: (dialogCtx) => AlertDialog(
            title: const Text('Exported Poster / Collage (Uint8List)'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.memory(bytes, height: 350),
                  const SizedBox(height: 12),
                  Text(
                      'Size: ${(bytes.lengthInBytes / 1024).toStringAsFixed(1)} KB'),
                ],
              ),
            ),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: const Text('Close')),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogCtx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Simulated Upload to Cloudflare R2!')),
                  );
                },
                child: const Text('Upload to R2'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Color _getThemePrimaryColor() {
    switch (_currentTheme) {
      case EditorTheme.whatsApp:
        return Colors.green.shade800;
      case EditorTheme.grounded:
        return Colors.blueGrey.shade800;
      case EditorTheme.frostedGlass:
        return Colors.deepPurple.shade700;
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget mediaCanvas;

    if (_videoController != null && _videoController!.value.isInitialized) {
      mediaCanvas = Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationZ(_videoRotationDegrees * math.pi / 180.0)
          ..scale(_isFlipped ? -1.0 : 1.0, 1.0, 1.0),
        child: ColorFiltered(
          colorFilter: _getFilterMatrix(_currentFilter) ??
              const ColorFilter.mode(Colors.transparent, BlendMode.dst),
          child: AspectRatio(
            aspectRatio: _videoController!.value.aspectRatio,
            child: VideoPlayer(_videoController!),
          ),
        ),
      );
    } else if (_bgImageBytes != null) {
      mediaCanvas = ColorFiltered(
        colorFilter: _getFilterMatrix(_currentFilter) ??
            const ColorFilter.mode(Colors.transparent, BlendMode.dst),
        child: Image.memory(_bgImageBytes!, fit: BoxFit.cover),
      );
    } else {
      mediaCanvas = Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _currentTheme == EditorTheme.whatsApp
                ? [Colors.teal.shade900, Colors.black]
                : [Colors.purple.shade900, Colors.indigo.shade900],
          ),
        ),
        child: const Center(
          child:
              Icon(Icons.storefront_rounded, size: 100, color: Colors.white12),
        ),
      );
    }

    Widget contentStack = Stack(
      children: [
        Positioned.fill(child: mediaCanvas),

        // Freehand Drawing Canvas
        CustomPaint(
          size: Size.infinite,
          painter: FreehandPainter(_strokes, _selectedBrushColor),
        ),

        // Multi-Image Framed Layers
        ..._imageLayers.map((imgItem) {
          final isSelected = imgItem.id == _selectedLayerId;
          Widget imageWidget = Image.memory(
            imgItem.bytes,
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          );

          switch (imgItem.frameStyle) {
            case PhotoFrameStyle.polaroid:
              imageWidget = Container(
                padding: const EdgeInsets.fromLTRB(6, 6, 6, 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black45,
                        blurRadius: 6,
                        offset: Offset(0, 3))
                  ],
                ),
                child: imageWidget,
              );
              break;
            case PhotoFrameStyle.circle:
              imageWidget = Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.amber, width: 3),
                  boxShadow: const [
                    BoxShadow(color: Colors.black45, blurRadius: 6)
                  ],
                ),
                child: ClipOval(child: imageWidget),
              );
              break;
            case PhotoFrameStyle.rounded:
              imageWidget = Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: const [
                    BoxShadow(color: Colors.black45, blurRadius: 6)
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: imageWidget,
                ),
              );
              break;
            case PhotoFrameStyle.goldBadge:
              imageWidget = Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade700, width: 3.5),
                  boxShadow: const [
                    BoxShadow(color: Colors.black45, blurRadius: 8)
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: imageWidget,
                ),
              );
              break;
            case PhotoFrameStyle.none:
              break;
          }

          return Positioned(
            left: imgItem.position.dx,
            top: imgItem.position.dy,
            child: GestureDetector(
              onScaleStart: (_) =>
                  setState(() => _selectedLayerId = imgItem.id),
              onScaleUpdate: (details) {
                setState(() {
                  imgItem.position += details.focalPointDelta;
                  imgItem.scale =
                      (imgItem.scale * details.scale).clamp(0.4, 3.0);
                  imgItem.rotation += details.rotation;
                });
              },
              child: Transform.rotate(
                angle: imgItem.rotation,
                child: Transform.scale(
                  scale: imgItem.scale,
                  child: Container(
                    decoration: isSelected
                        ? BoxDecoration(
                            border: Border.all(color: Colors.amber, width: 2),
                            borderRadius: BorderRadius.circular(8),
                          )
                        : null,
                    child: imageWidget,
                  ),
                ),
              ),
            ),
          );
        }),

        // Movable Text & Sticker Layers
        ..._layers.map((layer) {
          final isSelected = layer.id == _selectedLayerId;
          return Positioned(
            left: layer.position.dx,
            top: layer.position.dy,
            child: GestureDetector(
              onScaleStart: (_) => setState(() => _selectedLayerId = layer.id),
              onScaleUpdate: (details) {
                setState(() {
                  layer.position += details.focalPointDelta;
                  layer.scale = (layer.scale * details.scale).clamp(0.5, 3.0);
                  layer.rotation += details.rotation;
                });
              },
              child: Transform.rotate(
                angle: layer.rotation,
                child: Transform.scale(
                  scale: layer.scale,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: layer.backgroundColor,
                      borderRadius: BorderRadius.circular(
                          layer.type == 'sticker' ? 16 : 8),
                      border: isSelected
                          ? Border.all(color: Colors.amber, width: 2)
                          : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (layer.icon != null) ...[
                          Icon(layer.icon, size: 16, color: Colors.white),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          layer.text,
                          style: TextStyle(
                            color: layer.color,
                            fontSize: layer.fontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }),

        // Audio Track Bar Overlay (If inserted)
        if (_activeAudioTrack != null)
          Positioned(
            left: 16,
            right: 16,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.purple.shade900.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.purple.shade300, width: 1),
              ),
              child: Row(
                children: [
                  const Icon(Icons.music_note_rounded,
                      color: Colors.amber, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _activeAudioTrack!.title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(_activeAudioTrack!.duration,
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 11)),
                ],
              ),
            ),
          ),
      ],
    );

    return Scaffold(
      backgroundColor: _currentTheme == EditorTheme.frostedGlass
          ? Colors.grey[900]
          : Colors.black,
      appBar: AppBar(
        title: const Text('Dev: Full Story & Multi-Image Editor'),
        backgroundColor: _getThemePrimaryColor(),
        actions: [
          IconButton(
            icon: const Icon(Icons.undo),
            tooltip: 'Undo',
            onPressed: _undoStack.isEmpty ? null : _undo,
          ),
          IconButton(
            icon: const Icon(Icons.redo),
            tooltip: 'Redo',
            onPressed: _redoStack.isEmpty ? null : _redo,
          ),
          IconButton(
            icon: Icon(Icons.zoom_in,
                color: _isCanvasZoomMode ? Colors.amber : Colors.white),
            tooltip: 'Toggle Canvas Zoom Mode',
            onPressed: () =>
                setState(() => _isCanvasZoomMode = !_isCanvasZoomMode),
          ),
          PopupMenuButton<EditorTheme>(
            icon: const Icon(Icons.style_outlined),
            tooltip: 'Select Theme Design',
            onSelected: (theme) => setState(() => _currentTheme = theme),
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                value: EditorTheme.whatsApp,
                child: Row(
                  children: [
                    Icon(Icons.chat_bubble_outline, color: Colors.green),
                    SizedBox(width: 8),
                    Text('WhatsApp Design'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: EditorTheme.grounded,
                child: Row(
                  children: [
                    Icon(Icons.crop_original, color: Colors.blueGrey),
                    SizedBox(width: 8),
                    Text('Grounded Design'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: EditorTheme.frostedGlass,
                child: Row(
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.purple),
                    SizedBox(width: 8),
                    Text('Frosted Glass Design'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Theme Header Badge
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            color: _getThemePrimaryColor().withValues(alpha: 0.8),
            child: Row(
              children: [
                Icon(
                  _currentTheme == EditorTheme.whatsApp
                      ? Icons.check_circle_rounded
                      : Icons.palette_outlined,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _currentTheme == EditorTheme.whatsApp
                        ? 'WhatsApp Theme (Multi-Image, Framing & Audio Supported)'
                        : (_currentTheme == EditorTheme.grounded
                            ? 'Grounded Theme'
                            : 'Frosted Glass Theme'),
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // Main Interactive Canvas
          Expanded(
            child: Screenshot(
              controller: _screenshotController,
              child: _isCanvasZoomMode
                  ? InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 4.0,
                      child: contentStack,
                    )
                  : contentStack,
            ),
          ),

          // Bottom Editor Toolbar
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[900],
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        tooltip: 'Single Background Photo',
                        icon: const Icon(Icons.camera_alt_outlined,
                            color: Colors.white),
                        onPressed: () =>
                            _pickBackgroundImage(ImageSource.gallery),
                      ),
                      IconButton(
                        tooltip: 'Insert Multiple Framed Photos',
                        icon: const Icon(Icons.collections_outlined,
                            color: Colors.amberAccent),
                        onPressed: _pickMultipleImages,
                      ),
                      IconButton(
                        tooltip: 'Pick / Edit Video',
                        icon: const Icon(Icons.videocam_outlined,
                            color: Colors.white),
                        onPressed: () => _pickVideo(ImageSource.gallery),
                      ),
                      IconButton(
                        tooltip: 'Insert Audio / Voice Note',
                        icon: const Icon(Icons.audiotrack_outlined,
                            color: Colors.purpleAccent),
                        onPressed: _showAudioPickerModal,
                      ),
                      IconButton(
                        tooltip: 'Add Text Layer',
                        icon: const Icon(Icons.title_rounded,
                            color: Colors.white),
                        onPressed: _addTextLayer,
                      ),
                      IconButton(
                        tooltip: 'Layer Manager (Images & Text)',
                        icon: const Icon(Icons.layers_outlined,
                            color: Colors.white),
                        onPressed: _showLayerOrderingManager,
                      ),
                      if (_videoController != null)
                        IconButton(
                          tooltip: 'Video Tools & Filters',
                          icon: const Icon(Icons.video_settings_rounded,
                              color: Colors.purpleAccent),
                          onPressed: _showVideoToolsModal,
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isExporting ? null : _exportAndPreview,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _getThemePrimaryColor(),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.cloud_upload_outlined),
                      label: Text(_isExporting
                          ? 'Exporting Canvas...'
                          : 'Export & Test Upload (Cloudflare R2)'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FreehandPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color color;

  FreehandPainter(this.strokes, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 4.0;

    for (final stroke in strokes) {
      for (int i = 0; i < stroke.length - 1; i++) {
        canvas.drawLine(stroke[i], stroke[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant FreehandPainter oldDelegate) => true;
}
