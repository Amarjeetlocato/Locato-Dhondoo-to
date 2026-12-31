import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Enum specifying the identity mode for the form header
enum FormHeaderType {
  auto, // Automatically detects Shop vs Customer profile
  shop, // Displays Shop Logo & Shop Name
  customer, // Displays Customer Avatar & Customer Name / ID
}

/// A unified common header for creation forms (Shop, Product, Service, Reel).
/// Supports 2 display modes (Shop vs Customer) and features a right-aligned
/// Post button that validates criteria and triggers API submission.
class FormCommonHeader extends ConsumerWidget implements PreferredSizeWidget {
  final GlobalKey<FormState>? formKey;
  final bool Function()? onValidate;
  final Future<void> Function()? onPost;
  final bool isPosting;
  final String postButtonText;
  final FormHeaderType headerType;
  final String? customTitle;
  final String? customSubtitle;
  final String? customLogoUrl;
  final VoidCallback? onBackPressed;

  const FormCommonHeader({
    super.key,
    this.formKey,
    this.onValidate,
    this.onPost,
    this.isPosting = false,
    this.postButtonText = 'Post',
    this.headerType = FormHeaderType.auto,
    this.customTitle,
    this.customSubtitle,
    this.customLogoUrl,
    this.onBackPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(68.0);

  Future<void> _handlePost(BuildContext context) async {
    FocusScope.of(context).unfocus();

    // 1. Run FormState validation if formKey is provided
    if (formKey != null && formKey!.currentState != null) {
      final isValid = formKey!.currentState!.validate();
      if (!isValid) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please fill all required fields correctly.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 2),
          ),
        );
        return;
      }
    }

    // 2. Run custom validation criteria if provided
    if (onValidate != null) {
      final customValid = onValidate!();
      if (!customValid) return;
    }

    // 3. Trigger API call / submission callback
    if (onPost != null) {
      await onPost!();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    // Watch Auth User & Shopkeeper Dashboard
    final authUser = ref.watch(authControllerProvider).value;
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;

    final hasShop = dashboard != null &&
        ((dashboard['shopId'] ?? dashboard['businessId'] ?? dashboard['id'])
                ?.toString()
                .isNotEmpty ??
            false);

    final isCustomerMode = headerType == FormHeaderType.customer ||
        (headerType == FormHeaderType.auto && !hasShop);

    // Identity details
    final String avatarUrl = customLogoUrl ??
        (isCustomerMode
            ? null
            : (dashboard?['logoUrl'] ?? dashboard?['bannerUrl'])) ??
        '';

    final String title = customTitle ??
        (isCustomerMode
            ? (authUser?.fullName.isNotEmpty == true
                ? authUser!.fullName
                : 'Customer Account')
            : (dashboard?['name'] ?? dashboard?['businessName'] ?? 'My Shop'));

    final String? uid = authUser?.userId;
    final String subtitle = customSubtitle ??
        (isCustomerMode
            ? (uid != null && uid.isNotEmpty
                ? 'ID: ${uid.length > 8 ? uid.substring(0, 8) : uid}'
                : 'Customer Post')
            : (dashboard?['businessType']?.toString().toUpperCase() ??
                'Verified Merchant'));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: theme.dividerColor.withValues(alpha: 0.12),
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            // Optional Back Navigation Button
            if (onBackPressed != null || Navigator.canPop(context))
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: onBackPressed ?? () => Navigator.maybePop(context),
              ),
            if (onBackPressed != null || Navigator.canPop(context))
              const SizedBox(width: 12),

            // Left Side: Identity Avatar (Customer Logo vs Shop Logo)
            if (isCustomerMode)
              const CustomerAvatarWidget(
                radius: 20,
                showName: false,
                showBadge: true,
              )
            else
              BusinessAvatarWidget(
                logoUrl: avatarUrl,
                radius: 20,
                showName: false,
                showStatusRing: true,
              ),
            const SizedBox(width: 10),

            // Middle: Identity Name & Badge/Type
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        isCustomerMode
                            ? Icons.person_pin_rounded
                            : Icons.verified_rounded,
                        size: 15,
                        color: isCustomerMode ? Colors.blue : Colors.orange,
                      ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // Right Side: Post / Submit Button with Validation & API Trigger
            SizedBox(
              height: 36,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCustomerMode
                      ? Colors.blue.shade700
                      : Colors.orange.shade800,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: isPosting ? null : () => _handlePost(context),
                icon: isPosting
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.send_rounded, size: 15),
                label: Text(
                  isPosting ? 'Posting...' : postButtonText,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
