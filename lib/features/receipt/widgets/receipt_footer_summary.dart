import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class ReceiptFooterSummary extends StatelessWidget {
  final double subtotal;
  final double deliveryFee;
  final double grandTotal;
  final String statusLabel;
  final String fulfillmentLabel;
  final String numberInWords;
  final String extraNote;
  final String Function(double) formatNumber;

  const ReceiptFooterSummary({
    super.key,
    required this.subtotal,
    required this.deliveryFee,
    required this.grandTotal,
    required this.statusLabel,
    required this.fulfillmentLabel,
    required this.numberInWords,
    required this.extraNote,
    required this.formatNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Summary Block
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Colors.black12)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(context.l10n.subtotal.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600)),
                  Text('₹${formatNumber(subtotal)}',
                      style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                ],
              ),
              if (deliveryFee > 0) ...[
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(context.l10n.deliveryFee.toUpperCase(),
                        style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                            fontWeight: FontWeight.w600)),
                    Text('₹${formatNumber(deliveryFee)}',
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black)),
                  ],
                ),
              ],
            ],
          ),
        ),

        // Grand Total Row
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(context.l10n.grandTotal.toUpperCase(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14)),
              Text('₹${formatNumber(grandTotal)}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 20)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          alignment: Alignment.centerLeft,
          child: Text(
            numberInWords,
            style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
                fontStyle: FontStyle.italic),
          ),
        ),
        const SizedBox(height: 16),

        // Extra Info: Status, Fulfillment, Notes
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.statusLabel.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54)),
                Text(statusLabel,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(context.l10n.fulfillmentLabel.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54)),
                Text(fulfillmentLabel,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ],
            ),
          ],
        ),
        if (extraNote.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(context.l10n.notesLabel.toUpperCase(),
              style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54)),
          const SizedBox(height: 2),
          Text(extraNote,
              style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
        const SizedBox(height: 24),

        // Footer Branding
        const Center(
          child: Text(
            'Generated by Locato / Dhondoo To',
            style: TextStyle(
                fontSize: 10,
                color: Colors.black38,
                fontWeight: FontWeight.bold),
          ),
        ),
        const Center(
          child: Text(
            'Thank you for your business!',
            style: TextStyle(fontSize: 11, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
