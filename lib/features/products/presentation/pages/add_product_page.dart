import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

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
  final _descController = TextEditingController();
  final _categoryController = TextEditingController();
  final List<String> _imageUrls = [];
  bool _isUploading = false;
  String _stockStatus = 'AVAILABLE';

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _nameController.text = d['productName'] ?? d['name'] ?? '';
      _priceController.text = (d['price'] ?? '').toString();
      _descController.text = d['description'] ?? '';
      _categoryController.text = d['category'] ?? '';
      if (d['imageUrl'] != null && d['imageUrl'].toString().isNotEmpty) {
        _imageUrls.add(d['imageUrl'].toString());
      }
      if (d['images'] is List) {
        _imageUrls.addAll((d['images'] as List).map((e) => e.toString()));
      }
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

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    // Interactive 1:1 Square Cropper for Products
    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.square,
      title: 'Adjust Product Photo (1:1)',
      subtitle: 'Position product photo inside the square. What you see is exactly what gets cut and uploaded.',
    );
    if (croppedBytes == null) return;

    final fileName = 'product_${DateTime.now().millisecondsSinceEpoch}.png';
    XFile xfileToUpload;
    if (kIsWeb) {
      xfileToUpload = XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      xfileToUpload = XFile(file.path, name: fileName, mimeType: 'image/png');
    }

    await _uploadXFileImage(xfileToUpload);
  }

  Future<void> _uploadXFileImage(XFile xFile) async {
    debugPrint('📸 [ADD PRODUCT] Uploading cropped image: ${xFile.name}');
    setState(() => _isUploading = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        xFile,
        folder: 'products',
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
      if (mounted) setState(() => _isUploading = false);
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_imageUrls.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please upload at least one image')));
        return;
      }

      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
      final currentBusinessId = widget.initialData?['businessId'] ??
          widget.initialData?['shopId'] ??
          dashboard?['businessId'] ??
          dashboard?['shopId'];

      if (currentBusinessId == null || currentBusinessId.toString().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Business ID is missing. Please create or select shop first.')));
        return;
      }

      final data = {
        'businessId': currentBusinessId.toString(),
        'name': _nameController.text.trim(),
        'productName': _nameController.text.trim(),
        'price': double.tryParse(_priceController.text.trim()) ?? 0.0,
        'description': _descController.text.trim(),
        'category': _categoryController.text.trim(),
        'images': _imageUrls.take(4).toList(),
        'stock': _stockStatus,
        'stockStatus': _stockStatus,
        'quantity': 1,
        'quality': 'NEW',
        'orderType': 'STANDARD',
        'visibility': 'PUBLIC',
        'badges': 'REGULAR',
      };

      try {
        if (widget.initialData != null && widget.initialData!['id'] != null) {
          final pid = widget.initialData!['id'].toString();
          await ref.read(productRepositoryProvider).updateProduct(pid, data);
        } else {
          await ref.read(productRepositoryProvider).addProduct(data);
        }
        ref.invalidate(shopkeeperDashboardControllerProvider);
        if (mounted) Navigator.pop(context);
      } catch (e) {
        if (mounted) {
          if (e.toString().contains('403') || e.toString().contains('FORBIDDEN') || e.toString().contains('LIMIT_EXCEEDED')) {
            SubscriptionPlansModal.show(context, dashboard: {});
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to save product: $e')));
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialData != null ? 'Edit Product' : 'Add Product', style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Photos (Max 4)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
                            border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CommonNetworkImage(imageUrl: url, fit: BoxFit.cover),
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 16,
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _imageUrls.remove(url);
                              });
                              ref.read(mediaServiceProvider).deleteMedia(url);
                            },
                            child: const CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.black54,
                              child: Icon(Icons.close, size: 14, color: Colors.white),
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
                            border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo, color: theme.colorScheme.primary),
                              const SizedBox(height: 4),
                              Text('Add Photo', style: TextStyle(fontSize: 12, color: theme.colorScheme.primary)),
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
                decoration: InputDecoration(labelText: 'Product Name *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().length < 2) ? 'Product name must be at least 2 characters' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: 'Price (₹) *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || double.tryParse(v.trim()) == null || double.parse(v.trim()) < 0) ? 'Valid price is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(labelText: 'Category *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Category is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(labelText: 'Description *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Description is required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(widget.initialData != null ? 'Update Product' : 'Add Product', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
