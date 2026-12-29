import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';

class BusinessActionsWidget extends StatelessWidget {
  final Map<String, dynamic> dashboard;

  const BusinessActionsWidget({
    super.key,
    required this.dashboard,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString() ?? '';
    final slug = dashboard['slug']?.toString() ?? shopId;

    return Column(
      children: [
        ProfileMenuItem(
          icon: Icons.qr_code_2_outlined,
          title: l10n.shopQrCode,
          onTap: () => context.push(
            '${AppRoutes.account}/${AppRoutes.profileQr}',
            extra: {
              'name': dashboard['businessName'] ?? dashboard['shopName'] ?? 'Shop',
              'shopId': shopId,
              'slug': slug,
              'logoUrl': dashboard['logoUrl'] ?? dashboard['customerLogo'] ?? dashboard['imageUrl'],
            },
          ),
        ),
        ProfileMenuItem(
          icon: Icons.card_membership_outlined,
          title: l10n.manageSubscriptionPlans,
          onTap: () => context.push(AppRoutes.subscriptionPlans, extra: dashboard),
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
      ],
    );
  }
}
