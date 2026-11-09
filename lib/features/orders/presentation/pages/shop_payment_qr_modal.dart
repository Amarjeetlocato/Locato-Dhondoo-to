import 'dart:math' as math;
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
  final String? initialUpiId2;
  final List<String>? initialQrCodes;
  final String? initialNotes;

  const ShopPaymentQrModal({
    super.key,
    required this.shopId,
    required this.shopName,
    required this.orderId,
    required this.amount,
    this.initialUpiId,
    this.initialUpiId2,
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
    String? initialUpiId2,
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
        initialUpiId2: initialUpiId2,
        initialQrCodes: initialQrCodes,
        initialNotes: initialNotes,
      ),
    );
  }

  @override
  ConsumerState<ShopPaymentQrModal> createState() => _ShopPaymentQrModalState();
}

class _ShopPaymentQrModalState extends ConsumerState<ShopPaymentQrModal>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  String? _upiId;
  String? _upiId2;
  String? _qr1Url;
  String? _qr2Url;
  List<String> _qrCodes = [];
  String? _paymentNotes;

  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(_flipController);

    _upiId = widget.initialUpiId;
    _upiId2 = widget.initialUpiId2;
    _qrCodes = widget.initialQrCodes ?? [];
    if (_qrCodes.isNotEmpty) _qr1Url = _qrCodes[0];
    if (_qrCodes.length > 1) _qr2Url = _qrCodes[1];
    _paymentNotes = widget.initialNotes;

    if (_upiId == null && _qrCodes.isEmpty) {
      _fetchShopPaymentDetails();
    } else {
      _isLoading = false;
    }
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    if (_flipController.isCompleted) {
      _flipController.reverse();
    } else {
      _flipController.forward();
    }
  }

  Future<void> _fetchShopPaymentDetails() async {
    try {
      final dio = ref.read(dioProvider);
      dynamic res;
      try {
        res = await dio.get('/api/businesses/${widget.shopId}/payment-methods');
      } catch (_) {
        res = await dio.get('/api/businesses/${widget.shopId}');
      }

      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;

      if (data is Map && mounted) {
        setState(() {
          _upiId = (data['upiId'] ?? data['upi_id'] ?? data['paymentUpiId'])?.toString();
          _upiId2 = (data['upiId2'] ?? data['upi_id_2'])?.toString();

          _qr1Url = (data['paymentQrCode1Url'] ?? data['payment_qr_code1_url'])?.toString();
          _qr2Url = (data['paymentQrCode2Url'] ?? data['payment_qr_code2_url'])?.toString();

          final rawQr = data['paymentQrCodes'] ?? data['payment_qr_codes'];
          List<String> list = [];
          if (rawQr is List) {
            list = rawQr.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
          } else if (rawQr is String && rawQr.trim().isNotEmpty) {
            list = rawQr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
          }

          if (_qr1Url != null && _qr1Url!.trim().isNotEmpty && !list.contains(_qr1Url!.trim())) {
            list.insert(0, _qr1Url!.trim());
          }
          if (_qr2Url != null && _qr2Url!.trim().isNotEmpty && !list.contains(_qr2Url!.trim())) {
            list.add(_qr2Url!.trim());
          }

          _qrCodes = list;
          _paymentNotes = (data['paymentNotes'] ?? data['payment_notes'] ?? data['upiNotes'])?.toString();
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _launchUpiPay(String targetUpi) async {
    final upi = targetUpi.trim();
    if (upi.isEmpty) return;

    final amountStr = widget.amount.toStringAsFixed(2);
    final cleanShopName = widget.shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '');
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6) : widget.orderId;

    final upiUriString = 'upi://pay?pa=$upi&pn=${Uri.encodeComponent(cleanShopName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';
    final Uri upiUri = Uri.parse(upiUriString);

    try {
      final launched = await launchUrl(upiUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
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

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard! 📋'),
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final amountFormatted = widget.amount.toStringAsFixed(2);
    final shortOrderId = widget.orderId.length > 6 ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase() : widget.orderId.toUpperCase();

    final primaryQr = (_qr1Url != null && _qr1Url!.trim().isNotEmpty)
        ? _qr1Url!
        : (_qrCodes.isNotEmpty ? _qrCodes[0] : '');

    final secondaryQr = (_qr2Url != null && _qr2Url!.trim().isNotEmpty)
        ? _qr2Url!
        : (_qrCodes.length > 1 ? _qrCodes[1] : primaryQr);

    final isSingleQr = primaryQr == secondaryQr || secondaryQr.isEmpty;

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
                // 1. Direct Pay via Primary & Secondary UPI App Buttons
                if (_upiId != null && _upiId!.isNotEmpty) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchUpiPay(_upiId!),
                      icon: const Icon(Icons.flash_on_rounded, size: 22),
                      label: const Text(
                        'PAY VIA PRIMARY UPI (GPay/PhonePe) ⚡',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 0.3),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B5E20),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 3,
                      ),
                    ),
                  ),
                  if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _launchUpiPay(_upiId2!),
                        icon: const Icon(Icons.account_balance_wallet_rounded, size: 18, color: Colors.indigo),
                        label: Text(
                          'PAY VIA SECONDARY UPI (${_upiId2!})',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.indigo),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(color: Colors.indigo, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                  ],
                ] else if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _launchUpiPay(_upiId2!),
                      icon: const Icon(Icons.flash_on_rounded, size: 22),
                      label: const Text(
                        'PAY VIA SECONDARY UPI ⚡',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B5E20),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ] else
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
                            'Shopkeeper UPI ID not configured for 1-tap app payment. Please scan the QR code below.',
                            style: TextStyle(fontSize: 12, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 20),

                // 2. UPI ID Info Cards
                if (_upiId != null && _upiId!.isNotEmpty)
                  _buildUpiCard(context, label: 'Primary UPI ID', value: _upiId!, isDark: isDark),

                if (_upiId2 != null && _upiId2!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _buildUpiCard(context, label: 'Secondary UPI ID', value: _upiId2!, isDark: isDark),
                ],

                const SizedBox(height: 24),

                // 3. 3D Flippable Scanner QR Card (Front & Back)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.qr_code_scanner_rounded, size: 20, color: AppTheme.primaryColor),
                    const SizedBox(width: 6),
                    Text(
                      isSingleQr ? 'Shop Scanner QR Code 📷' : 'Dual Scanner QR Card (Tap to Flip 🔄)',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                if (primaryQr.isNotEmpty)
                  Center(
                    child: _build3DFlipScannerCard(
                      frontUrl: primaryQr,
                      backUrl: secondaryQr,
                      isSingleQr: isSingleQr,
                      isDark: isDark,
                      amountFormatted: amountFormatted,
                    ),
                  )
                else if (_upiId != null && _upiId!.isNotEmpty)
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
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

  Widget _buildUpiCard(BuildContext context, {required String label, required String value, required bool isDark}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey.shade800 : Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: () => _copyToClipboard(value, label),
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
    );
  }

  Widget _build3DFlipScannerCard({
    required String frontUrl,
    required String backUrl,
    required bool isSingleQr,
    required bool isDark,
    required String amountFormatted,
  }) {
    return GestureDetector(
      onTap: _toggleFlip,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, child) {
          final angle = _flipAnimation.value * math.pi;
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle);

          final showFront = _flipAnimation.value < 0.5;

          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: showFront
                ? _buildQrSideCard(
                    url: frontUrl,
                    sideLabel: isSingleQr ? 'FRONT & BACK - MAIN SCANNER QR 🔄' : 'FRONT SIDE - SCANNER QR 1 🔄 (Tap to Flip)',
                    badgeColor: Colors.blue,
                    isDark: isDark,
                  )
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildQrSideCard(
                      url: backUrl.isNotEmpty ? backUrl : frontUrl,
                      sideLabel: isSingleQr ? 'BACK SIDE - MAIN SCANNER QR 🔄' : 'BACK SIDE - SCANNER QR 2 🔄 (Tap to Flip)',
                      badgeColor: Colors.purple,
                      isDark: isDark,
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildQrSideCard({
    required String url,
    required String sideLabel,
    required Color badgeColor,
    required bool isDark,
  }) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A2A) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor.withValues(alpha: 0.5), width: 2),
        boxShadow: [
          BoxShadow(
            color: badgeColor.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flip_rounded, size: 14, color: badgeColor),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    sideLabel,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CommonNetworkImage(
                imageUrl: url,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
