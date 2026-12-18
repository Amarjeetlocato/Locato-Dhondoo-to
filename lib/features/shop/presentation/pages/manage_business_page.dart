import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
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

  Future<void> _navigateToVerification(
    BuildContext context,
    String businessId,
    String businessName,
    Map<String, dynamic> data,
    BusinessVerification? verifState,
  ) async {
    // ⚡ Parallel fetch from backend for latest verification record, access state, & history
    final results = await Future.wait([
      ref.read(verificationRepositoryProvider).getVerification(businessId),
      ref.read(verificationRepositoryProvider).getBusinessAccessState(businessId),
      ref.read(verificationRepositoryProvider).getVerificationHistory(businessId),
    ]);

    final liveVerif = results[0] as BusinessVerification?;
    final accessState = results[1] as Map<String, dynamic>?;
    final history = results[2] as List<BusinessVerification>?;

    final statusStr = (liveVerif?.verificationStatus ??
            accessState?['verificationStatus'] ??
            verifState?.verificationStatus ??
            data['verificationStatus'] ??
            data['verification_status'] ??
            '').toString().toUpperCase();

    final historyHasApproved = history != null &&
        history.any((h) =>
            h.verificationStatus.toUpperCase() == 'VERIFICATION_APPROVED' ||
            h.verificationStatus.toUpperCase() == 'APPROVED' ||
            (h.reviewerComment?.contains('Verified') ?? false));

    final isVerified = historyHasApproved ||
        (liveVerif != null && liveVerif.isApproved) ||
        (verifState != null && verifState.isApproved) ||
        accessState?['verified'] == true ||
        data['isVerified'] == true ||
        data['verified'] == true ||
        statusStr == 'VERIFICATION_APPROVED' ||
        statusStr == 'APPROVED' ||
        statusStr == 'VERIFIED';

    final isUnderReview = (liveVerif?.isUnderReview ?? false) ||
        (verifState?.isUnderReview ?? false) ||
        statusStr == 'VIDEO_ADMIN_UNDER_REVIEW' ||
        statusStr == 'ADMIN_UNDER_REVIEW' ||
        statusStr == 'UNDER_REVIEW' ||
        statusStr == 'PENDING';

    final isVideoRequired = (liveVerif?.canSubmitVideo ?? false) ||
        (verifState?.canSubmitVideo ?? false) ||
        accessState?['paymentCompleted'] == true ||
        statusStr == 'PAYMENT_COMPLETED' ||
        statusStr == 'VIDEO_UPLOAD_REQUIRED' ||
        statusStr == 'REUPLOAD_REQUIRED';

    if (!mounted) return;

    if (isVerified) {
      // Step 4: Approved Verification History & Official Certificate
      context.pushNamed(
        'verification-history',
        extra: {
          'businessId': businessId,
          'businessName': businessName,
          'dashboard': data,
          'history': history,
        },
      );
      return;
    }

    if (isUnderReview) {
      // Step 3: Live Application Steps & Tracker (NO re-payment)
      context.pushNamed(
        'application-steps',
        extra: {
          'businessId': businessId,
          'businessName': businessName,
          'dashboard': data,
          'history': history,
        },
      );
      return;
    }

    if (isVideoRequired) {
      // Step 2: 360° Video Upload (NO re-payment)
      context.pushNamed(
        'verification-video-upload',
        extra: {
          'businessId': businessId,
          'businessName': businessName,
          'dashboard': data,
        },
      );
      return;
    }

    // Step 1: Original Registration & Checkout (₹149 Plan, Combo, Guidelines & Promise)
    context.pushNamed(
      AppRoutes.verifyBusiness,
      extra: {
        'businessId': businessId,
        'businessName': businessName,
        'dashboard': data,
      },
    );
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

  Future<void> _confirmAndDeleteBusiness(String businessId, String businessName) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Shop', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to permanently delete "$businessName"? '
          'All products, services, and reels under this shop will also be deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() => _isLoading = true);
    try {
      await ref.read(shopManagementControllerProvider.notifier).deleteShop(businessId);
      final state = ref.read(shopManagementControllerProvider);
      if (state.hasError) throw state.error!;
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Shop deleted successfully'),
            backgroundColor: AppTheme.successColor,
          ),
        );
        context.go(AppRoutes.account);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete shop: $e')),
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

  void _showDailyStatusModal(BuildContext context, String businessId, String currentStatus) {
    final statusCtrl = TextEditingController(text: currentStatus);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20, right: 20, top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.bolt, color: Colors.orange, size: 24),
                const SizedBox(width: 8),
                const Text('Daily Status / Location Update', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
              ],
            ),
            const Text(
              'Share a daily morning offer or location update for nearby customers. '
              'An animated breathing status ring will appear around your shop logo to draw attention!',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: statusCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'e.g. Fresh Samosas available at Sector 62 Gate 2!',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                if (currentStatus.isNotEmpty)
                  OutlinedButton(
                    onPressed: () async {
                      Navigator.pop(ctx);
                      await _updateBusinessField(businessId, {'dailyStatus': ''});
                    },
                    child: const Text('Clear Status', style: TextStyle(color: Colors.red)),
                  ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () async {
                    final text = statusCtrl.text.trim();
                    Navigator.pop(ctx);
                    await _updateBusinessField(businessId, {'dailyStatus': text});
                  },
                  child: const Text('Publish Daily Status'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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
                            label: Text(context.l10n.retryConnection),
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
          final cachedShop = ref.watch(resolvedShopProfileProvider(businessId)).value;
          final logoUrl = firstNonEmpty([
            data['logoUrl'],
            data['customerLogo'],
            data['imageUrl'],
            data['logo_url'],
            customerProfile?.logoUrl,
            cachedShop?['logoUrl'],
          ]);

          final bannerUrl = firstNonEmpty([
            data['bannerUrl'],
            data['customerBanner'],
            data['banner_url'],
            data['shopBanner'],
            cachedShop?['bannerUrl'],
          ]);
          final slug = (data['slug'] ?? data['shopId'] ?? data['businessId'] ?? '').toString();
          
          final verifState = ref.watch(verificationDashboardControllerProvider(businessId)).verification;
          final verifStatusStr = (verifState?.verificationStatus ??
                  data['verificationStatus'] ??
                  data['verification_status'] ??
                  '').toString().toUpperCase();

          final isVerified = (verifState != null && verifState.isApproved) ||
              data['isVerified'] == true ||
              data['verified'] == true ||
              verifStatusStr == 'VERIFICATION_APPROVED' ||
              verifStatusStr == 'APPROVED' ||
              verifStatusStr == 'VERIFIED';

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
                  dailyStatus: (data['dailyStatus'] ?? data['statusText'] ?? data['dailyStatusText'] ?? '').toString(),
                  onAddStatusTap: null,
                  onQrTap: () => context.pushNamed(
                    'profile-qr',
                    extra: {
                      'name': businessName,
                      'shopId': businessId,
                      'slug': slug,
                      'logoUrl': logoUrl,
                    },
                  ),
                  onLogoTap: () => context.pushNamed(
                    AppRoutes.createShop,
                    extra: data,
                  ),
                  onBannerTap: () => context.pushNamed(
                    AppRoutes.createShop,
                    extra: data,
                  ),
                ),

                const SizedBox(height: 16),

                // Status Badges Row (Verification & Subscription)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Verification Status Badge
                        Expanded(
                          child: InkWell(
                            onTap: () => _navigateToVerification(context, businessId, businessName, data, verifState),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: isVerified
                                    ? Colors.green.withValues(alpha: 0.12)
                                    : Colors.amber.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isVerified ? Colors.green.shade600 : Colors.amber.shade700,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isVerified ? Icons.verified : Icons.verified_user_outlined,
                                    size: 16,
                                    color: isVerified ? Colors.green.shade700 : Colors.amber.shade900,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      isVerified ? 'VERIFIED' : 'VERIFY BUSINESS',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: isVerified ? Colors.green.shade800 : Colors.amber.shade900,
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
                        // Subscription Status Badge
                        Expanded(
                          child: InkWell(
                            onTap: () => SubscriptionPlansModal.show(context, dashboard: data),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: subscriptionActive
                                    ? Colors.green.withValues(alpha: 0.12)
                                    : Colors.blue.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: subscriptionActive ? Colors.green.shade600 : Colors.blue.shade600,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    subscriptionActive ? Icons.workspace_premium : Icons.card_membership_outlined,
                                    size: 16,
                                    color: subscriptionActive ? Colors.green.shade700 : Colors.blue.shade700,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      subscriptionActive ? 'SUBSCRIPTION ACTIVE' : 'SUBSCRIPTION',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: subscriptionActive ? Colors.green.shade800 : Colors.blue.shade800,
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
                          title: Text(context.l10n.storeOpenClosed),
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
                          title: Text(context.l10n.hideProductsWhenClosed),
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
                          subtitle: Text(context.l10n.autoModeDesc),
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
                      onTap: () async {
                        List<String> parseQr(dynamic raw) {
                          if (raw is List) {
                            return raw.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
                          } else if (raw is String && raw.trim().isNotEmpty) {
                            return raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
                          }
                          return const [];
                        }

                        List<String> resolvedQrs = [];
                        final qr1 = (data['paymentQrCode1Url'] ?? data['payment_qr_code1_url'] ?? '').toString().trim();
                        final qr2 = (data['paymentQrCode2Url'] ?? data['payment_qr_code2_url'] ?? '').toString().trim();
                        if (qr1.isNotEmpty && qr1 != 'null') resolvedQrs.add(qr1);
                        if (qr2.isNotEmpty && qr2 != 'null') resolvedQrs.add(qr2);
                        if (resolvedQrs.isEmpty) {
                          resolvedQrs = parseQr(data['paymentQrCodes'] ?? data['payment_qr_codes']);
                        }

                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ManagePaymentMethodsPage(
                              businessId: businessId,
                              initialUpiId: (data['upiId'] ?? data['upi_id'] ?? '').toString(),
                              initialUpiId2: (data['upiId2'] ?? data['upi_id_2'] ?? '').toString(),
                              initialQrCodes: resolvedQrs,
                              initialNotes: (data['paymentNotes'] ?? data['payment_notes'] ?? '').toString(),
                            ),
                          ),
                        );
                        if (context.mounted) {
                          ref.invalidate(shopkeeperDashboardControllerProvider);
                        }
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
                                label: Text(context.l10n.openingTimeLabel(openingTime)),
                                onPressed: _isLoading
                                    ? null
                                    : () => _selectTime(context, businessId, 'openingTime', openingTime),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.access_time_filled),
                                label: Text(context.l10n.closingTimeLabel(closingTime)),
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
                              label: Text(context.l10n.requestChange),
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
                              title: Text(context.l10n.regionState),
                              subtitle: Text('${data['district'] ?? ''}, ${data['state'] ?? ''} ${data['pincode'] ?? ''}'),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 6. Danger Zone: Delete Shop
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.red.shade200),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Danger Zone',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Permanently delete this shop and its catalog.',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _isLoading ? null : () => _confirmAndDeleteBusiness(businessId, businessName),
                          icon: const Icon(Icons.delete_forever_outlined, color: Colors.red),
                          label: const Text(
                            'Delete Shop',
                            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: const BorderSide(color: Colors.red),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
