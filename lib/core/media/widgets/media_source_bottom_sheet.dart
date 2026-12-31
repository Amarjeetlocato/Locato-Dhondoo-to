import 'package:flutter/material.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/l10n/app_localizations.dart';

class MediaSourceBottomSheet extends StatelessWidget {
  final bool allowVideo;
  final bool allowImage;

  const MediaSourceBottomSheet({
    super.key,
    this.allowVideo = true,
    this.allowImage = true,
  });

  static Future<MediaFile?> show(BuildContext context,
      {bool allowVideo = true, bool allowImage = true}) {
    return showModalBottomSheet<MediaFile?>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => MediaSourceBottomSheet(
          allowVideo: allowVideo, allowImage: allowImage),
    );
  }

  Future<void> _onCameraSelected(BuildContext context, CameraMode mode) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final file = mode == CameraMode.photo
          ? await MediaPickerService.pickImageFromCamera(context)
          : await MediaPickerService.pickVideoFromCamera(context);

      if (context.mounted) Navigator.pop(context, file);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(l10n.errorUsingCamera(
                  ErrorTranslator.translate(context, e.toString())))),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (allowImage)
                  _Option(
                    icon: Icons.camera_alt_rounded,
                    color: Colors.blue,
                    label: l10n.camera,
                    onTap: () => _onCameraSelected(context, CameraMode.photo),
                  ),
                if (allowVideo)
                  _Option(
                    icon: Icons.videocam_rounded,
                    color: Colors.red,
                    label: l10n.recordVideo,
                    onTap: () => _onCameraSelected(context, CameraMode.video),
                  ),
                if (allowImage)
                  _Option(
                    icon: Icons.image_rounded,
                    color: Colors.purple,
                    label: l10n.gallery,
                    onTap: () async {
                      try {
                        final file =
                            await MediaPickerService.pickImageFromGallery();
                        if (context.mounted) Navigator.pop(context, file);
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.errorPickingImage)),
                          );
                          Navigator.pop(context);
                        }
                      }
                    },
                  ),
                if (allowVideo)
                  _Option(
                    icon: Icons.movie_creation_rounded,
                    color: Colors.orange,
                    label: l10n.galleryVideo,
                    onTap: () async {
                      try {
                        final file =
                            await MediaPickerService.pickVideoFromGallery();
                        if (context.mounted) Navigator.pop(context, file);
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.errorPickingVideo)),
                          );
                          Navigator.pop(context);
                        }
                      }
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  const _Option({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label,
              style:
                  const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
