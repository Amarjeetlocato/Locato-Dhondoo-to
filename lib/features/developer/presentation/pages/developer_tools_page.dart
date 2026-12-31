import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';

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
            icon: Icons.my_location_outlined,
            title: '5-Tier Location Waterfall Test',
            subtitle:
                'Real device info, coordinates & reverse address (0% demo data)',
            route: AppRoutes.devLocationTest,
          ),
          _buildTile(
            context,
            icon: Icons.camera_alt_outlined,
            title: l10n.cameraTest,
            subtitle: l10n.testCameraCapture,
            route: AppRoutes.devCameraTest,
          ),
          _buildTile(
            context,
            icon: Icons.videocam_outlined,
            title: l10n.videoRecordingTest,
            subtitle: l10n.testVideoRecording,
            route: AppRoutes.devVideoTest,
          ),
          _buildTile(
            context,
            icon: Icons.image_outlined,
            title: l10n.galleryImageTest,
            subtitle: l10n.testImagePicking,
            route: AppRoutes.devGalleryImageTest,
          ),
          _buildTile(
            context,
            icon: Icons.movie_outlined,
            title: l10n.galleryVideo,
            subtitle: l10n.testVideoPicking,
            route: AppRoutes.devGalleryVideoTest,
          ),
          _buildTile(
            context,
            icon: Icons.cloud_upload_outlined,
            title: '${l10n.cloudinaryUploadTest} (R2)',
            subtitle: 'Cloudflare R2 & Cloudinary upload test',
            route: AppRoutes.devCloudinaryTest,
          ),
          _buildTile(
            context,
            icon: Icons.auto_awesome_outlined,
            title: 'Story & Poster Editor Test',
            subtitle:
                'Test image/video/text overlay editing (WhatsApp, Grounded & Frosted themes)',
            route: AppRoutes.devStoryEditorTest,
          ),
          _buildTile(
            context,
            icon: Icons.biotech_outlined,
            title: l10n.mediaDiagnostics,
            subtitle: l10n.checkPermissionsInfo,
            route: AppRoutes.devDiagnostics,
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
    return AutoSemantics(
      label: title,
      isButton: true,
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(route),
      ),
    );
  }
}
