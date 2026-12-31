import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';

/// Receipt Header Component: Renders Shop Logo Avatar, Name, Address & QR
class ReceiptShopInfo extends StatelessWidget {
  final String shopLogo;
  final String shopId;
  final String shopName;
  final String shopAddress;
  final String shopPhone;
  final String qrData;
  final String cleanSlug;

  const ReceiptShopInfo({
    super.key,
    required this.shopLogo,
    required this.shopId,
    required this.shopName,
    required this.shopAddress,
    required this.shopPhone,
    required this.qrData,
    required this.cleanSlug,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Shop Logo Avatar & Address Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  BusinessAvatarWidget(
                    shopId: shopId,
                    shopName: shopName,
                    logoUrl: shopLogo.isNotEmpty ? shopLogo : null,
                    radius: 22,
                    showName: false,
                    showStatusRing: true,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shopName.isNotEmpty ? shopName : 'BUSINESS RECEIPT',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.2,
                            color: Colors.black,
                          ),
                        ),
                        if (cleanSlug.isNotEmpty)
                          Text(
                            '@$cleanSlug',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.black54,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              if (shopAddress.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  shopAddress,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black87,
                    height: 1.2,
                  ),
                ),
              ],
              if (shopPhone.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  'Ph: $shopPhone',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ],
          ),
        ),

        // QR Code Widget (Top right of receipt)
        if (qrData.isNotEmpty) ...[
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: QrImageView(
              data: qrData,
              version: QrVersions.auto,
              size: 64.0,
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ],
    );
  }
}
