import 'package:flutter/material.dart';

class PaymentFooterWidget extends StatelessWidget {
  final String? upiId;
  final String? upiId2;
  final String? paymentNotes;
  final Function(String) onLaunchUpi;

  const PaymentFooterWidget({
    super.key,
    this.upiId,
    this.upiId2,
    this.paymentNotes,
    required this.onLaunchUpi,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Bottom Main Action: UPI App Launchers
        if (upiId != null && upiId!.isNotEmpty) ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => onLaunchUpi(upiId!),
              icon: const Icon(Icons.flash_on_rounded, size: 20),
              label: const Text(
                'Pay via UPI App (GPay / PhonePe / Paytm)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.2,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF15803D), // emerald green
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 1,
              ),
            ),
          ),
          if (upiId2 != null && upiId2!.isNotEmpty) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => onLaunchUpi(upiId2!),
                icon: const Icon(
                  Icons.account_balance_wallet_rounded,
                  size: 18,
                  color: Colors.indigo,
                ),
                label: Text(
                  'Pay via Secondary UPI (${upiId2!})',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: Colors.indigo.shade300, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ] else if (upiId2 != null && upiId2!.isNotEmpty) ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => onLaunchUpi(upiId2!),
              icon: const Icon(Icons.flash_on_rounded, size: 20),
              label: const Text(
                'Pay via Secondary UPI',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF15803D),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 1,
              ),
            ),
          ),
        ],

        // Payment Notes / Instructions Card
        if (paymentNotes != null && paymentNotes!.isNotEmpty) ...[
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF), // soft blue background
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.notes_rounded,
                        color: Color(0xFF2563EB), size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Shop Payment Note',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  paymentNotes!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 24),
      ],
    );
  }
}
