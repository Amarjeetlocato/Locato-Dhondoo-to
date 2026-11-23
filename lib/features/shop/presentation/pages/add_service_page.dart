import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/image_preview_screen.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/form_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class AddServicePage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddServicePage({super.key, this.initialData});

  @override
  ConsumerState<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends ConsumerState<AddServicePage> {
  String? _thumbnailUrl, _promoVideoUrl;
  bool _isUploadingThumbnail = false, _isUploadingVideo = false;
  final _nameController = TextEditingController(), _priceController = TextEditingController(), _descriptionController = TextEditingController(), _durationController = TextEditingController(text: '60 mins'), _suggestionController = TextEditingController();
  double? _lat, _lng;
  String _visibility = 'PUBLIC', _badges = 'RECOMMENDED', _orderType = 'OFFLINE';
  String? _backendError, _nameError, _priceError;

  @override
  void initState() {
    super.initState();
    _initForm();
  }

  void _initForm() {
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _nameController.text = d['serviceName']?.toString() ?? d['name']?.toString() ?? '';
      _priceController.text = d['price']?.toString() ?? '';
      _descriptionController.text = d['serviceDescription']?.toString() ?? d['description']?.toString() ?? '';
      _durationController.text = d['duration']?.toString() ?? '60 mins';
      _suggestionController.text = d['suggestion']?.toString() ?? '';
      _thumbnailUrl = d['thumbnailUrl']?.toString() ?? d['imageUrl']?.toString();
      _promoVideoUrl = d['promoVideoUrl']?.toString();
      _lat = d['latitude'] as double?;
      _lng = d['longitude'] as double?;
      _visibility = d['visibility']?.toString() ?? 'PUBLIC';
      _badges = d['badges']?.toString() ?? 'RECOMMENDED';
      _orderType = d['orderType']?.toString() ?? 'OFFLINE';
    } else {
      final d = ref.read(shopkeeperDashboardControllerProvider).value;
      if (d != null) {
        _lat = d['latitude'] as double?;
        _lng = d['longitude'] as double?;
      }
    }
  }

  Future<void> _pickMedia(bool isVideo) async {
    debugPrint('🛠️ [ADD SERVICE] Picking ${isVideo ? 'Video' : 'Thumbnail'}...');
    final media = await (isVideo
      ? MediaPickerService.pickVideoFromGallery()
      : MediaSourceBottomSheet.show(context, allowVideo: false));

    if (media == null || !mounted) {
      debugPrint('🛠️ [ADD SERVICE] Picker cancelled');
      return;
    }

    if (media.type == core_media.MediaType.image) {
      String? finalPath = media.path;
      if (!kIsWeb) {
        finalPath = await ref.read(mediaServiceProvider).cropImage(
          media.path,
          cropStyle: CropStyle.rectangle,
          aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
          title: 'Crop Service Photo (1:1 Square)',
        );
        if (finalPath == null) return;
      }

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ImagePreviewScreen(
            imagePath: finalPath!,
            onConfirm: () => _uploadMedia(MediaFile(
              path: finalPath!,
              fileName: media.fileName,
              extension: media.extension,
              type: media.type,
              fileSize: media.fileSize,
            ), false),
          ),
        ),
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => VideoPreviewScreen(
            videoPath: media.path,
            onConfirm: () => _uploadMedia(media, true),
          ),
        ),
      );
    }
  }

  Future<void> _uploadMedia(MediaFile media, bool isVideo) async {
    debugPrint('🛠️ [ADD SERVICE] Uploading: ${media.fileName} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        XFile(media.path, name: media.fileName), 
        folder: 'services', 
        isVideo: isVideo
      );
      if (res != null) {
        debugPrint('🛠️ [ADD SERVICE] Upload success: ${res.url}');
        setState(() => isVideo ? _promoVideoUrl = res.url : _thumbnailUrl = res.url);
      } else {
        debugPrint('🛠️ [ADD SERVICE] Upload returned null');
      }
    } catch (e, stack) {
      debugPrint('❌ [ADD SERVICE] Upload error: $e');
      debugPrint('❌ [ADD SERVICE] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      setState(() => isVideo ? _isUploadingVideo = false : _isUploadingThumbnail = false);
    }
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final shopData = ref.read(shopkeeperDashboardControllerProvider).value;
    final shopId = (shopData?['shopId'] ?? shopData?['businessId'])?.toString();

    if (shopId == null) {
      setState(() => _backendError = l10n.createShopFirst);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.createShopFirst)));
      return;
    }

    if (_thumbnailUrl == null || _nameController.text.isEmpty || _priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.fillRequiredFields)));
      return;
    }
    setState(() { _backendError = _nameError = _priceError = null; });
    final notifier = ref.read(shopManagementControllerProvider.notifier);
    final params = {
      'name': _nameController.text,
      'price': double.tryParse(_priceController.text) ?? 0.0,
      'duration': _durationController.text,
      'description': _descriptionController.text,
      'thumbnailUrl': _thumbnailUrl,
      'promoVideoUrl': _promoVideoUrl,
      'suggestion': _suggestionController.text,
      'badges': _badges,
      'visibility': _visibility,
      'shopId': shopId,
      'orderType': _orderType,
      'latitude': _lat,
      'longitude': _lng,
    };
    if (widget.initialData != null) {
      final oldThumb = (widget.initialData!['thumbnailUrl'] ?? widget.initialData!['imageUrl'])?.toString();
      final oldVideo = widget.initialData!['promoVideoUrl']?.toString();
      await notifier.updateService(id: (widget.initialData!['serviceId'] ?? widget.initialData!['id']).toString(), name: params['name'] as String, price: params['price'] as double, duration: params['duration'] as String, description: params['description'] as String, thumbnailUrl: params['thumbnailUrl'] as String, promoVideoUrl: params['promoVideoUrl'] as String?, suggestion: params['suggestion'] as String, badges: params['badges'], visibility: params['visibility'] as String, shopId: params['shopId'] as String, orderType: params['orderType'] as String, latitude: params['latitude'] as double?, longitude: params['longitude'] as double?);
      // Clean previous media from Cloudflare R2 if replaced
      final mediaService = ref.read(mediaServiceProvider);
      if (oldThumb != null && oldThumb.isNotEmpty && oldThumb != _thumbnailUrl) {
        mediaService.deleteMedia(oldThumb);
      }
      if (oldVideo != null && oldVideo.isNotEmpty && oldVideo != _promoVideoUrl) {
        mediaService.deleteMedia(oldVideo);
      }
    } else {
      await notifier.addService(name: params['name'] as String, price: params['price'] as double, duration: params['duration'] as String, description: params['description'] as String, thumbnailUrl: params['thumbnailUrl'] as String, promoVideoUrl: params['promoVideoUrl'] as String?, suggestion: params['suggestion'] as String, badges: params['badges'], visibility: params['visibility'] as String, shopId: params['shopId'] as String, orderType: params['orderType'] as String, latitude: params['latitude'] as double?, longitude: params['longitude'] as double?);
    }
    if (mounted && !ref.read(shopManagementControllerProvider).hasError) {
      Navigator.pop(context);
    } else {
      final error = ref.read(shopManagementControllerProvider).error;
      final errStr = error != null ? ErrorTranslator.translate(context, getDioError(error)) : l10n.failedToSaveService;
      setState(() => _backendError = errStr);

      if (errStr.toLowerCase().contains('limit') || errStr.toLowerCase().contains('subscription') || errStr.toLowerCase().contains('upgrade')) {
        ModularLogic.showCustomSnackBar(
          context: context,
          message: errStr,
          icon: Icons.workspace_premium,
          iconColor: Colors.amber,
          actionLabel: 'UPGRADE',
          onActionPressed: () {
            final currentShopData = shopData ?? {};
            SubscriptionPlansModal.show(context, dashboard: currentShopData);
          },
          duration: const Duration(seconds: 8),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(shopManagementControllerProvider);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor, 
        elevation: 0, 
        leading: BackButton(color: theme.colorScheme.onSurface), 
        title: Text(widget.initialData != null ? l10n.editService : l10n.addService, style: TextStyle(color: theme.colorScheme.onSurface)), 
        actions: [IconButton(onPressed: (state.isLoading || _isUploadingThumbnail || _isUploadingVideo) ? null : _save, icon: Icon(Icons.check_circle, color: (state.isLoading || _isUploadingThumbnail || _isUploadingVideo) ? Colors.grey : Colors.blue, size: 28))]
      ),
      body: Stack(children: [
        SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormErrorBanner(message: _backendError),
          Text(l10n.mediaAssets, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
          const SizedBox(height: 15),
          Row(children: [
            Expanded(child: FormMediaPicker(label: l10n.thumbnail, url: _thumbnailUrl, isUploading: _isUploadingThumbnail, onTap: () => _pickMedia(false), icon: Icons.image_outlined)),
            const SizedBox(width: 15),
            Expanded(child: FormMediaPicker(label: l10n.promoVideo, url: _promoVideoUrl, isUploading: _isUploadingVideo, onTap: () => _pickMedia(true), isVideo: true, icon: Icons.video_collection_outlined)),
          ]),
          const SizedBox(height: 25),
          FormInputField(hint: l10n.serviceName, icon: Icons.room_service_outlined, controller: _nameController, errorText: _nameError),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.priceWithCurrency, icon: Icons.payments_outlined, keyboardType: TextInputType.number, controller: _priceController, errorText: _priceError),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.duration, icon: Icons.timer_outlined, controller: _durationController),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.description, icon: Icons.info_outline, controller: _descriptionController, maxLines: 3),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.suggestions, icon: Icons.lightbulb_outline, controller: _suggestionController),
          const SizedBox(height: 25),
          FormToggle(label: l10n.visibility, options: const ['PUBLIC', 'HIDDEN'], selected: _visibility, onChanged: (v) => setState(() => _visibility = v)),
          const SizedBox(height: 15),
          FormToggle(label: l10n.orderType, options: const ['OFFLINE', 'ONLINE'], selected: _orderType, onChanged: (v) => setState(() => _orderType = v)),
          const SizedBox(height: 15),
          FormToggle(label: l10n.badges, options: const ['RECOMMENDED', 'NEW'], selected: _badges, onChanged: (v) => setState(() => _badges = v)),
        ])),
        if (_isUploadingThumbnail || _isUploadingVideo || state.isLoading) Container(color: Colors.black26, child: const Center(child: CircularProgressIndicator()))
      ]),
    );
  }
}
