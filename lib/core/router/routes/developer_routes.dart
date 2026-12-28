import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/developer/presentation/pages/camera_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/cloudinary_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/developer_tools_page.dart';
import 'package:locato/features/developer/presentation/pages/diagnostics_screen.dart';
import 'package:locato/features/developer/presentation/pages/gallery_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/story_editor_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/video_test_screen.dart';
import 'package:locato/location_test.dart';

final List<RouteBase> developerRoutes = [
  GoRoute(
    path: AppRoutes.devTools,
    name: 'dev-tools',
    builder: (context, state) => const DeveloperToolsPage(),
  ),
  GoRoute(
    path: AppRoutes.devCameraTest,
    name: 'dev-camera-test',
    builder: (context, state) => const CameraTestScreen(),
  ),
  GoRoute(
    path: AppRoutes.devVideoTest,
    name: 'dev-video-test',
    builder: (context, state) => const VideoTestScreen(),
  ),
  GoRoute(
    path: AppRoutes.devGalleryImageTest,
    name: 'dev-gallery-image-test',
    builder: (context, state) => const GalleryTestScreen(isVideo: false),
  ),
  GoRoute(
    path: AppRoutes.devGalleryVideoTest,
    name: 'dev-gallery-video-test',
    builder: (context, state) => const GalleryTestScreen(isVideo: true),
  ),
  GoRoute(
    path: AppRoutes.devCloudinaryTest,
    name: 'dev-cloudinary-test',
    builder: (context, state) => const CloudinaryTestScreen(),
  ),
  GoRoute(
    path: AppRoutes.devDiagnostics,
    name: 'dev-diagnostics',
    builder: (context, state) => const DiagnosticsScreen(),
  ),
  GoRoute(
    path: AppRoutes.devStoryEditorTest,
    name: 'dev-story-editor-test',
    builder: (context, state) => const StoryEditorTestScreen(),
  ),
  GoRoute(
    path: '/location-test',
    name: 'location-test',
    builder: (context, state) => const LocationTestScreen(),
  ),
  GoRoute(
    path: AppRoutes.devLocationTest,
    name: 'dev-location-test',
    builder: (context, state) => const LocationTestScreen(),
  ),
];
