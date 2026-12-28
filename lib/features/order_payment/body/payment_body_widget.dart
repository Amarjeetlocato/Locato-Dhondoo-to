import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:locato/core/widgets/common_network_image.dart';

class PaymentBodyWidget extends StatelessWidget {
  final String primaryQr;
  final String secondaryQr;
  final bool isSingleQr;
  final String? upiId;
  final String shopName;
  final String amountFormatted;
  final String shortOrderId;
  final Animation<double> flipAnimation;
  final VoidCallback onToggleFlip;

  const PaymentBodyWidget({
    super.key,
    required this.primaryQr,
    required this.secondaryQr,
    required this.isSingleQr,
    this.upiId,
    required this.shopName,
    required this.amountFormatted,
    required this.shortOrderId,
    required this.flipAnimation,
    required this.onToggleFlip,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (primaryQr.isNotEmpty)
          _build3DFlipScannerCard(
            frontUrl: primaryQr,
            backUrl: secondaryQr,
            isSingleQr: isSingleQr,
          )
        else if (upiId != null && upiId!.isNotEmpty)
          Stack(
            alignment: Alignment.center,
            children: [
              QrImageView(
                data:
                    'upi://pay?pa=$upiId&pn=${Uri.encodeComponent(shopName)}&am=$amountFormatted&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}',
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
          )
        else
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.qr_code_scanner_rounded, size: 64, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'No QR code uploaded by shop yet.\nPlease pay directly using UPI ID or in person.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),

        const SizedBox(height: 16),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.verified_user_outlined, size: 16, color: Colors.green),
            SizedBox(width: 6),
            Flexible(
              child: Text(
                'Scan & Pay with any UPI app (GPay, PhonePe, Paytm, BHIM)',
                style: TextStyle(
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

  Widget _build3DFlipScannerCard({
    required String frontUrl,
    required String backUrl,
    required bool isSingleQr,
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
                    url: frontUrl,
                    sideLabel: isSingleQr ? 'MAIN SCANNER QR' : 'SCANNER QR 1 (Tap to Flip 🔄)',
                    badgeColor: Colors.blue,
                  )
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildQrSideCard(
                      url: backUrl.isNotEmpty ? backUrl : frontUrl,
                      sideLabel: isSingleQr ? 'MAIN SCANNER QR' : 'SCANNER QR 2 (Tap to Flip 🔄)',
                      badgeColor: Colors.purple,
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
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(6),
                child: CommonNetworkImage(
                  imageUrl: url,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
