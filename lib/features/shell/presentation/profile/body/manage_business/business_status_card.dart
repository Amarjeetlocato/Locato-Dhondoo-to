import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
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
    final l10n = context.l10n;
    final isOpen = dashboard['isOpen'] == true ||
        (dashboard['businessStatus'] ?? dashboard['status']) == 'OPEN';
    final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString();

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
      ),
      child: SwitchListTile(
        title: Text(l10n.storeStatus,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(
            isOpen ? l10n.currentlyOpenAcceptingOrders : l10n.currentlyClosed,
            style: const TextStyle(fontSize: 12)),
        value: isOpen,
        activeColor: Colors.green,
        onChanged: shopId == null
            ? null
            : (val) {
                final newStatus = val ? 'OPEN' : 'CLOSED';
                ref
                    .read(shopManagementControllerProvider.notifier)
                    .updateShopStatus(shopId, newStatus);
              },
      ),
    );
  }
}
