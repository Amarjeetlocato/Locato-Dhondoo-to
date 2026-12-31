import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/products/domain/entities/product.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class AddProductPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddProductPage({super.key, this.initialData});

  @override
  ConsumerState<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends ConsumerState<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');
  final _descController = TextEditingController();
  final _categoryController = TextEditingController();

  final List<String> _imageUrls = [];
  List<String> _originalImages = [];
  bool _isUploading = false;
  bool _isSaving = false;

  String? _editingProductId;
  String? _initialBusinessId;
  String _stockStatus = 'AVAILABLE';
  String _quality = 'NEW';
  String _orderType = 'STANDARD';
  String _visibility = 'PUBLIC';
  String _badges = 'REGULAR';

  static const List<String> _stockOptions = [
    'AVAILABLE',
    'LOW_STOCK',
    'OUT_OF_STOCK'
  ];
  static const List<String> _qualityOptions = [
    'NEW',
    'PREMIUM',
    'STANDARD',
    'REFURBISHED',
    'USED',
    'ECONOMY'
  ];
  static const List<String> _orderTypeOptions = [
    'STANDARD',
    'PRE_ORDER',
    'CUSTOM',
    'BULK'
  ];
  static const List<String> _visibilityOptions = [
    'PUBLIC',
    'PRIVATE',
    'HIDDEN'
  ];
  static const List<String> _badgeOptions = [
    'REGULAR',
    'FEATURED',
    'BESTSELLER',
    'NEW_ARRIVAL',
    'DISCOUNT'
  ];

  bool get _isEditMode =>
      _editingProductId != null && _editingProductId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final parsed = Product.fromJson(widget.initialData!);
      _editingProductId = parsed.productId.isNotEmpty
          ? parsed.productId
          : (widget.initialData!['productId'] ?? widget.initialData!['id'])
              ?.toString();
      _initialBusinessId =
          parsed.businessId.isNotEmpty ? parsed.businessId : null;

      _nameController.text = parsed.name;
      if (widget.initialData!['price'] != null ||
          widget.initialData!['productPrice'] != null) {
        _priceController.text = parsed.price.toString();
      }
      _quantityController.text = parsed.quantity.toString();
      _descController.text = parsed.description;
      _categoryController.text = parsed.category;

      _imageUrls
          .addAll(parsed.images.where((e) => e.trim().isNotEmpty).take(4));
      _originalImages = List<String>.from(_imageUrls);

      _stockStatus =
          _stockOptions.contains(parsed.stock) ? parsed.stock : 'AVAILABLE';
      _quality =
          parsed.quality.isNotEmpty ? parsed.quality.toUpperCase() : 'NEW';
      _orderType = parsed.orderType.isNotEmpty
          ? parsed.orderType.toUpperCase()
          : 'STANDARD';
      _visibility = _visibilityOptions.contains(parsed.visibility)
          ? parsed.visibility
          : 'PUBLIC';
      _badges =
          parsed.badges.isNotEmpty ? parsed.badges.toUpperCase() : 'REGULAR';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    _descController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.square,
      title: 'Adjust Product Photo (1:1)',
      subtitle:
          'Position product photo inside the square. What you see is exactly what gets cut and uploaded.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'product_${DateTime.now().millisecondsSinceEpoch}.png';
    XFile xfileToUpload;
    if (kIsWeb) {
      xfileToUpload =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      xfileToUpload = XFile(file.path, name: fileName, mimeType: 'image/png');
    }

    await _uploadXFileImage(xfileToUpload);
  }

  Future<void> _uploadXFileImage(XFile xFile) async {
    setState(() => _isUploading = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
            xFile,
            folder: 'products',
          );
      if (res != null && mounted) {
        setState(() => _imageUrls.add(res.url));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ErrorTranslator.translate(context, e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_imageUrls.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.uploadAtLeastOneProductImage)),
      );
      return;
    }

    final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
    final currentBusinessId = _initialBusinessId ??
        widget.initialData?['businessId']?.toString() ??
        widget.initialData?['shopId']?.toString() ??
        dashboard?['businessId']?.toString() ??
        dashboard?['shopId']?.toString();

    if (currentBusinessId == null || currentBusinessId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.businessIdMissing)),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      if (_isEditMode) {
        await ref.read(shopManagementControllerProvider.notifier).updateProduct(
              id: _editingProductId!,
              name: _nameController.text.trim(),
              price: double.tryParse(_priceController.text.trim()) ?? 0.0,
              imageUrls: _imageUrls.take(4).toList(),
              description: _descController.text.trim(),
              quantity: int.tryParse(_quantityController.text.trim()) ?? 0,
              stockStatus: _stockStatus,
              quality: _quality,
              orderType: _orderType,
              shopId: currentBusinessId,
              visibility: _visibility,
              badges: _badges,
              category: _categoryController.text.trim(),
            );
      } else {
        await ref.read(shopManagementControllerProvider.notifier).addProduct(
              name: _nameController.text.trim(),
              price: double.tryParse(_priceController.text.trim()) ?? 0.0,
              imageUrls: _imageUrls.take(4).toList(),
              description: _descController.text.trim(),
              quantity: int.tryParse(_quantityController.text.trim()) ?? 0,
              stockStatus: _stockStatus,
              quality: _quality,
              orderType: _orderType,
              shopId: currentBusinessId,
              visibility: _visibility,
              badges: _badges,
              category: _categoryController.text.trim(),
            );
      }

      // Clean up removed R2 images only after successful save
      final mediaService = ref.read(mediaServiceProvider);
      for (final oldUrl in _originalImages) {
        if (!_imageUrls.contains(oldUrl)) {
          mediaService.deleteMedia(oldUrl);
        }
      }

      ShopRepositoryImpl.invalidateShopCache(currentBusinessId);

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(_isEditMode
                  ? 'Product updated successfully'
                  : 'Product added successfully')),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(nearbyProductsControllerProvider);
          container.invalidate(shopControllerProvider);
          container.invalidate(shopDetailControllerProvider(currentBusinessId));
        });
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        final lower = errText.toLowerCase();
        final isLimitError = lower.contains('limit') ||
            lower.contains('subscrib') ||
            lower.contains('plan') ||
            errText.toUpperCase().contains('LIMIT');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${context.l10n.failedToSaveProduct}: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: isLimitError ? Colors.amber.shade900 : null,
            action: isLimitError
                ? SnackBarAction(
                    label: 'UPGRADE PLAN ⚡',
                    textColor: Colors.amber.shade100,
                    onPressed: () => context.push(AppRoutes.subscriptionPlans),
                  )
                : null,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  List<DropdownMenuItem<String>> _buildDynamicItems(
      List<String> base, String current) {
    final items = {...base, if (current.isNotEmpty) current}.toList();
    return items
        .map(
          (v) => DropdownMenuItem(
            value: v,
            child: Text(
              v.replaceAll('_', ' '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'Edit Product' : l10n.addProduct,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Photos (1–4) *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ..._imageUrls.map((url) => Stack(
                          children: [
                            Container(
                              width: 100,
                              height: 100,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.3)),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CommonNetworkImage(
                                    imageUrl: url, fit: BoxFit.cover),
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 16,
                              child: InkWell(
                                onTap: () =>
                                    setState(() => _imageUrls.remove(url)),
                                child: const CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.black54,
                                  child: Icon(Icons.close,
                                      size: 14, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        )),
                    if (_isUploading)
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[900] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(child: CircularProgressIndicator()),
                      )
                    else if (_imageUrls.length < 4)
                      InkWell(
                        onTap: _pickImage,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: isDark ? Colors.grey[900] : Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: Colors.grey.withValues(alpha: 0.3)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo,
                                  color: theme.colorScheme.primary),
                              const SizedBox(height: 4),
                              Text('Add Photo',
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: theme.colorScheme.primary)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                maxLength: 150,
                decoration: InputDecoration(
                  labelText: 'Product Name *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().length < 2)
                    ? 'Product name must be at least 2 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Price (₹) *',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (v) {
                        final val = double.tryParse(v?.trim() ?? '');
                        if (val == null || val < 0)
                          return 'Valid price required';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: '${l10n.quantity} *',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (v) {
                        final val = int.tryParse(v?.trim() ?? '');
                        if (val == null || val < 0)
                          return 'Valid quantity required';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(
                  labelText: 'Category *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Category is required'
                    : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _stockStatus,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: '${l10n.stockStatus} *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _buildDynamicItems(_stockOptions, _stockStatus),
                      onChanged: (v) {
                        if (v != null) setState(() => _stockStatus = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _visibility,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Visibility *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items:
                          _buildDynamicItems(_visibilityOptions, _visibility),
                      onChanged: (v) {
                        if (v != null) setState(() => _visibility = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _quality,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Quality *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _buildDynamicItems(_qualityOptions, _quality),
                      onChanged: (v) {
                        if (v != null) setState(() => _quality = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _orderType,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Order Type *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _buildDynamicItems(_orderTypeOptions, _orderType),
                      onChanged: (v) {
                        if (v != null) setState(() => _orderType = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _badges,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: 'Badge *',
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                items: _buildDynamicItems(_badgeOptions, _badges),
                onChanged: (v) {
                  if (v != null) setState(() => _badges = v);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description is required'
                    : null,
              ),
              const SizedBox(height: 24),
              AutoSemantics(
                label: 'submit_product_button',
                isButton: true,
                child: ElevatedButton(
                  onPressed: (_isSaving || _isUploading) ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          _isEditMode ? 'Update Product' : l10n.addProduct,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
