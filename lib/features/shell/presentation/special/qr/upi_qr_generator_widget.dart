import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class UpiQrGeneratorWidget extends StatefulWidget {
  final String upiId;
  final String? upiId2;
  final String shopName;
  final String? amountFormatted;
  final String? shortOrderId;
  final VoidCallback? onTestLaunchUpi;

  const UpiQrGeneratorWidget({
    super.key,
    required this.upiId,
    this.upiId2,
    required this.shopName,
    this.amountFormatted,
    this.shortOrderId,
    this.onTestLaunchUpi,
  });

  @override
  State<UpiQrGeneratorWidget> createState() => _UpiQrGeneratorWidgetState();
}

class _UpiQrGeneratorWidgetState extends State<UpiQrGeneratorWidget>
    with SingleTickerProviderStateMixin {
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

  String _buildUpiPayload(String targetUpi) {
    final cleanUpi = targetUpi.trim();
    if (cleanUpi.isEmpty) return '';

    if (cleanUpi.toLowerCase().startsWith('upi://')) {
      var uriStr = cleanUpi;
      final amountStr = widget.amountFormatted?.trim() ?? '';
      if (amountStr.isNotEmpty &&
          !uriStr.contains('&am=') &&
          !uriStr.contains('?am=')) {
        uriStr += '${uriStr.contains('?') ? '&' : '?'}am=$amountStr&cu=INR';
      }
      return uriStr;
    }

    final amountStr = widget.amountFormatted?.trim() ?? '';
    final orderNote =
        (widget.shortOrderId != null && widget.shortOrderId!.trim().isNotEmpty)
            ? 'Order_${widget.shortOrderId!.trim()}'
            : 'Order Payment';
    final cleanShopName =
        widget.shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '').trim();

    final String amountParam =
        amountStr.isNotEmpty ? '&am=$amountStr&cu=INR' : '';
    return 'upi://pay?pa=$cleanUpi&pn=${Uri.encodeComponent(cleanShopName)}$amountParam&tn=${Uri.encodeComponent(orderNote)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryUpi = widget.upiId.trim();
    final secondaryUpi = widget.upiId2?.trim() ?? '';
    final hasSecondary = secondaryUpi.isNotEmpty && secondaryUpi != primaryUpi;

    if (primaryUpi.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.qr_code_2_rounded, size: 48, color: Colors.grey),
            const SizedBox(height: 8),
            Text(
              'Enter your UPI ID above to generate crisp QR code dynamically.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      );
    }

    final primaryPayload = _buildUpiPayload(primaryUpi);
    final secondaryPayload =
        hasSecondary ? _buildUpiPayload(secondaryUpi) : primaryPayload;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: hasSecondary ? _toggleFlip : null,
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
                    ? _buildQrCard(
                        payload: primaryPayload,
                        label: hasSecondary
                            ? 'PRIMARY UPI QR (Tap to Flip 🔄)'
                            : 'GENERATED SHOP UPI QR',
                        upiId: primaryUpi,
                        badgeColor: theme.colorScheme.primary,
                      )
                    : Transform(
                        transform: Matrix4.identity()..rotateY(math.pi),
                        alignment: Alignment.center,
                        child: _buildQrCard(
                          payload: secondaryPayload,
                          label: 'SECONDARY UPI QR (Tap to Flip 🔄)',
                          upiId: secondaryUpi,
                          badgeColor: Colors.purple,
                        ),
                      ),
              );
            },
          ),
        ),
        if (widget.onTestLaunchUpi != null) ...[
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: widget.onTestLaunchUpi,
            icon: const Icon(Icons.open_in_new, size: 16, color: Colors.green),
            label: const Text(
              'Test Payment App Launch (GPay / PhonePe)',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.green),
            ),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              side: const BorderSide(color: Colors.green),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildQrCard({
    required String payload,
    required String label,
    required String upiId,
    required Color badgeColor,
  }) {
    return Container(
      width: 270,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: badgeColor.withValues(alpha: 0.5), width: 1.8),
        boxShadow: [
          BoxShadow(
            color: badgeColor.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.qr_code_2_rounded, size: 14, color: badgeColor),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: badgeColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Stack(
            alignment: Alignment.center,
            children: [
              QrImageView(
                data: payload,
                version: QrVersions.auto,
                size: 200.0,
                backgroundColor: Colors.white,
                embeddedImage: const AssetImage('assets/images/app_logo.png'),
                embeddedImageStyle: const QrEmbeddedImageStyle(
                  size: Size(36, 36),
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset('assets/images/app_logo.png',
                      fit: BoxFit.cover),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            upiId,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
