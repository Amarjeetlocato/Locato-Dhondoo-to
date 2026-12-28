import 'package:flutter/material.dart';

class BusinessInfoCard extends StatelessWidget {
  final Map<String, dynamic> dashboard;

  const BusinessInfoCard({
    super.key,
    required this.dashboard,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shopName = dashboard['shopName'] ?? dashboard['businessName'] ?? 'Business';
    final address = dashboard['address'] ?? '';
    final phone = dashboard['mobileNumber'] ?? dashboard['phone'] ?? '';

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(shopName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            if (address.isNotEmpty) ...[
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(child: Text(address, style: const TextStyle(fontSize: 13, color: Colors.grey))),
                ],
              ),
            ],
            if (phone.isNotEmpty) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.phone_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(phone, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
