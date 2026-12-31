import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Business Action Items with Interactive Delete Shop Confirmation
class BusinessActionsWidget extends ConsumerWidget {
  final Map<String, dynamic> dashboard;

  const BusinessActionsWidget({
    super.key,
    required this.dashboard,
  });

  Future<void> _confirmAndDeleteShop(
    BuildContext context,
    WidgetRef ref,
    String shopId,
    String shopName,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
            SizedBox(width: 8),
            Text(
              'Delete Shop?',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Are you sure you want to permanently delete "$shopName"?',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'This action cannot be undone. All your shop catalog products, services, reels, and storefront data will be permanently removed.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete Permanently'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      try {
        await ref
            .read(shopManagementControllerProvider.notifier)
            .deleteShop(shopId);

        ref.invalidate(shopkeeperDashboardControllerProvider);
        ref.invalidate(shopControllerProvider);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('🏪 Shop deleted successfully'),
              backgroundColor: Colors.green,
            ),
          );
          context.go(AppRoutes.account);
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete shop: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final shopId =
        (dashboard['shopId'] ?? dashboard['businessId'] ?? dashboard['id'])
                ?.toString() ??
            '';
    final shopName = (dashboard['businessName'] ??
            dashboard['shopName'] ??
            dashboard['name'] ??
            'Shop')
        .toString();
    final slug = dashboard['slug']?.toString() ?? shopId;

    return Column(
      children: [
        ProfileMenuItem(
          icon: Icons.qr_code_2_outlined,
          title: l10n.shopQrCode,
          onTap: () => context.push(
            '${AppRoutes.account}/${AppRoutes.profileQr}',
            extra: {
              'name': shopName,
              'shopId': shopId,
              'slug': slug,
              'logoUrl': dashboard['businessLogoUrl'] ?? dashboard['logoUrl'],
            },
          ),
        ),
        ProfileMenuItem(
          icon: Icons.card_membership_outlined,
          title: l10n.manageSubscriptionPlans,
          onTap: () =>
              context.push(AppRoutes.subscriptionPlans, extra: dashboard),
        ),
        ProfileMenuItem(
          icon: Icons.payments_outlined,
          title: l10n.paymentMethodsAndQr,
          onTap: () => context.push('/account/manage-payment-methods'),
        ),
        ProfileMenuItem(
          icon: Icons.share_outlined,
          title: l10n.socialLinksSettings,
          onTap: () => context.push('/account/manage-social-links'),
        ),
        const SizedBox(height: 8),

        // Interactive Red Delete Shop Action Button
        ProfileMenuItem(
          icon: Icons.delete_forever_outlined,
          title: 'Delete Shop Storefront',
          textColor: Colors.red,
          iconColor: Colors.red,
          onTap: () => _confirmAndDeleteShop(context, ref, shopId, shopName),
        ),
      ],
    );
  }
}
