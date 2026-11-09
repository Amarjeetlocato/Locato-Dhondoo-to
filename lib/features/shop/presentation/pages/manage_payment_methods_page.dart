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

    setState(() => _uploadingSlots[index] = true);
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
        'paymentQrCodes': _qrCodes,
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
              'Upload clear images of your PhonePe, Google Pay, or Paytm QR code.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(child: _buildQrSlot(0, 'Primary QR Code')),
                const SizedBox(width: 14),
                Expanded(child: _buildQrSlot(1, 'Secondary QR Code')),
              ],
            ),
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
    final bool hasImage = index < _qrCodes.length && _qrCodes[index].isNotEmpty;
    final String? imageUrl = hasImage ? _qrCodes[index] : null;

    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasImage ? Colors.blue.shade300 : Colors.grey.shade300,
          width: hasImage ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: isUploading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 8),
                  Text('Uploading QR...', style: TextStyle(fontSize: 11, color: Colors.grey)),
                ],
              ),
            )
          : hasImage
              ? Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: CommonNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.close, size: 16, color: Colors.white),
                          onPressed: () => _removeQr(index),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        decoration: const BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.vertical(bottom: Radius.circular(14)),
                        ),
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                )
              : InkWell(
                  onTap: () => _pickAndUploadQr(index),
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add_a_photo_outlined, color: Colors.blue, size: 24),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        label,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Tap to upload',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
    );
  }
}
