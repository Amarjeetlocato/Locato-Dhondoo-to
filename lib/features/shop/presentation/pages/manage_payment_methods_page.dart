import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_provider.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';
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
  final Map<int, bool> _uploadingSlots = {};
  final Map<int, File> _localPreviewFiles = {};

  @override
  void initState() {
    super.initState();
    _upiIdController = TextEditingController(text: widget.initialUpiId);
    _upiId2Controller = TextEditingController(text: widget.initialUpiId2);
    _notesController = TextEditingController(text: widget.initialNotes);
    _qrCodes = List<String>.from(widget.initialQrCodes);
  }

  @override
  void dispose() {
    _upiIdController.dispose();
    _upiId2Controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickAndUploadQr(int index) async {
    final media = await MediaSourceBottomSheet.show(
      context,
      allowVideo: false,
    );

    if (media == null) return;

    final pickedFile = File(media.path);
    setState(() {
      _uploadingSlots[index] = true;
      _localPreviewFiles[index] = pickedFile;
    });

    try {
      final mediaService = ref.read(mediaServiceProvider);
      final response = await mediaService.uploadXFile(
        XFile(media.path),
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
          _localPreviewFiles.remove(index);
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('QR Code image uploaded successfully! ✅'),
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
            content: Text('Failed to upload QR image: $e'),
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
      _localPreviewFiles.remove(index);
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
      final payload = {
        'upiId': upiId,
        'upiId2': _upiId2Controller.text.trim(),
        'paymentQrCode1Url': _qrCodes.isNotEmpty ? _qrCodes[0] : '',
        'paymentQrCode2Url': _qrCodes.length > 1 ? _qrCodes[1] : '',
        'paymentNotes': notes,
      };

      await dio.patch('/api/businesses/${widget.businessId}', data: payload);
      ref.invalidate(shopkeeperDashboardControllerProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment details updated successfully! ✅'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save payment details: $e'),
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
            TextField(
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
            const SizedBox(height: 12),
            TextField(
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
            const SizedBox(height: 28),

            // 3. QR Codes Upload (Max 2)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Payment QR Codes (Max 2)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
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
            _buildQrSlot(0, 'Primary Payment QR Code (Main Scanner)'),
            const SizedBox(height: 18),
            _buildQrSlot(1, 'Secondary Payment QR Code (Backup)'),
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
            TextField(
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
            const SizedBox(height: 32),

            // 5. Save Button
            SizedBox(
              width: double.infinity,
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
          ],
        ),
      ),
    );
  }

  Widget _buildQrSlot(int index, String label) {
    final bool isUploading = _uploadingSlots[index] == true;
    final bool hasNetworkImage = index < _qrCodes.length && _qrCodes[index].isNotEmpty;
    final String? imageUrl = hasNetworkImage ? _qrCodes[index] : null;
    final File? localFile = _localPreviewFiles[index];
    final bool hasImage = hasNetworkImage || localFile != null;

    return Center(
      child: Container(
        width: 270,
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
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: hasImage ? Colors.blue.shade50 : Colors.grey.shade100,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        hasImage ? Icons.qr_code_rounded : Icons.qr_code_scanner_rounded,
                        size: 16,
                        color: hasImage ? Colors.blue.shade700 : Colors.grey.shade700,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: hasImage ? Colors.blue.shade800 : Colors.grey.shade800,
                        ),
                      ),
                    ],
                  ),
                  if (hasImage && !isUploading)
                    InkWell(
                      onTap: () => _removeQr(index),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.delete_outline, size: 14, color: Colors.red),
                            SizedBox(width: 2),
                            Text('Remove', style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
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
                  // 1. Content: Image (Local file or Network) OR Empty Placeholder
                  if (hasImage)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        color: Colors.white,
                        padding: const EdgeInsets.all(6),
                        child: localFile != null
                            ? Image.file(
                                localFile,
                                fit: BoxFit.contain, // preserve QR integrity without cropping
                              )
                            : CommonNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.contain, // preserve QR integrity without cropping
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

                  // 2. Uploading Indicator Overlay (If currently uploading, QR remains full size behind overlay!)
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
}
