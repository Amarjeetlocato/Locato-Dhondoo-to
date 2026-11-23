import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/image_preview_screen.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/form_components.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class AddProductPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddProductPage({super.key, this.initialData});

  @override
  ConsumerState<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends ConsumerState<AddProductPage> {
  final List<String> _imageUrls = [];
  bool _isUploading = false;
  
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _quality = 'STANDARD', _orderType = 'ONLINE', _visibility = 'PUBLIC', _badges = 'NEW', _stockStatus = 'AVAILABLE';
  String? _backendError, _nameError, _priceError;

  @override
  void initState() {
    super.initState();
    _initForm();
  }

  void _initForm() {
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _nameController.text = d['productName']?.toString() ?? d['name']?.toString() ?? '';
      _priceController.text = d['productPrice']?.toString() ?? d['price']?.toString() ?? '';
      _descriptionController.text = d['productDescription']?.toString() ?? d['description']?.toString() ?? '';
      final images = d['productImages'] ?? d['images'];
      if (images is List) _imageUrls.addAll(images.map((e) => e.toString()));
      else if (d['imageUrl'] != null) _imageUrls.add(d['imageUrl'].toString());
      _quality = d['quality']?.toString() ?? 'STANDARD';
      _orderType = d['orderType']?.toString() ?? 'ONLINE';
      _visibility = d['visibility']?.toString() ?? 'PUBLIC';
      _badges = d['badges']?.toString() ?? 'NEW';
      _stockStatus = d['stockStatus']?.toString() ?? 'AVAILABLE';
    }
  }

  Future<void> _pickImage() async {
    debugPrint('📸 [ADD PRODUCT] Opening picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) {
      debugPrint('📸 [ADD PRODUCT] Picker cancelled');
      return;
    }

    debugPrint('📸 [ADD PRODUCT] Selected: ${media.path}');
    
    String? finalPath = media.path;
    if (!kIsWeb) {
      finalPath = await ref.read(mediaServiceProvider).cropImage(
        media.path,
        cropStyle: CropStyle.rectangle,
        aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
        title: 'Crop Product Photo (1:1 Square)',
      );
      if (finalPath == null) return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ImagePreviewScreen(
          imagePath: finalPath!,
          onConfirm: () => _uploadImage(MediaFile(
            path: finalPath!,
            fileName: media.fileName,
            extension: media.extension,
            type: media.type,
            fileSize: media.fileSize,
          )),
        ),
      ),
    );
  }

  Future<void> _uploadImage(MediaFile media) async {
    debugPrint('📸 [ADD PRODUCT] Uploading image: ${media.fileName}');
    setState(() => _isUploading = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        XFile(media.path, name: media.fileName), 
        folder: 'products'
      );
      if (res != null) {
        debugPrint('📸 [ADD PRODUCT] Upload success: ${res.url}');
        setState(() => _imageUrls.add(res.url));
      } else {
        debugPrint('📸 [ADD PRODUCT] Upload returned null');
      }
    } catch (e, stack) {
      debugPrint('❌ [ADD PRODUCT] Upload error: $e');
      debugPrint('❌ [ADD PRODUCT] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      setState(() => _isUploading = false);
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

    if (_imageUrls.isEmpty || _nameController.text.isEmpty || _priceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.fillRequiredFields)));
      return;
    }
    setState(() { _backendError = _nameError = _priceError = null; });
    final notifier = ref.read(shopManagementControllerProvider.notifier);
    
    final name = _nameController.text;
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final imageUrls = _imageUrls;
    final description = _descriptionController.text;

    if (widget.initialData != null) {
      await notifier.updateProduct(
        id: (widget.initialData!['productId'] ?? widget.initialData!['id']).toString(), 
        name: name, 
        price: price, 
        imageUrls: imageUrls, 
        description: description, 
        stockStatus: _stockStatus,
        quality: _quality, 
        orderType: _orderType, 
        shopId: shopId, 
        visibility: _visibility, 
        badges: _badges
      );
    } else {
      await notifier.addProduct(
        name: name, 
        price: price, 
        imageUrls: imageUrls, 
        description: description, 
        stockStatus: _stockStatus, 
        quality: _quality, 
        orderType: _orderType, 
        shopId: shopId, 
        visibility: _visibility, 
        badges: _badges
      );
    }
    if (mounted && !ref.read(shopManagementControllerProvider).hasError) {
      Navigator.pop(context);
    } else {
      final error = ref.read(shopManagementControllerProvider).error;
      final errStr = error != null ? ErrorTranslator.translate(context, getDioError(error)) : l10n.failedToSaveProduct;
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
    final isDark = theme.brightness == Brightness.dark;
    final state = ref.watch(shopManagementControllerProvider);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor, 
        elevation: 0, 
        leading: BackButton(color: theme.colorScheme.onSurface), 
        title: Text(widget.initialData != null ? l10n.editProduct : l10n.addProduct, style: TextStyle(color: theme.colorScheme.onSurface)), 
        actions: [
          IconButton(
            onPressed: (state.isLoading || _isUploading) ? null : _save, 
            icon: Icon(Icons.check_circle, color: (state.isLoading || _isUploading) ? Colors.grey : Colors.blue, size: 28)
          )
        ]
      ),
      body: Stack(children: [
        SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          FormErrorBanner(message: _backendError),
          Text(l10n.productImages, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
          const SizedBox(height: 10),
          SizedBox(height: 110, child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: _imageUrls.length + 1, itemBuilder: (c, i) => i == _imageUrls.length ? GestureDetector(onTap: _pickImage, child: Container(width: 110, margin: const EdgeInsets.only(right: 10), decoration: BoxDecoration(color: isDark ? Colors.grey[900] : Colors.grey[50], borderRadius: BorderRadius.circular(15), border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[300]!)), child: const Icon(Icons.add_a_photo_outlined, color: Colors.grey))) : Stack(children: [Container(width: 110, margin: const EdgeInsets.only(right: 10), child: ClipRRect(borderRadius: BorderRadius.circular(15), child: CommonNetworkImage(imageUrl: _imageUrls[i], fit: BoxFit.cover))), Positioned(top: 5, right: 15, child: GestureDetector(onTap: () {
            final removedUrl = _imageUrls[i];
            setState(() => _imageUrls.removeAt(i));
            ref.read(mediaServiceProvider).deleteMedia(removedUrl);
          }, child: const CircleAvatar(radius: 10, backgroundColor: Colors.red, child: Icon(Icons.close, color: Colors.white, size: 12))))]))),
          const SizedBox(height: 25),
          FormInputField(hint: l10n.productName, icon: Icons.shopping_bag_outlined, controller: _nameController, errorText: _nameError),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.priceWithCurrency, icon: Icons.currency_rupee, keyboardType: TextInputType.number, controller: _priceController, errorText: _priceError),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.description, icon: Icons.description_outlined, controller: _descriptionController, maxLines: 3),
          const SizedBox(height: 25),
          FormToggle(label: l10n.stockStatus, options: const ['AVAILABLE', 'LOW_STOCK', 'OUT_OF_STOCK'], selected: _stockStatus, onChanged: (v) => setState(() => _stockStatus = v)),
          const SizedBox(height: 15),
          FormToggle(label: l10n.visibility, options: const ['PUBLIC', 'PRIVATE', 'HIDDEN'], selected: _visibility, onChanged: (v) => setState(() => _visibility = v)),
          const SizedBox(height: 15),
          FormToggle(label: l10n.orderType, options: const ['ONLINE', 'PRE-ORDER'], selected: _orderType, onChanged: (v) => setState(() => _orderType = v)),
          const SizedBox(height: 15),
          FormToggle(label: l10n.quality, options: const ['STANDARD', 'PREMIUM', 'LUXURY'], selected: _quality, onChanged: (v) => setState(() => _quality = v)),
        ])),
        if (_isUploading || state.isLoading) Container(color: Colors.black26, child: const Center(child: CircularProgressIndicator()))
      ]),
    );
  }
}
