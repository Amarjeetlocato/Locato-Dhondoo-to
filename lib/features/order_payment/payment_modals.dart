import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screenshot/screenshot.dart';

import 'presentation/controllers/order_payment_controller.dart';
import 'header/payment_header_widget.dart';
import 'body/payment_body_widget.dart';
import 'footer/payment_footer_widget.dart';
import 'helpers/launch_upi_pay.dart';
import 'helpers/share_qr.dart';
import 'helpers/download_qr.dart';

class PaymentModals extends ConsumerStatefulWidget {
  final String shopId;
  final String shopName;
  final String orderId;
  final double amount;
  final String? initialUpiId;
  final String? initialUpiId2;
  final List<String>? initialQrCodes;
  final String? initialNotes;
  final String? logoUrl;

  const PaymentModals({
    super.key,
    required this.shopId,
    required this.shopName,
    required this.orderId,
    required this.amount,
    this.initialUpiId,
    this.initialUpiId2,
    this.initialQrCodes,
    this.initialNotes,
    this.logoUrl,
  });

  /// Opens the dedicated full-screen Payment & QR page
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
    String? logoUrl,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => PaymentModals(
          shopId: shopId,
          shopName: shopName,
          orderId: orderId,
          amount: amount,
          initialUpiId: initialUpiId,
          initialUpiId2: initialUpiId2,
          initialQrCodes: initialQrCodes,
          initialNotes: initialNotes,
          logoUrl: logoUrl,
        ),
      ),
    );
  }

  @override
  ConsumerState<PaymentModals> createState() => _PaymentModalsState();
}

class _PaymentModalsState extends ConsumerState<PaymentModals>
    with SingleTickerProviderStateMixin {
  final ScreenshotController _screenshotController = ScreenshotController();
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

  Future<void> _launchUpiPay(String targetUpi) async {
    await LaunchUpiPayHelper.launch(
      context: context,
      targetUpi: targetUpi,
      shopName: widget.shopName,
      orderId: widget.orderId,
      amount: widget.amount,
    );
  }

  Future<void> _shareQr() async {
    await ShareQrHelper.share(
      context: context,
      screenshotController: _screenshotController,
      orderId: widget.orderId,
      shopName: widget.shopName,
      amount: widget.amount,
    );
  }

  Future<void> _downloadQr() async {
    await DownloadQrHelper.download(
      context: context,
      screenshotController: _screenshotController,
      orderId: widget.orderId,
      shopName: widget.shopName,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final amountFormatted = widget.amount.toStringAsFixed(2);
    final shortOrderId = widget.orderId.length > 6
        ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase()
        : widget.orderId.toUpperCase();

    // Consume Riverpod State Controller
    final paymentState = ref.watch(orderPaymentControllerProvider(widget.shopId));
    final fetchedDetails = paymentState.details;

    final upiId = fetchedDetails?.upiId ?? widget.initialUpiId;
    final upiId2 = fetchedDetails?.upiId2 ?? widget.initialUpiId2;
    final logoUrl = fetchedDetails?.logoUrl ?? widget.logoUrl;
    final paymentNotes = fetchedDetails?.paymentNotes ?? widget.initialNotes;

    final qrCodes = (fetchedDetails?.qrCodes.isNotEmpty ?? false)
        ? fetchedDetails!.qrCodes
        : (widget.initialQrCodes ?? []);

    final qr1Url = fetchedDetails?.qr1Url ??
        (qrCodes.isNotEmpty ? qrCodes[0] : null);
    final qr2Url = fetchedDetails?.qr2Url ??
        (qrCodes.length > 1 ? qrCodes[1] : null);

    final primaryQr = (qr1Url != null && qr1Url.trim().isNotEmpty)
        ? qr1Url
        : (qrCodes.isNotEmpty ? qrCodes[0] : '');

    final secondaryQr = (qr2Url != null && qr2Url.trim().isNotEmpty)
        ? qr2Url
        : (qrCodes.length > 1 ? qrCodes[1] : primaryQr);

    final isSingleQr = primaryQr == secondaryQr || secondaryQr.isEmpty;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order Payment',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Order #$shortOrderId • ${widget.shopName}',
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
        elevation: 0,
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            tooltip: 'Share QR',
            onPressed: _shareQr,
          ),
          IconButton(
            icon: const Icon(Icons.download_outlined),
            tooltip: 'Download QR',
            onPressed: _downloadQr,
          ),
        ],
      ),
      body: paymentState.isLoading && fetchedDetails == null
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  children: [
                    // Main Screenshot container wrapping Header and Body
                    Screenshot(
                      controller: _screenshotController,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 24,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.grey.shade200),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 16,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // 1. Header Widget
                            PaymentHeaderWidget(
                              shopId: widget.shopId,
                              shopName: widget.shopName,
                              logoUrl: logoUrl,
                              shortOrderId: shortOrderId,
                              amountFormatted: amountFormatted,
                            ),
                            const SizedBox(height: 18),
                            // 2. Body Widget
                            PaymentBodyWidget(
                              primaryQr: primaryQr,
                              secondaryQr: secondaryQr,
                              isSingleQr: isSingleQr,
                              upiId: upiId,
                              shopName: widget.shopName,
                              amountFormatted: amountFormatted,
                              shortOrderId: shortOrderId,
                              flipAnimation: _flipAnimation,
                              onToggleFlip: _toggleFlip,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // 3. Footer Widget
                    PaymentFooterWidget(
                      upiId: upiId,
                      upiId2: upiId2,
                      paymentNotes: paymentNotes,
                      onLaunchUpi: _launchUpiPay,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Convenience alias for ShopPaymentQrModal
typedef ShopPaymentQrModal = PaymentModals;
