import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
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
    final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString() ?? '';
    final slug = dashboard['slug']?.toString() ?? shopId;

    return Column(
      children: [
        ProfileMenuItem(
          icon: Icons.qr_code_2_outlined,
          title: 'Shop QR Code',
          onTap: () => context.pushNamed(
            'profile-qr',
            extra: {
              'name': dashboard['shopName'] ?? dashboard['businessName'] ?? 'Shop',
              'shopId': shopId,
              'slug': slug,
              'logoUrl': dashboard['logoUrl'] ?? dashboard['customerLogo'],
            },
          ),
        ),
        // Business Verification commented out temporarily as requested
        // ProfileMenuItem(
        //   icon: Icons.verified_user_outlined,
        //   title: 'Business Verification',
        //   onTap: () => context.push('/business-verification-info'),
        // ),
        ProfileMenuItem(
          icon: Icons.card_membership_outlined,
          title: 'Manage Subscription Plans',
          onTap: () => context.push(AppRoutes.subscriptionPlans, extra: dashboard),
        ),
        ProfileMenuItem(
          icon: Icons.payments_outlined,
          title: 'Payment Methods & QR',
          onTap: () => context.push('/account/manage-payment-methods'),
        ),
        ProfileMenuItem(
          icon: Icons.share_outlined,
          title: 'Social Links Settings',
          onTap: () => context.push('/account/manage-social-links'),
        ),
      ],
    );
  }
}
