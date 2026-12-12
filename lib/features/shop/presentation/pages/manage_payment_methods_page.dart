import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_provider.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class ManagePaymentMethodsPage extends ConsumerStatefulWidget {
  final String businessId;
  final String initialUpiId;
  final String initialUpiId2;
  final List<String> initialQrCodes;
  final String initialNotes;

  const ManagePaymentMethodsPage({
    super.key,
    required this.businessId,
    this.initialUpiId = '',
    this.initialUpiId2 = '',
    this.initialQrCodes = const [],
    this.initialNotes = '',
  });

  @override
  ConsumerState<ManagePaymentMethodsPage> createState() => _ManagePaymentMethodsPageState();
}

class _ManagePaymentMethodsPageState extends ConsumerState<ManagePaymentMethodsPage> {
  late TextEditingController _upiIdController;
  late TextEditingController _upiId2Controller;
  late TextEditingController _notesController;
  late List<String> _qrCodes;
  bool _isSaving = false;
  bool _isLoading = false;
  final Map<int, bool> _uploadingSlots = {};
  final Map<int, Uint8List> _croppedBytesSlots = {};

  @override
  void initState() {
    super.initState();
    _upiIdController = TextEditingController(text: widget.initialUpiId);
    _upiId2Controller = TextEditingController(text: widget.initialUpiId2);
    _notesController = TextEditingController(text: widget.initialNotes);
    _qrCodes = List<String>.from(widget.initialQrCodes);

    // Fetch authoritative live payment details from the backend
    _fetchLivePaymentDetails();
  }

  Future<void> _fetchLivePaymentDetails() async {
    if (widget.businessId.isEmpty || widget.businessId == 'null') return;
    try {
      setState(() => _isLoading = true);
      final dio = ref.read(dioProvider);
      dynamic res;
      try {
        res = await dio.get('/api/businesses/${widget.businessId}/payment-methods');
      } catch (_) {
        res = await dio.get('/api/businesses/${widget.businessId}');
      }

      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;
      if (data is Map && mounted) {
        final qr1 = (data['paymentQrCode1Url'] ?? data['payment_qr_code1_url'] ?? '').toString().trim();
        final qr2 = (data['paymentQrCode2Url'] ?? data['payment_qr_code2_url'] ?? '').toString().trim();
        List<String> list = [];
        if (qr1.isNotEmpty && qr1 != 'null') list.add(qr1);
        if (qr2.isNotEmpty && qr2 != 'null') list.add(qr2);

        if (list.isEmpty) {
          final rawQr = data['paymentQrCodes'] ?? data['payment_qr_codes'];
          if (rawQr is List) {
            list = rawQr.map((e) => e.toString().trim()).where((e) => e.isNotEmpty && e != 'null').toList();
          } else if (rawQr is String && rawQr.trim().isNotEmpty) {
            list = rawQr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty && e != 'null').toList();
          }
        }

        setState(() {
          if (list.isNotEmpty) {
            _qrCodes = list;
          }
          final upi = (data['upiId'] ?? data['upi_id'] ?? data['paymentUpiId'])?.toString();
          if (upi != null && upi.isNotEmpty && _upiIdController.text.isEmpty) {
            _upiIdController.text = upi;
          }
          final upi2 = (data['upiId2'] ?? data['upi_id_2'])?.toString();
          if (upi2 != null && upi2.isNotEmpty && _upiId2Controller.text.isEmpty) {
            _upiId2Controller.text = upi2;
          }
          final notes = (data['paymentNotes'] ?? data['payment_notes'] ?? data['upiNotes'])?.toString();
          if (notes != null && notes.isNotEmpty && _notesController.text.isEmpty) {
            _notesController.text = notes;
          }
        });
      }
    } catch (e) {
      debugPrint('ℹ️ [PAYMENT] Error fetching live payment details: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _upiIdController.dispose();
    _upiId2Controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  /// Flow:
  /// 1. User picks/takes a picture.
  /// 2. InteractiveSquareCropperDialog opens -> user adjusts/zooms/pans inside the square box.
  /// 3. The exact square area is captured at high resolution (100% WYSIWYG).
  /// 4. That exact cropped image is uploaded to server & shown in the QR slot.
  Future<void> _pickAndUploadQr(int index) async {
    final media = await MediaSourceBottomSheet.show(
      context,
      allowVideo: false,
    );

    if (media == null) return;

    final mediaService = ref.read(mediaServiceProvider);

    // Read picked image bytes
    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    // Show Square Cropper dialog (Drag, Pinch & Zoom within square)
    final croppedBytes = await InteractiveSquareCropperDialog.show(context, rawBytes);
    if (croppedBytes == null) {
      // User cancelled crop
      return;
    }

    final String fileName = 'payment_qr_${DateTime.now().millisecondsSinceEpoch}.png';

    // Prepare XFile for upload (Web uses fromData, Mobile writes to temp file)
    XFile xfileToUpload;
    if (kIsWeb) {
      xfileToUpload = XFile.fromData(
        croppedBytes,
        name: fileName,
        mimeType: 'image/png',
      );
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      xfileToUpload = XFile(file.path, name: fileName, mimeType: 'image/png');
    }

    setState(() {
      _uploadingSlots[index] = true;
      _croppedBytesSlots[index] = croppedBytes; // Instant local memory preview
    });

    try {
      final response = await mediaService.uploadXFile(
        xfileToUpload,
        folder: 'payment_qr',
      );

      final uploadedUrl = response?.url;
      if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
        setState(() {
          if (index < _qrCodes.length) {
            _qrCodes[index] = uploadedUrl;
          } else {
            _qrCodes.add(uploadedUrl);
          }
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(context.l10n.croppedQrUploadedSuccess),
              backgroundColor: AppTheme.successColor,
            ),
          );
        }
      } else {
        throw Exception('Failed to retrieve uploaded image URL');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.failedToUploadQr(e.toString())),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _uploadingSlots[index] = false);
      }
    }
  }

  void _removeQr(int index) {
    setState(() {
      _croppedBytesSlots.remove(index);
      if (index < _qrCodes.length) {
        _qrCodes.removeAt(index);
      }
    });
  }

  Future<void> _savePaymentSettings() async {
    final upiId = _upiIdController.text.trim();
    final notes = _notesController.text.trim();

    setState(() => _isSaving = true);
    try {
      final dio = ref.read(dioProvider);
      final qr1 = _qrCodes.isNotEmpty ? _qrCodes[0].trim() : '';
      final qr2 = _qrCodes.length > 1 ? _qrCodes[1].trim() : '';

      final payload = {
        'upiId': upiId,
        'upiId2': _upiId2Controller.text.trim(),
        'paymentQrCode1Url': qr1,
        'paymentQrCode2Url': qr2,
        'paymentNotes': notes,
      };

      await dio.patch('/api/businesses/${widget.businessId}', data: payload);
      ShopRepositoryImpl.invalidateShopCache(widget.businessId);

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.paymentDetailsUpdatedSuccess),
            backgroundColor: AppTheme.successColor,
          ),
        );
        Navigator.pop(context, true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(shopDetailControllerProvider(widget.businessId));
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.failedToSavePayment(e.toString())),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.managePaymentMethods, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Banner Info
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.qr_code_2_rounded, color: Colors.blue, size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Configure your shop\'s UPI ID and QR codes. Customers placing orders will be able to launch GPay/PhonePe or scan your QR code directly.',
                      style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 2. UPI ID Input Field
            Text(
              l10n.shopUpiId,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Enables 1-Tap payment launch in Google Pay, PhonePe, Paytm, or BHIM.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            AutoSemantics(
              label: 'primary_upi_id',
              isTextField: true,
              child: TextField(
                controller: _upiIdController,
                decoration: InputDecoration(
                  labelText: 'Primary UPI ID',
                  hintText: 'e.g. yourshopname@ybl or 9876543210@paytm',
                  prefixIcon: const Icon(Icons.account_balance_wallet_outlined, color: Colors.blue),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
            ),
            const SizedBox(height: 12),
            AutoSemantics(
              label: 'secondary_upi_id',
              isTextField: true,
              child: TextField(
                controller: _upiId2Controller,
                decoration: InputDecoration(
                  labelText: 'Secondary UPI ID (Optional)',
                  hintText: 'e.g. backup@upi or 9876543210@gpay',
                  prefixIcon: const Icon(Icons.account_balance_wallet_rounded, color: Colors.indigo),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
            ),
            const SizedBox(height: 28),

            // 3. QR Codes Upload (Max 2)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Payment QR Codes (Max 2)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                if (_isLoading)
                  const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  Text(
                    '${_qrCodes.length}/2 Uploaded',
                    style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Upload clear, scannable square images of your PhonePe, Google Pay, or Paytm QR code.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),

            // Full-size 1:1 square display matching the actual shop payment QR scanner size
            _buildQrSlot(0, 'Primary QR (Main)'),
            const SizedBox(height: 18),
            _buildQrSlot(1, 'Secondary QR (Backup)'),
            const SizedBox(height: 28),

            // 4. Payment Notes & Instructions
            Text(
              l10n.paymentNotesInstructions,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Optional instructions displayed to customers on the payment modal.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            AutoSemantics(
              label: 'payment_instructions_notes',
              isTextField: true,
              child: TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'e.g. Please share the payment screenshot in chat after completing the payment.',
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 40),
                    child: Icon(Icons.note_alt_outlined, color: Colors.blue),
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 5. Save Button
            SizedBox(
              width: double.infinity,
              child: AutoSemantics(
                label: 'save_payment_details_button',
                isButton: true,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _savePaymentSettings,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: Text(
                    _isSaving ? 'Saving Changes...' : l10n.savePaymentDetails,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrSlot(int index, String label) {
    final bool isUploading = _uploadingSlots[index] == true;
    final bool hasNetworkImage = index < _qrCodes.length && _qrCodes[index].trim().isNotEmpty;
    final String? networkUrl = hasNetworkImage ? _qrCodes[index].trim() : null;
    final Uint8List? croppedBytes = _croppedBytesSlots[index];
    final bool hasImage = hasNetworkImage || croppedBytes != null;

    return Center(
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: hasImage ? Colors.blue.shade400 : Colors.grey.shade300,
            width: hasImage ? 2 : 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: hasImage ? Colors.blue.withValues(alpha: 0.1) : Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header Tag with Slot Name and Action
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: hasImage ? Colors.blue.shade50 : Colors.grey.shade100,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Row(
                children: [
                  Icon(
                    hasImage ? Icons.qr_code_rounded : Icons.qr_code_scanner_rounded,
                    size: 16,
                    color: hasImage ? Colors.blue.shade700 : Colors.grey.shade700,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: hasImage ? Colors.blue.shade800 : Colors.grey.shade800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (hasImage && !isUploading) ...[
                    const SizedBox(width: 6),
                    InkWell(
                      onTap: () => _removeQr(index),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.delete_outline, size: 13, color: Colors.red),
                            SizedBox(width: 2),
                            Text('Remove', style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Main 1:1 Square Area (240x240 - matches exact shop payment QR scanner display)
            Container(
              width: 240,
              height: 240,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // 1. Content: Display exact cropped bytes or network image
                  if (hasImage)
                    InkWell(
                      onTap: () => _pickAndUploadQr(index),
                      borderRadius: BorderRadius.circular(16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(6),
                          child: _buildQrDisplayWidget(networkUrl, croppedBytes),
                        ),
                      ),
                    )
                  else
                    InkWell(
                      onTap: () => _pickAndUploadQr(index),
                      borderRadius: BorderRadius.circular(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.add_a_photo_outlined, color: Colors.blue, size: 36),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Tap to Upload QR Code',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Full size (240x240 scannable)',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                  // 2. Uploading Indicator Overlay
                  if (isUploading)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(strokeWidth: 3),
                            SizedBox(height: 12),
                            Text(
                              'Uploading QR Code...',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Displaying full scannable size',
                              style: TextStyle(fontSize: 11, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Bottom Action: Single Clean "Change Image" Button
            if (hasImage && !isUploading)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _pickAndUploadQr(index),
                      icon: const Icon(Icons.edit_outlined, size: 14),
                      label: const Text('Change Image', style: TextStyle(fontSize: 12)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        side: BorderSide(color: Colors.blue.shade300),
                        foregroundColor: Colors.blue.shade800,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Displays either the exact cropped memory bytes or the network URL
  Widget _buildQrDisplayWidget(String? networkUrl, Uint8List? croppedBytes) {
    if (croppedBytes != null && croppedBytes.isNotEmpty) {
      return Image.memory(
        croppedBytes,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        errorBuilder: (_, __, ___) => _buildNetworkFallback(networkUrl),
      );
    }
    return _buildNetworkFallback(networkUrl);
  }

  Widget _buildNetworkFallback(String? networkUrl) {
    if (networkUrl != null && networkUrl.isNotEmpty) {
      return CommonNetworkImage(
        imageUrl: networkUrl,
        fit: BoxFit.contain,
        placeholderAsset: 'assets/images/app_logo.png',
        errorWidget: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.qr_code_2_rounded, color: Colors.blue, size: 48),
              SizedBox(height: 6),
              Text('Scannable QR', style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
