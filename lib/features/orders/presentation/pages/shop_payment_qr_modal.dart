import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';

class ShopPaymentQrModal extends ConsumerStatefulWidget {
  final String shopId;
  final String shopName;
  final String orderId;
  final double amount;
  final String? initialUpiId;
  final List<String>? initialQrCodes;
  final String? initialNotes;

  const ShopPaymentQrModal({
    super.key,
    required this.shopId,
    required this.shopName,
    required this.orderId,
    required this.amount,
    this.initialUpiId,
    this.initialQrCodes,
    this.initialNotes,
  });

  static void show(
    BuildContext context, {
    required String shopId,
    required String shopName,
    required String orderId,
    required double amount,
    String? initialUpiId,
    List<String>? initialQrCodes,
    String? initialNotes,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ShopPaymentQrModal(
        shopId: shopId,
        shopName: shopName,
        orderId: orderId,
        amount: amount,
        initialUpiId: initialUpiId,
        initialQrCodes: initialQrCodes,
        initialNotes: initialNotes,
      ),
    );
  }

  @override
  ConsumerState<ShopPaymentQrModal> createState() => _ShopPaymentQrModalState();
}

class _ShopPaymentQrModalState extends ConsumerState<ShopPaymentQrModal> {
  bool _isLoading = true;
  String? _upiId;
  List<String> _qrCodes = [];
  String? _paymentNotes;

  @override
  void initState() {
    super.initState();
    _upiId = widget.initialUpiId;
    _qrCodes = widget.initialQrCodes ?? [];
    _paymentNotes = widget.initialNotes;

    if (_upiId == null && _qrCodes.isEmpty) {
      _fetchShopPaymentDetails();
    } else {
      _isLoading = false;
    }
  }

  Future<void> _fetchShopPaymentDetails() async {
    try {
      final dio = ref.read(dioProvider);
      final res = await dio.get('/api/businesses/${widget.shopId}');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;

      if (data is Map && mounted) {
        setState(() {
          _upiId = (data['upiId'] ?? data['upi_id'] ?? data['paymentUpiId'])?.toString();
          
          final rawQr = data['paymentQrCodes'] ?? data['payment_qr_codes'];
          if (rawQr is List) {
            _qrCodes = rawQr.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
          } else if (rawQr is String && rawQr.trim().isNotEmpty) {
            _qrCodes = rawQr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
          }
          
          _paymentNotes = (data['paymentNotes'] ?? data['payment_notes'] ?? data['upiNotes'])?.toString();
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _launchUpiPay() async {
    final upi = _upiId?.trim();
    if (upi == null || upi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shopkeeper has not provided a UPI ID yet. Please scan the QR code below.'),
          backgroundColor: AppTheme.warningColor,
        ),
      );
      return;
    }

    final amountStr = widget.amount.toStringAsFixed(2);
    final cleanShopName = widget.shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '');
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6) : widget.orderId;
    
    final upiUriString = 'upi://pay?pa=$upi&pn=${Uri.encodeComponent(cleanShopName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';
    final Uri upiUri = Uri.parse(upiUriString);

    try {
      final launched = await launchUrl(upiUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        // Fallback try without externalApplication
        await launchUrl(upiUri);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not open payment app: $e. You can copy the UPI ID below.'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  void _copyUpiId() {
    if (_upiId != null && _upiId!.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: _upiId!));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('UPI ID copied: $_upiId! 📋'),
          backgroundColor: AppTheme.successColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final amountFormatted = widget.amount.toStringAsFixed(2);
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase() : widget.orderId.toUpperCase();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Header: Shop Name & Amount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.shopName,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Order ID: #$shortOrderId',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Total Payable',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      Text(
                        '₹$amountFormatted',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 24),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.all(40.0),
                  child: Center(child: CircularProgressIndicator()),
                )
              else ...[
                // 1. Direct Pay via UPI App Button
                if (_upiId != null && _upiId!.isNotEmpty)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _launchUpiPay,
                      icon: const Icon(Icons.flash_on_rounded, size: 22),
                      label: const Text(
                        'PAY VIA GPay / PhonePe / Paytm ⚡',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 0.3),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B5E20),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 3,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.shade300),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.amber),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Shopkeeper UPI ID not configured for instant app payment. Please scan the QR code below.',
                            style: TextStyle(fontSize: 12, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 20),

                // 2. UPI ID Box with Copy Button
                if (_upiId != null && _upiId!.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Shopkeeper UPI ID', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text(_upiId!, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        OutlinedButton.icon(
                          onPressed: _copyUpiId,
                          icon: const Icon(Icons.copy_rounded, size: 14),
                          label: const Text('COPY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // 3. QR Code Display Section
                const Text(
                  'Or Scan Shop QR Code 📷',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                if (_qrCodes.isNotEmpty)
                  SizedBox(
                    height: 220,
                    child: PageView.builder(
                      itemCount: _qrCodes.length,
                      itemBuilder: (context, index) {
                        return Center(
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: CommonNetworkImage(
                                imageUrl: _qrCodes[index],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  )
                else if (_upiId != null && _upiId!.isNotEmpty)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: QrImageView(
                        data: 'upi://pay?pa=$_upiId&pn=${Uri.encodeComponent(widget.shopName)}&am=$amountFormatted&cu=INR',
                        version: QrVersions.auto,
                        size: 200.0,
                      ),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.qr_code_scanner_rounded, size: 48, color: Colors.grey),
                        SizedBox(height: 8),
                        Text(
                          'No QR code uploaded by shop yet.\nPlease contact the shopkeeper directly.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                // 4. Payment Notes / Instructions
                if (_paymentNotes != null && _paymentNotes!.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.notes_rounded, color: Colors.blue, size: 18),
                            SizedBox(width: 6),
                            Text('Shop Payment Note:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blue)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(_paymentNotes!, style: const TextStyle(fontSize: 12, color: Colors.black87)),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Close Button
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Close', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
