import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class DeveloperToolsPage extends StatelessWidget {
  const DeveloperToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.developerTools),
      ),
      body: ListView(
        children: [
          _buildTile(
            context,
            icon: Icons.camera_alt_outlined,
            title: l10n.cameraTest,
            subtitle: l10n.testCameraCapture,
            route: '/dev/camera-test',
          ),
          _buildTile(
            context,
            icon: Icons.videocam_outlined,
            title: l10n.videoRecordingTest,
            subtitle: l10n.testVideoRecording,
            route: '/dev/video-test',
          ),
          _buildTile(
            context,
            icon: Icons.image_outlined,
            title: l10n.galleryImageTest,
            subtitle: l10n.testImagePicking,
            route: '/dev/gallery-image-test',
          ),
          _buildTile(
            context,
            icon: Icons.movie_outlined,
            title: l10n.galleryVideo,
            subtitle: l10n.testVideoPicking,
            route: '/dev/gallery-video-test',
          ),
          _buildTile(
            context,
            icon: Icons.cloud_upload_outlined,
            title: l10n.cloudinaryUploadTest,
            subtitle: l10n.testCloudinaryUpload,
            route: '/dev/cloudinary-test',
          ),
          _buildTile(
            context,
            icon: Icons.biotech_outlined,
            title: l10n.mediaDiagnostics,
            subtitle: l10n.checkPermissionsInfo,
            route: '/dev/diagnostics',
          ),
        ],
      ),
    );
  }

  Widget _buildTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(route),
    );
  }
}
