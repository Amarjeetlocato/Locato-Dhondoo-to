import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/forms/common/form_common_header.dart';
import 'package:locato/features/forms/common/form_storage_cleaner_service.dart';
import 'package:locato/features/forms/product/widgets/product_step_images.dart';
import 'package:locato/features/forms/product/widgets/product_step_inventory.dart';
import 'package:locato/features/forms/product/widgets/product_step_progress_bar.dart';
import 'package:locato/features/forms/product/widgets/product_step_review.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/products/domain/entities/product.dart';
import 'package:locato/features/products/presentation/controllers/product_controller.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Next-Gen Guided Product Creation Studio Screen (Dynamic Growing Image Grid & Deferred R2 Upload)
class ProductFormScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;

  const ProductFormScreen({super.key, this.initialData});

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController(text: '1');

  int _currentStep =
      0; // 0: Product Photos, 1: Price & Stock, 2: Details & Review
  String? _editingProductId;
  String? _initialBusinessId;

  final List<String> _networkImageUrls = [];
  final List<String> _localImagePaths = [];
  List<String> _originalImages = [];

  String _stockStatus = 'AVAILABLE';
  String _quality = 'NEW';
  String _orderType = 'STANDARD';
  String _visibility = 'PUBLIC';
  String _badges = 'REGULAR';

  bool _isSaving = false;

  static const String _formId = 'product_creation_form';
  bool get _isEditMode =>
      _editingProductId != null && _editingProductId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _loadInitialData();
    } else {
      _loadLocalDraft();
    }
  }

  void _loadInitialData() {
    final d = widget.initialData!;
    final parsed = Product.fromJson(d);
    _editingProductId = parsed.productId.isNotEmpty
        ? parsed.productId
        : (d['productId'] ?? d['id'])?.toString();
    _initialBusinessId =
        parsed.businessId.isNotEmpty ? parsed.businessId : null;

    _nameController.text = parsed.name;
    if (d['price'] != null || d['productPrice'] != null) {
      _priceController.text = parsed.price.toString();
    }
    _quantityController.text = parsed.quantity.toString();
    _descController.text = parsed.description;
    _categoryController.text = parsed.category;

    _networkImageUrls
        .addAll(parsed.images.where((e) => e.trim().isNotEmpty).take(4));
    _originalImages = List<String>.from(_networkImageUrls);

    _stockStatus =
        parsed.stock.isNotEmpty ? parsed.stock.toUpperCase() : 'AVAILABLE';
    _quality = parsed.quality.isNotEmpty ? parsed.quality.toUpperCase() : 'NEW';
    _orderType = parsed.orderType.isNotEmpty
        ? parsed.orderType.toUpperCase()
        : 'STANDARD';
    _visibility = parsed.visibility.isNotEmpty
        ? parsed.visibility.toUpperCase()
        : 'PUBLIC';
    _badges =
        parsed.badges.isNotEmpty ? parsed.badges.toUpperCase() : 'REGULAR';
  }

  Future<void> _loadLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final draft = await cleaner.loadFormDraft(_formId);
    if (draft != null && mounted) {
      setState(() {
        _nameController.text = draft['name'] ?? '';
        _categoryController.text = draft['category'] ?? '';
        _descController.text = draft['description'] ?? '';
        _priceController.text = draft['price'] ?? '';
        _quantityController.text = draft['quantity'] ?? '1';
        if (draft['localImagePaths'] is List) {
          _localImagePaths.addAll(List<String>.from(draft['localImagePaths']));
        }
        if (draft['networkImageUrls'] is List) {
          _networkImageUrls
              .addAll(List<String>.from(draft['networkImageUrls']));
        }
      });
    }
  }

  Future<void> _saveLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    await cleaner.saveFormDraft(
      formId: _formId,
      data: {
        'name': _nameController.text,
        'category': _categoryController.text,
        'description': _descController.text,
        'price': _priceController.text,
        'quantity': _quantityController.text,
        'localImagePaths': _localImagePaths,
        'networkImageUrls': _networkImageUrls,
      },
      uploadedR2Urls: _networkImageUrls,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  /// Pick & 1:1 Crop Photo locally (Starts with 1 tile, expands dynamically up to 4)
  Future<void> _pickImage() async {
    if (_networkImageUrls.length + _localImagePaths.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximum 4 product photos are allowed')),
      );
      return;
    }

    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.square,
      title: 'Adjust Product Photo (1:1)',
      subtitle: 'Position product photo inside the square.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'product_${DateTime.now().millisecondsSinceEpoch}.png';
    if (kIsWeb) {
      final xfile =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
      setState(() {
        _localImagePaths.add(xfile.path);
      });
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      setState(() {
        _localImagePaths.add(file.path);
      });
    }

    _saveLocalDraft();
  }

  void _removeImageAt(int index) {
    setState(() {
      if (index < _networkImageUrls.length) {
        _networkImageUrls.removeAt(index);
      } else {
        final localIndex = index - _networkImageUrls.length;
        _localImagePaths.removeAt(localIndex);
      }
    });
    _saveLocalDraft();
  }

  /// Step 1 Next Auto-Validation & Auto-Picker Launch
  void _onStep1Next() {
    final l10n = context.l10n;
    final totalImages = _networkImageUrls.length + _localImagePaths.length;
    if (totalImages == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.photos1To4Required),
          backgroundColor: Colors.blue,
          duration: const Duration(seconds: 2),
        ),
      );
      _pickImage();
      return;
    }

    setState(() => _currentStep = 1);
  }

  /// Step 2 Next Validation (Price & Quantity check before advancing to Step 3)
  void _onStep2Next() {
    final l10n = context.l10n;
    final priceStr = _priceController.text.trim();
    if (priceStr.isEmpty || (double.tryParse(priceStr) ?? -1) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.validPriceRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    final qtyStr = _quantityController.text.trim();
    if (qtyStr.isEmpty || (int.tryParse(qtyStr) ?? -1) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.validQuantityRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => _currentStep = 2);
  }

  bool _validateForm() {
    final l10n = context.l10n;
    final totalImages = _networkImageUrls.length + _localImagePaths.length;
    if (totalImages == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.photos1To4Required),
          backgroundColor: Colors.blue,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickImage();
      return false;
    }

    final priceStr = _priceController.text.trim();
    if (priceStr.isEmpty || (double.tryParse(priceStr) ?? -1) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.validPriceRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    final qtyStr = _quantityController.text.trim();
    if (qtyStr.isEmpty || (int.tryParse(qtyStr) ?? -1) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.validQuantityRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.productNameRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    if (_categoryController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.categoryRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    if (_descController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.descriptionRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    return true;
  }

  /// Deferred Upload Flow: Uploads local images to R2 only when user clicks Publish!
  Future<void> _submitProduct() async {
    if (!_validateForm()) return;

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
      final mediaService = ref.read(mediaServiceProvider);
      final finalImageUrls = <String>[..._networkImageUrls];

      // 1. Upload local images to Cloudflare R2 / Cloudinary
      for (final localPath in _localImagePaths) {
        if (localPath.isNotEmpty) {
          final xfile = XFile(localPath);
          final uploadRes = await mediaService.uploadXFile(
            xfile,
            folder: 'product',
            isVideo: false,
          );
          if (uploadRes != null && uploadRes.url.isNotEmpty) {
            finalImageUrls.add(uploadRes.url);
          }
        }
      }

      if (finalImageUrls.isEmpty) {
        throw 'Failed to upload product images. Please try again.';
      }

      final parsedPrice = double.tryParse(_priceController.text.trim()) ?? 0.0;
      final parsedQty = int.tryParse(_quantityController.text.trim()) ?? 1;

      // 2. Construct Product entity payload matching Spring Boot CreateProductRequestDTO
      final product = Product(
        id: _editingProductId ?? '',
        productId: _editingProductId ?? '',
        businessId: currentBusinessId,
        name: _nameController.text.trim(),
        images: finalImageUrls,
        description: _descController.text.trim(),
        price: parsedPrice,
        quantity: parsedQty,
        stock: _stockStatus,
        quality: _quality,
        orderType: _orderType,
        visibility: _visibility,
        badges: _badges,
        category: _categoryController.text.trim(),
      );

      final payload = product.toBackendPayload();

      // 3. Submit to Spring Boot Backend API
      if (_isEditMode) {
        await ref
            .read(productRepositoryProvider)
            .updateProduct(_editingProductId!, payload);
      } else {
        await ref.read(productRepositoryProvider).addProduct(payload);
      }

      // 4. Cleanup local draft & replaced remote media files
      final cleaner = ref.read(formStorageCleanerServiceProvider);
      await cleaner.clearFormDraft(_formId);
      if (_localImagePaths.isNotEmpty) {
        await cleaner.cleanupLocalTempFiles(_localImagePaths);
      }

      for (final oldUrl in _originalImages) {
        if (!finalImageUrls.contains(oldUrl)) {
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
                : '📦 Product published successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(productDetailProvider(_editingProductId ?? ''));
          container.invalidate(businessProductsProvider(currentBusinessId));
          container.invalidate(shopControllerProvider);
          container.invalidate(shopDetailControllerProvider(currentBusinessId));
        });
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Failed to post Product: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final shopName =
        (dashboard?['name'] ?? dashboard?['businessName'])?.toString() ??
            'My Shop';
    final shopLogoUrl =
        (dashboard?['logoUrl'] ?? dashboard?['bannerUrl'])?.toString();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: FormCommonHeader(
        formKey: _formKey,
        headerType: FormHeaderType.auto,
        isPosting: _isSaving,
        postButtonText: _isEditMode ? 'Update' : 'Publish',
        onValidate: _validateForm,
        onPost: _submitProduct,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Step Progress Indicator
            ProductStepProgressBar(
              currentStep: _currentStep,
              hasImages:
                  (_networkImageUrls.isNotEmpty || _localImagePaths.isNotEmpty),
              hasPricing: _priceController.text.isNotEmpty,
              hasTitle: _nameController.text.isNotEmpty,
              onStepSelected: (step) => setState(() => _currentStep = step),
            ),
            const Divider(height: 1),

            // Step Content Indexed Stack
            Expanded(
              child: Form(
                key: _formKey,
                child: IndexedStack(
                  index: _currentStep,
                  children: [
                    // Step 1: Dynamic Growing Image Grid Component (Starts with 1 tile)
                    ProductStepImages(
                      networkImageUrls: _networkImageUrls,
                      localImagePaths: _localImagePaths,
                      onAddImage: _pickImage,
                      onRemoveImage: _removeImageAt,
                      onNextStep: _onStep1Next,
                    ),

                    // Step 2: Price, Stock Quantity & Inventory Options Component
                    ProductStepInventory(
                      priceController: _priceController,
                      quantityController: _quantityController,
                      stockStatus: _stockStatus,
                      quality: _quality,
                      orderType: _orderType,
                      visibility: _visibility,
                      badges: _badges,
                      onStockStatusChanged: (val) =>
                          setState(() => _stockStatus = val),
                      onQualityChanged: (val) => setState(() => _quality = val),
                      onOrderTypeChanged: (val) =>
                          setState(() => _orderType = val),
                      onVisibilityChanged: (val) =>
                          setState(() => _visibility = val),
                      onBadgesChanged: (val) => setState(() => _badges = val),
                      onBackStep: () => setState(() => _currentStep = 0),
                      onNextStep: _onStep2Next,
                    ),

                    // Step 3: Details & Live Customer Product Card Component
                    ProductStepReview(
                      nameController: _nameController,
                      categoryController: _categoryController,
                      descController: _descController,
                      price: _priceController.text,
                      quantity: _quantityController.text,
                      stockStatus: _stockStatus,
                      quality: _quality,
                      networkImageUrls: _networkImageUrls,
                      localImagePaths: _localImagePaths,
                      shopName: shopName,
                      shopLogoUrl: shopLogoUrl,
                      isSaving: _isSaving,
                      isEditMode: _isEditMode,
                      onBackStep: () => setState(() => _currentStep = 1),
                      onSubmit: _submitProduct,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
