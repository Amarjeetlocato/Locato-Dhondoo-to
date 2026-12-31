import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/l10n/app_localizations.dart';

class BusinessManagementBottomSheet extends ConsumerStatefulWidget {
  final Map<String, dynamic> dashboard;

  const BusinessManagementBottomSheet({
    super.key,
    required this.dashboard,
  });

  static void show(BuildContext context, Map<String, dynamic> dashboard) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BusinessManagementBottomSheet(dashboard: dashboard),
    );
  }

  @override
  ConsumerState<BusinessManagementBottomSheet> createState() =>
      _BusinessManagementBottomSheetState();
}

class _BusinessManagementBottomSheetState
    extends ConsumerState<BusinessManagementBottomSheet> {
  bool _isAccountExpanded = true;

  String get _businessId =>
      (widget.dashboard['businessId'] ?? widget.dashboard['shopId'] ?? '')
          .toString();

  String get _businessName => (widget.dashboard['businessName'] ??
          widget.dashboard['shopName'] ??
          'Your Business')
      .toString();

  void _openVerificationDashboard() {
    final isVerified = widget.dashboard['isVerified'] == true ||
        widget.dashboard['verified'] == true ||
        widget.dashboard['verificationStatus']?.toString().toUpperCase() ==
            'VERIFICATION_APPROVED' ||
        widget.dashboard['verificationStatus']?.toString().toUpperCase() ==
            'APPROVED';

    final statusStr =
        (widget.dashboard['verificationStatus'] ?? '').toString().toUpperCase();
    final isPaymentDone = statusStr.isNotEmpty &&
        statusStr != 'NOT_STARTED' &&
        statusStr != 'VERIFICATION_STARTED' &&
        statusStr != 'PAYMENT_INITIATED';

    Navigator.pop(context);
    if (isVerified || isPaymentDone) {
      context.pushNamed(
        AppRoutes.verificationDashboard,
        extra: {
          'businessId': _businessId,
          'businessName': _businessName,
        },
      );
    } else {
      context.pushNamed(
        AppRoutes.verifyBusiness,
        extra: {
          'businessId': _businessId,
          'businessName': _businessName,
          'dashboard': widget.dashboard,
        },
      );
    }
  }

  Future<void> _confirmAndDeleteShop() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(context.l10n.deleteShop,
            style: const TextStyle(
                color: Colors.red, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to permanently delete "$_businessName"? '
          'All products, services, and reels under this shop will also be removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    try {
      await ref
          .read(shopManagementControllerProvider.notifier)
          .deleteShop(_businessId);
      final state = ref.read(shopManagementControllerProvider);
      if (state.hasError) throw state.error!;
      if (mounted) {
        Navigator.pop(context);
        ModularLogic.showCustomSnackBar(
          context: context,
          message: 'Shop deleted successfully',
          icon: Icons.check_circle_outline,
          iconColor: Colors.greenAccent,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete shop: $e')),
        );
      }
    }
  }

  void _showSwitchBusinessDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Consumer(
          builder: (context, ref, _) {
            final theme = Theme.of(context);
            final isDark = theme.brightness == Brightness.dark;
            final userBusinessesAsync = ref.watch(userBusinessesProvider);
            final activeId =
                ref.watch(selectedBusinessIdProvider) ?? _businessId;

            return Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border.all(color: Colors.black12, width: 1.5),
              ),
              padding: const EdgeInsets.all(20),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Switch Business Account',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_business_outlined,
                              color: Colors.blue),
                          tooltip: 'Add Business',
                          onPressed: () {
                            Navigator.pop(sheetContext);
                            Navigator.pop(context);
                            context.push(
                                '${AppRoutes.account}/${AppRoutes.createShop}');
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    userBusinessesAsync.when(
                      data: (businesses) {
                        if (businesses.isEmpty) {
                          return ListTile(
                            leading:
                                const Icon(Icons.store, color: Colors.blue),
                            title: Text(_businessName,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            trailing: const Icon(Icons.check_circle,
                                color: Colors.green),
                          );
                        }
                        return ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: businesses.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final b = businesses[index];
                            final id = (b['businessId'] ?? b['shopId'] ?? '')
                                .toString();
                            final name = (b['businessName'] ??
                                    b['shopName'] ??
                                    'Business')
                                .toString();
                            final address = (b['address'] ?? '').toString();
                            final isSelected = (id == activeId);

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundColor:
                                    isSelected ? Colors.blue : Colors.grey[200],
                                child: Icon(Icons.store,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black54),
                              ),
                              title: Text(name,
                                  style: TextStyle(
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal)),
                              subtitle: address.isNotEmpty
                                  ? Text(address,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 11))
                                  : null,
                              trailing: isSelected
                                  ? const Icon(Icons.check_circle,
                                      color: Colors.green)
                                  : null,
                              onTap: () {
                                ref
                                    .read(selectedBusinessIdProvider.notifier)
                                    .select(id);
                                ref.invalidate(
                                    shopkeeperDashboardControllerProvider);
                                Navigator.pop(sheetContext);
                                Navigator.pop(context);
                                ModularLogic.showCustomSnackBar(
                                  context: context,
                                  message: 'Switched active business to $name',
                                  icon: Icons.check_circle_outline,
                                  iconColor: Colors.greenAccent,
                                );
                              },
                            );
                          },
                        );
                      },
                      loading: () => const Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (err, _) => Padding(
                        padding: const EdgeInsets.all(16.0),
                        child:
                            Text(context.l10n.errorWithColon(err.toString())),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        Navigator.pop(context);
                        context.push(
                            '${AppRoutes.account}/${AppRoutes.createShop}');
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Another Business',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showSubscriptionDialog() {
    Navigator.pop(context);
    SubscriptionPlansModal.show(context, dashboard: widget.dashboard);
  }

  void _showDocumentsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.folder_shared_outlined, color: Colors.blue),
            SizedBox(width: 8),
            Text('Business Documents',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              dense: true,
              leading: const Icon(Icons.verified, color: Colors.green),
              title: Text(_businessName,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(context.l10n.idLabelPrefix(_businessId)),
            ),
            const Divider(),
            ListTile(
              dense: true,
              leading:
                  const Icon(Icons.check_circle, color: Colors.green, size: 18),
              title: Text(context.l10n.businessDocsSubtitle),
              subtitle: Text(context.l10n.verifiedOnPlatform),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.close),
          ),
        ],
      ),
    );
  }

  void _showPrivacyPolicy() {
    Navigator.pop(context);
    context.push(AppRoutes.privacy);
  }

  void _showTermsAndConditions() {
    Navigator.pop(context);
    context.push(AppRoutes.terms);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: Colors.black12, width: 1.5),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle Bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Top Header: [Business Name / Switch Drag] [?]
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _showSwitchBusinessDialog,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              _businessName,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                                color: theme.colorScheme.onSurface,
                                letterSpacing: 0.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.unfold_more,
                              size: 20, color: Colors.blue),
                        ],
                      ),
                    ),
                  ),
                ),
                PageGuideIconButton(
                  youtubeUrl: EnvironmentConfig.youtubeMyShopGuide,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 1. MANAGE YOUR ACCOUNT (with Update Info & Delete Acc)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black, width: 2),
                color: isDark ? Colors.grey[900] : Colors.grey[50],
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: () => setState(
                        () => _isAccountExpanded = !_isAccountExpanded),
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          const Icon(Icons.manage_accounts_outlined, size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'manage your account',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          Icon(
                            _isAccountExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_isAccountExpanded)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(height: 1),
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              context.push(
                                '${AppRoutes.account}/${AppRoutes.createShop}',
                                extra: widget.dashboard,
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  const Icon(Icons.edit_note,
                                      size: 18, color: Colors.blue),
                                  const SizedBox(width: 8),
                                  Text(
                                    'update info',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: _confirmAndDeleteShop,
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  Icon(Icons.delete_outline,
                                      size: 18, color: Colors.red),
                                  SizedBox(width: 8),
                                  Text(
                                    'delete shop',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 2. VERIFY YOUR BUSINESS
            _buildOptionCard(
              context: context,
              icon: Icons.verified_outlined,
              label: 'verify your business',
              onTap: _openVerificationDashboard,
            ),
            const SizedBox(height: 12),

            // 3. VIEW SUBSCRIPTION
            _buildOptionCard(
              context: context,
              icon: Icons.card_membership_outlined,
              label: 'view subscription',
              onTap: _showSubscriptionDialog,
            ),
            const SizedBox(height: 12),

            // 4. VIEW YOUR DOCUMENT
            _buildOptionCard(
              context: context,
              icon: Icons.description_outlined,
              label: 'view your document',
              onTap: _showDocumentsDialog,
            ),
            const SizedBox(height: 16),

            // 5. BOTTOM ROW: PRIVACY POLICY & TERMS AND CONDITIONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _showPrivacyPolicy,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Colors.black, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.privacyPolicy.toLowerCase(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _showTermsAndConditions,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: Colors.black, width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!
                          .termsOfService
                          .toLowerCase(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isLoading = false,
    bool isLocked = false,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: isLocked ? Colors.grey : Colors.black, width: 2),
        color: isLocked
            ? (isDark ? Colors.grey[850] : Colors.grey[200])
            : (isDark ? Colors.grey[900] : Colors.grey[50]),
      ),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 22, color: isLocked ? Colors.grey : null),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: isLocked
                        ? Colors.grey[600]
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),
              if (isLoading)
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else if (isLocked)
                const Icon(Icons.lock_outline, size: 18, color: Colors.grey)
              else
                const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),
        ),
      ),
    );
  }
}
