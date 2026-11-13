import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/pages/manage_payment_methods_page.dart';
import 'package:locato/features/shop/presentation/pages/manage_social_links_page.dart';
import 'package:locato/features/shop/presentation/widgets/business_header.dart';

class ManageBusinessPage extends ConsumerStatefulWidget {
  const ManageBusinessPage({super.key});

  @override
  ConsumerState<ManageBusinessPage> createState() => _ManageBusinessPageState();
}

class _ManageBusinessPageState extends ConsumerState<ManageBusinessPage>
    with SingleTickerProviderStateMixin {
  bool _isLoading = false;
  bool _isSyncing = false;
  late AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    // ⚡ Eager network invalidation removed to avoid 6+ redundant API requests on page open.
    // Fresh data is fetched on explicit user Pull-to-Refresh or Sync Live Data button tap.
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _checkLiveVerificationStatusAndNavigate(
    BuildContext context,
    String businessId,
    String businessName,
  ) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text(
                  'Checking live verification status... 🔍',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    try {
      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value ?? {};
      final verifRepo = ref.read(verificationRepositoryProvider);
      final verif = await verifRepo.getVerification(businessId);

      if (context.mounted) {
        Navigator.pop(context);
      }

      final isVerifiedNow = dashboard['isVerified'] == true ||
          dashboard['verified'] == true ||
          (verif != null && verif.isApproved);

      final statusStr = (verif?.verificationStatus ?? dashboard['verificationStatus'] ?? '')
          .toString()
          .toUpperCase();

      final isPaymentDone = statusStr.isNotEmpty &&
          statusStr != 'NOT_STARTED' &&
          statusStr != 'VERIFICATION_STARTED' &&
          statusStr != 'PAYMENT_INITIATED';

      final hasDocsOrVideo = (verif != null &&
          ((verif.verificationVideoUrl != null && verif.verificationVideoUrl!.isNotEmpty) ||
           (verif.verificationStatus != 'NOT_STARTED')));

      if (!context.mounted) return;

      if (isVerifiedNow) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your business is officially VERIFIED! ✓'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        return;
      }

      if (isPaymentDone || hasDocsOrVideo) {
        context.pushNamed(
          AppRoutes.verificationDashboard,
          extra: {
            'businessId': businessId,
            'businessName': businessName,
          },
        );
      } else {
        context.pushNamed(
          AppRoutes.verifyBusiness,
          extra: {
            'businessId': businessId,
            'businessName': businessName,
            'dashboard': dashboard,
          },
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error checking live status: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _refreshAllData({bool showToast = true}) async {
    if (_isSyncing) return;
    setState(() => _isSyncing = true);
    _rotationController.repeat();

    try {
      debugPrint('🔄 [LIVE SYNC] Refreshing all business APIs and state via Gateway...');
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(customerProfileControllerProvider);

      final freshData = await ref.refresh(shopkeeperDashboardControllerProvider.future);
      final bId = (freshData['businessId'] ?? freshData['shopId'] ?? '').toString();
      if (bId.isNotEmpty) {
        ref.invalidate(verificationDashboardControllerProvider(bId));
      }

      await Future.delayed(const Duration(milliseconds: 300));

      if (mounted && showToast) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text('All business status and live data updated via Gateway! ✅'),
              ],
            ),
            backgroundColor: AppTheme.successColor,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      debugPrint('❌ [LIVE SYNC] Error refreshing data: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text('Gateway Sync Error: ${getDioError(e)}')),
              ],
            ),
            backgroundColor: AppTheme.errorColor,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } finally {
      _rotationController.stop();
      _rotationController.reset();
      if (mounted) setState(() => _isSyncing = false);
    }
  }

  Future<void> _updateBusinessField(String businessId, Map<String, dynamic> data) async {
    setState(() => _isLoading = true);
    try {
      await ref.read(shopRepositoryProvider).patchShop(businessId, data);
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(userChannelControllerProvider);
      ref.invalidate(userBusinessesProvider);
      ref.invalidate(shopControllerProvider);
      ref.invalidate(shopDetailControllerProvider(businessId));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Business settings updated successfully'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update business: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _updateStoreStatus(String businessId, String newStatus) async {
    setState(() => _isLoading = true);
    try {
      await ref.read(shopManagementControllerProvider.notifier).updateShopStatus(businessId, newStatus);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Store status updated to $newStatus')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update status: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _selectTime(BuildContext context, String businessId, String fieldName, String initialTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (picked != null) {
      final formattedTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      await _updateBusinessField(businessId, {fieldName: formattedTime});
    }
  }

  void _showChangeRequestBottomSheet(BuildContext context, String businessId, Map<String, dynamic> data) {
    final nameCtrl = TextEditingController(text: data['businessName'] ?? data['shopName'] ?? '');
    final phoneCtrl = TextEditingController(text: data['mobileNumber'] ?? data['phone'] ?? '');
    final addressCtrl = TextEditingController(text: data['address'] ?? '');
    final villageCtrl = TextEditingController(text: data['village'] ?? '');
    final districtCtrl = TextEditingController(text: data['district'] ?? '');
    final stateCtrl = TextEditingController(text: data['state'] ?? '');
    final pincodeCtrl = TextEditingController(text: data['pincode'] ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Submit Details Change Request',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: AppTheme.primaryColor, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Direct changes to business name, phone, address, or location require admin verification and approval.',
                          style: TextStyle(fontSize: 12, color: AppTheme.primaryColor),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Business Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(labelText: 'Mobile Number'),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: addressCtrl,
                  decoration: const InputDecoration(labelText: 'Address'),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: villageCtrl,
                        decoration: const InputDecoration(labelText: 'Village / City'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: districtCtrl,
                        decoration: const InputDecoration(labelText: 'District'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: stateCtrl,
                        decoration: const InputDecoration(labelText: 'State'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: pincodeCtrl,
                        decoration: const InputDecoration(labelText: 'Pincode'),
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(ctx);
                      Navigator.pop(ctx);
                      setState(() => _isLoading = true);
                      try {
                        final dio = ref.read(dioProvider);
                        await dio.post(
                          '/api/businesses/$businessId/change-request',
                          data: {
                            'businessName': nameCtrl.text.trim(),
                            'mobileNumber': phoneCtrl.text.trim(),
                            'address': addressCtrl.text.trim(),
                            'village': villageCtrl.text.trim(),
                            'district': districtCtrl.text.trim(),
                            'state': stateCtrl.text.trim(),
                            'pincode': pincodeCtrl.text.trim(),
                          },
                        );
                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text('Business change request submitted successfully and is pending approval!'),
                            backgroundColor: AppTheme.successColor,
                          ),
                        );
                      } catch (e) {
                        messenger.showSnackBar(
                          SnackBar(content: Text('Failed to submit change request: $e')),
                        );
                      } finally {
                        if (mounted) setState(() => _isLoading = false);
                      }
                    },
                    child: const Text('Submit Request for Approval'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dashboardAsync = ref.watch(shopkeeperDashboardControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Business'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Material(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: _isSyncing ? null : () => _refreshAllData(showToast: true),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RotationTransition(
                        turns: _rotationController,
                        child: const Icon(
                          Icons.sync_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _isSyncing ? 'Syncing...' : 'Sync Live Data',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: dashboardAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => RefreshIndicator(
          onRefresh: () => _refreshAllData(showToast: false),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Card(
                    color: Colors.red.shade50,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.red.shade200),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline_rounded, size: 56, color: AppTheme.errorColor),
                          const SizedBox(height: 16),
                          const Text(
                            'Gateway API Connection Error',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.errorColor),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            getDioError(err),
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 13, color: Colors.red.shade900),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry Connection'),
                            onPressed: () => ref.invalidate(shopkeeperDashboardControllerProvider),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        data: (data) {
          if (data.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => _refreshAllData(showToast: false),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.store_outlined, size: 64, color: AppTheme.textMutedColor),
                        const SizedBox(height: 16),
                        const Text(
                          'No business found',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text('Create or register your business to get started.'),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text('Create Business'),
                          onPressed: () => context.pushNamed(AppRoutes.createShop),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }

          final businessId = (data['businessId'] ?? data['shopId'] ?? '').toString();
          final businessName = (data['businessName'] ?? data['shopName'] ?? 'My Business').toString();
          String? firstNonEmpty(List<dynamic> candidates) {
            for (final item in candidates) {
              if (item != null) {
                final str = item.toString().trim();
                if (str.isNotEmpty && str != 'null') return str;
              }
            }
            return null;
          }

          final customerProfile = ref.watch(customerProfileControllerProvider).value;
          final logoUrl = firstNonEmpty([
            data['logoUrl'],
            data['customerLogo'],
            data['imageUrl'],
            customerProfile?.logoUrl,
          ]);

          final bannerUrl = firstNonEmpty([
            data['bannerUrl'],
            data['customerBanner'],
            customerProfile?.bannerUrl,
          ]);
          final slug = (data['slug'] ?? data['shopId'] ?? data['businessId'] ?? '').toString();
          final isVerified = data['isVerified'] == true || data['verified'] == true;
          final subscriptionActive = data['subscriptionActive'] == true;
          final statusStr = (data['businessStatus'] ?? 'OPEN').toString().toUpperCase();
          final acceptingOrders = data['acceptingOrders'] != false;
          final hideProductsWhenClosed = data['hideProductsWhenClosed'] == true;
          final autoMode = data['autoMode'] == true;
          final openingTime = (data['openingTime'] ?? '09:00').toString();
          final closingTime = (data['closingTime'] ?? '21:00').toString();
          final address = (data['address'] ?? 'No address set').toString();
          final phone = (data['mobileNumber'] ?? data['phone'] ?? 'No phone set').toString();

          return RefreshIndicator(
            onRefresh: () => _refreshAllData(showToast: false),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Reusable Business Header Widget
                BusinessHeader(
                  name: businessName,
                  logoUrl: logoUrl,
                  bannerUrl: bannerUrl,
                  slug: slug,
                  phone: phone,
                  address: address,
                  isVerified: isVerified,
                  shopId: businessId,
                  onQrTap: () => context.pushNamed(
                    'profile-qr',
                    extra: {
                      'name': businessName,
                      'shopId': businessId,
                      'slug': slug,
                      'logoUrl': logoUrl,
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Status Badges Row
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Verification Status Badge (Clickable)
                        Expanded(
                          child: InkWell(
                            onTap: () => _checkLiveVerificationStatusAndNavigate(context, businessId, businessName),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: isVerified
                                    ? AppTheme.successColor.withValues(alpha: 0.1)
                                    : AppTheme.warningColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isVerified ? Icons.verified : Icons.warning_amber_rounded,
                                    size: 16,
                                    color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      isVerified ? 'VERIFIED' : 'UNVERIFIED',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: isVerified ? AppTheme.successColor : AppTheme.warningColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Subscription Status Badge (Clickable)
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              if (!isVerified) {
                                final verifStatus = (data['verificationStatus'] ?? '').toString().toUpperCase();
                                final isPaymentCompleted = verifStatus.isNotEmpty &&
                                    verifStatus != 'NOT_STARTED' &&
                                    verifStatus != 'VERIFICATION_STARTED' &&
                                    verifStatus != 'PAYMENT_INITIATED';

                                if (!isPaymentCompleted) {
                                  context.pushNamed(
                                    AppRoutes.verifyBusiness,
                                    extra: {
                                      'businessId': businessId,
                                      'businessName': businessName,
                                      'dashboard': data,
                                    },
                                  );
                                } else {
                                  context.pushNamed(
                                    AppRoutes.verificationDashboard,
                                    extra: {
                                      'businessId': businessId,
                                      'businessName': businessName,
                                    },
                                  );
                                }
                              } else {
                                SubscriptionPlansModal.show(context, dashboard: data);
                              }
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: subscriptionActive
                                    ? AppTheme.primaryColor.withValues(alpha: 0.1)
                                    : AppTheme.errorColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: subscriptionActive ? AppTheme.primaryColor : AppTheme.errorColor,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    subscriptionActive ? Icons.stars : Icons.money_off,
                                    size: 16,
                                    color: subscriptionActive ? AppTheme.primaryColor : AppTheme.errorColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      subscriptionActive ? 'SUBSCRIPTION ACTIVE' : 'NO SUBSCRIPTION',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: subscriptionActive ? AppTheme.primaryColor : AppTheme.errorColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 2. Operational Quick Controls
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Store Operations',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          title: const Text('Store Open / Closed'),
                          subtitle: Text(statusStr == 'OPEN' ? 'Store is currently OPEN' : 'Store is currently CLOSED'),
                          value: statusStr == 'OPEN',
                          activeThumbColor: AppTheme.successColor,
                          onChanged: _isLoading
                              ? null
                              : (val) => _updateStoreStatus(businessId, val ? 'OPEN' : 'CLOSED'),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Accepting Orders'),
                          subtitle: Text(acceptingOrders ? 'Accepting customer orders' : 'Orders paused'),
                          value: acceptingOrders,
                          activeThumbColor: AppTheme.primaryColor,
                          onChanged: _isLoading
                              ? null
                              : (val) => _updateBusinessField(businessId, {'acceptingOrders': val}),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Hide Products When Closed'),
                          subtitle: const Text('Automatically hide products from public view when shop is closed'),
                          value: hideProductsWhenClosed,
                          activeThumbColor: AppTheme.primaryColor,
                          onChanged: _isLoading
                              ? null
                              : (val) => _updateBusinessField(businessId, {'hideProductsWhenClosed': val}),
                        ),
                        const Divider(height: 1),
                        SwitchListTile(
                          title: const Text('Auto Mode'),
                          subtitle: const Text('Automate opening and closing based on store schedule'),
                          value: autoMode,
                          activeThumbColor: AppTheme.primaryColor,
                          onChanged: _isLoading
                              ? null
                              : (val) => _updateBusinessField(businessId, {'autoMode': val}),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 3. Payment Methods Card
                Card(
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.qr_code_2_rounded, color: Colors.blue, size: 24),
                      ),
                      title: const Text(
                        'Manage Payment Methods & QR',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        (data['upiId'] ?? data['upi_id'] ?? '').toString().isNotEmpty
                            ? 'UPI ID: ${data['upiId'] ?? data['upi_id']}'
                            : 'Set up Shop UPI ID & Payment QR Codes',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        List<String> parseQr(dynamic raw) {
                          if (raw is List) {
                            return raw.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
                          } else if (raw is String && raw.trim().isNotEmpty) {
                            return raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
                          }
                          return const [];
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ManagePaymentMethodsPage(
                              businessId: businessId,
                              initialUpiId: (data['upiId'] ?? data['upi_id'] ?? '').toString(),
                              initialUpiId2: (data['upiId2'] ?? data['upi_id_2'] ?? '').toString(),
                              initialQrCodes: parseQr(data['paymentQrCodes'] ?? data['payment_qr_codes']),
                              initialNotes: (data['paymentNotes'] ?? data['payment_notes'] ?? '').toString(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 3b. Manage Social Media Links Card
                Card(
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.share_rounded, color: Colors.purple, size: 24),
                      ),
                      title: const Text(
                        'Manage Social Media & Links',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Set up YouTube, Instagram, Facebook, LinkedIn, Gmail & website links',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        List<Map<String, String>> parseSocials(dynamic raw) {
                          if (raw == null) return const [];
                          if (raw is String && raw.trim().isNotEmpty) {
                            try {
                              final decoded = jsonDecode(raw);
                              if (decoded is List) {
                                return parseSocials(decoded);
                              }
                            } catch (_) {}
                          }
                          if (raw is List) {
                            return raw.map((item) {
                              if (item is Map) {
                                return {
                                  'platform': (item['platform'] ?? item['type'] ?? 'website').toString(),
                                  'url': (item['url'] ?? item['link'] ?? '').toString(),
                                };
                              }
                              return <String, String>{};
                            }).where((map) => map['url'] != null && map['url']!.isNotEmpty).toList();
                          }
                          return const [];
                        }

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ManageSocialLinksPage(
                              businessId: businessId,
                              initialSocialLinks: parseSocials(data['socialLinks'] ?? data['social_links']),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 4. Store Timings Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Store Hours & Schedule',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.access_time),
                                label: Text('Opening: $openingTime'),
                                onPressed: _isLoading
                                    ? null
                                    : () => _selectTime(context, businessId, 'openingTime', openingTime),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.access_time_filled),
                                label: Text('Closing: $closingTime'),
                                onPressed: _isLoading
                                    ? null
                                    : () => _selectTime(context, businessId, 'closingTime', closingTime),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 5. Core Business Details & Change Request Action
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Business Details',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            TextButton.icon(
                              icon: const Icon(Icons.edit_document, size: 16),
                              label: const Text('Request Change'),
                              onPressed: () => _showChangeRequestBottomSheet(context, businessId, data),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Material(
                          color: Colors.transparent,
                          child: ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.phone, color: AppTheme.primaryColor),
                            title: const Text('Mobile Number'),
                            subtitle: Text(phone),
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          child: ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.location_on, color: AppTheme.primaryColor),
                            title: const Text('Address'),
                            subtitle: Text(address),
                          ),
                        ),
                        if (data['district'] != null || data['state'] != null)
                          Material(
                            color: Colors.transparent,
                            child: ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.map, color: AppTheme.primaryColor),
                              title: const Text('Region / State'),
                              subtitle: Text('${data['district'] ?? ''}, ${data['state'] ?? ''} ${data['pincode'] ?? ''}'),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    ),
    );
  }
}
