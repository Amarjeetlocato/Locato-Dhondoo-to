import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/status/presentation/controllers/status_editor_controller.dart';
import 'package:locato/features/status/presentation/widgets/active_status_view.dart';
import 'package:locato/features/status/presentation/widgets/background_color_selector.dart';
import 'package:locato/features/status/presentation/widgets/gallery_image_picker_tray.dart';
import 'package:locato/features/status/presentation/widgets/status_canvas.dart';
import 'package:locato/features/status/presentation/widgets/status_text_dialog.dart';

class DailyStatusPage extends ConsumerStatefulWidget {
  const DailyStatusPage({super.key});

  @override
  ConsumerState<DailyStatusPage> createState() => _DailyStatusPageState();
}

class _DailyStatusPageState extends ConsumerState<DailyStatusPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(statusEditorControllerProvider.notifier)
          .loadRecentGalleryImages();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dashboardAsync = ref.watch(shopkeeperDashboardControllerProvider);
    final dashboard = dashboardAsync.value;

    final existingStatus = (dashboard?['dailyStatus'] ??
            dashboard?['dailyStatusText'] ??
            dashboard?['statusText'] ??
            '')
        .toString()
        .trim();
    final existingImageUrl = CommonNetworkImage.cleanUrl(
      dashboard?['dailyStatusImageUrl'] ?? dashboard?['imageUrl'],
    );
    final existingBgColorHex = dashboard?['dailyStatusBgColor']?.toString();
    final existingUpdatedAt = dashboard?['dailyStatusUpdatedAt']?.toString();
    final shopName = dashboard?['name']?.toString() ?? 'My Shop';
    final logoUrl = dashboard?['logoUrl']?.toString();
    final shopId =
        dashboard?['shopId']?.toString() ?? dashboard?['_id']?.toString() ?? '';

    final hasActiveStatus = existingStatus.isNotEmpty ||
        (existingImageUrl != null && existingImageUrl.isNotEmpty);

    final editorState = ref.watch(statusEditorControllerProvider);
    final editorNotifier = ref.read(statusEditorControllerProvider.notifier);

    // Initial mode setting if null
    final isEditingMode = editorState.isEditingMode ?? !hasActiveStatus;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          isEditingMode ? 'Create Daily Status' : 'Active Daily Status',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          if (!isEditingMode && hasActiveStatus)
            IconButton(
              icon: const Icon(Icons.add_circle_outline_rounded,
                  color: Colors.orange),
              tooltip: 'New Status',
              onPressed: () {
                editorNotifier.resetCanvas();
              },
            ),
          if (isEditingMode)
            IconButton(
              icon: const Icon(Icons.text_fields_rounded, color: Colors.orange),
              tooltip: 'Add / Edit Text',
              onPressed: () {
                StatusTextDialog.show(
                  context,
                  currentText: editorState.statusText,
                  currentStyle: editorState.selectedTextStyle,
                  currentBgColor: editorState.textBgColor,
                  currentFontFamily: editorState.fontFamilyName,
                  onApply: ({
                    required String text,
                    required TextStyle style,
                    required Color bgColor,
                    required String fontFamily,
                  }) {
                    editorNotifier.setText(
                      text: text,
                      style: style,
                      bgColor: bgColor,
                      fontFamily: fontFamily,
                    );
                  },
                );
              },
            ),
        ],
      ),
      body: SafeArea(
        child: isEditingMode
            ? Column(
                children: [
                  BackgroundColorSelector(
                    selectedColor: editorState.selectedBgColor,
                    onColorSelected: editorNotifier.setBgColor,
                  ),
                  Expanded(
                    child: StatusCanvas(shopId: shopId),
                  ),
                  const GalleryImagePickerTray(),
                ],
              )
            : ActiveStatusView(
                shopId: shopId,
                shopName: shopName,
                logoUrl: logoUrl,
                statusText: existingStatus,
                imageUrl: existingImageUrl,
                bgColorHex: existingBgColorHex,
                updatedAt: existingUpdatedAt,
              ),
      ),
    );
  }
}
