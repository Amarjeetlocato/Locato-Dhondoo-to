import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PaymentBodyWidget extends StatelessWidget {
  final String? upiId;
  final String? upiId2;
  final String shopName;
  final String amountFormatted;
  final String shortOrderId;
  final Animation<double> flipAnimation;
  final VoidCallback onToggleFlip;

  const PaymentBodyWidget({
    super.key,
    this.upiId,
    this.upiId2,
    required this.shopName,
    required this.amountFormatted,
    required this.shortOrderId,
    required this.flipAnimation,
    required this.onToggleFlip,
  });

  String _upiUri(String cleanUpi) =>
      'upi://pay?pa=$cleanUpi&pn=${Uri.encodeComponent(shopName)}&am=$amountFormatted&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cleanUpi1 = upiId?.trim() ?? '';
    final cleanUpi2 = upiId2?.trim() ?? '';
    final hasUpi1 = cleanUpi1.isNotEmpty;
    final hasUpi2 = cleanUpi2.isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasUpi1 && hasUpi2)
          _build3DFlipUpiCard(primaryUpi: cleanUpi1, secondaryUpi: cleanUpi2)
        else if (hasUpi1 || hasUpi2)
          _buildQrView(hasUpi1 ? cleanUpi1 : cleanUpi2)
        else
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(Icons.qr_code_scanner_rounded,
                    size: 64, color: Colors.grey),
                const SizedBox(height: 12),
                Text(
                  l10n.noQrCodeOrUpiUploaded,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.verified_user_outlined,
                size: 16, color: Colors.green),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                l10n.scanAndPayWithUpiApps,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQrView(String cleanUpi) {
    return Stack(
      alignment: Alignment.center,
      children: [
        QrImageView(
          data: _upiUri(cleanUpi),
          version: QrVersions.auto,
          size: 240.0,
          gapless: false,
          errorCorrectionLevel: QrErrorCorrectLevel.H,
          embeddedImage: const AssetImage('assets/images/app_logo.png'),
          embeddedImageStyle: const QrEmbeddedImageStyle(
            size: Size(44, 44),
          ),
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 6,
                spreadRadius: 1,
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/app_logo.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }

  Widget _build3DFlipUpiCard({
    required String primaryUpi,
    required String secondaryUpi,
  }) {
    return GestureDetector(
      onTap: onToggleFlip,
      child: AnimatedBuilder(
        animation: flipAnimation,
        builder: (context, child) {
          final angle = flipAnimation.value * math.pi;
          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle);

          final showFront = flipAnimation.value < 0.5;

          return Transform(
            transform: transform,
            alignment: Alignment.center,
            child: showFront
                ? _buildQrSideCard(
                    cleanUpi: primaryUpi,
                    sideLabel: 'UPI QR 1 (Tap to Flip 🔄)',
                    badgeColor: Colors.blue,
                  )
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildQrSideCard(
                      cleanUpi: secondaryUpi,
                      sideLabel: 'UPI QR 2 (Tap to Flip 🔄)',
                      badgeColor: Colors.purple,
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildQrSideCard({
    required String cleanUpi,
    required String sideLabel,
    required Color badgeColor,
  }) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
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
          const SizedBox(height: 10),
          _buildQrView(cleanUpi),
        ],
      ),
    );
  }
}
