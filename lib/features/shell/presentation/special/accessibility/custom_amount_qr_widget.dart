import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/order_payment/helpers/launch_upi_pay.dart';
import 'package:locato/features/shell/presentation/special/qr/upi_qr_generator_widget.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'accessibility_menu.dart';

RadialActionSpec getCustomAmountQrActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  return RadialActionSpec(
    label: 'Amount QR',
    colors: const [Color(0xFF059669), Color(0xFF10B981)],
    iconBuilder: (_) => const Icon(
      Icons.qr_code_2_rounded,
      color: Colors.white,
      size: 24,
    ),
    onTap: () {
      onToggle();
      _showCustomAmountInputDialog(context, ref);
    },
  );
}

void _showCustomAmountInputDialog(BuildContext context, WidgetRef ref) {
  final amountCtrl = TextEditingController();
  final dashboard = ref.read(shopkeeperDashboardControllerProvider).value ?? {};
  final shopName = (dashboard['businessName'] ?? dashboard['shopName'] ?? 'Shop').toString();
  final upiId = (dashboard['upiId'] ?? dashboard['upi'] ?? '').toString();
  final upiId2 = (dashboard['upiId2'] ?? dashboard['upi2'] ?? '').toString();

  showDialog(
    context: context,
    builder: (dialogCtx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Row(
        children: [
          Icon(Icons.qr_code_2_rounded, color: Color(0xFF10B981)),
          SizedBox(width: 8),
          Text(
            'Generate Amount QR',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter custom payable amount (₹). Scanning this QR will auto-populate the exact amount in customer\'s UPI app.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Payable Amount (₹)',
                hintText: 'e.g. 250',
                prefixIcon: const Icon(Icons.currency_rupee, color: Color(0xFF10B981)),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogCtx),
          child: const Text('Cancel'),
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF10B981),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            final val = amountCtrl.text.trim();
            final double? amount = double.tryParse(val);
            if (amount == null || amount <= 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter a valid amount greater than 0')),
              );
              return;
            }

            Navigator.pop(dialogCtx);
            _showGeneratedQrModal(
              context,
              shopName: shopName,
              upiId: upiId,
              upiId2: upiId2,
              amountFormatted: amount.toStringAsFixed(2),
            );
          },
          icon: const Icon(Icons.qr_code_rounded, size: 18),
          label: const Text('Generate QR', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    ),
  );
}

void _showGeneratedQrModal(
  BuildContext context, {
  required String shopName,
  required String upiId,
  required String upiId2,
  required String amountFormatted,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shopName,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    'Custom Payment • ₹$amountFormatted',
                    style: const TextStyle(fontSize: 12, color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(ctx),
              ),
            ],
          ),
          const SizedBox(height: 16),

          UpiQrGeneratorWidget(
            upiId: upiId,
            upiId2: upiId2,
            shopName: shopName,
            amountFormatted: amountFormatted,
            shortOrderId: 'CUSTOM',
            onTestLaunchUpi: upiId.isNotEmpty
                ? () {
                    LaunchUpiPayHelper.launch(
                      context: context,
                      targetUpi: upiId,
                      shopName: shopName,
                      orderId: 'CUSTOM',
                      amount: double.tryParse(amountFormatted) ?? 0.0,
                    );
                  }
                : null,
          ),
          const SizedBox(height: 16),
        ],
      ),
    ),
  );
}
