import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class BusinessStatusCard extends ConsumerWidget {
  final Map<String, dynamic> dashboard;

  const BusinessStatusCard({
    super.key,
    required this.dashboard,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isOpen = dashboard['isOpen'] == true || (dashboard['businessStatus'] ?? dashboard['status']) == 'OPEN';
    final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
      ),
      child: SwitchListTile(
        title: const Text('Store Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(isOpen ? 'Currently Open & Accepting Orders' : 'Currently Closed', style: const TextStyle(fontSize: 12)),
        value: isOpen,
        activeColor: Colors.green,
        onChanged: shopId == null ? null : (val) {
          final newStatus = val ? 'OPEN' : 'CLOSED';
          ref.read(shopManagementControllerProvider.notifier).updateShopStatus(shopId, newStatus);
        },
      ),
    );
  }
}
