import 'package:flutter/material.dart';

class ReceiptCustomerInfo extends StatelessWidget {
  final String shortOrderId;
  final String formattedDate;
  final String customerName;
  final String customerPhone;
  final String customerAddress;

  const ReceiptCustomerInfo({
    super.key,
    required this.shortOrderId,
    required this.formattedDate,
    required this.customerName,
    required this.customerPhone,
    required this.customerAddress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('RECEIPT NO:',
                    style: TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold)),
                Text('#$shortOrderId',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('DATE & TIME:',
                    style: TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                        fontWeight: FontWeight.bold)),
                Text(formattedDate,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Customer Info Card (Grey background)
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('BILLED TO',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      color: Colors.black54)),
              const SizedBox(height: 6),
              if (customerName.isNotEmpty)
                Text(customerName,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              if (customerPhone.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text('Ph: $customerPhone',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87)),
              ],
              if (customerAddress.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(customerAddress,
                    style: const TextStyle(
                        fontSize: 12,
                        height: 1.3,
                        color: Colors.black87)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
