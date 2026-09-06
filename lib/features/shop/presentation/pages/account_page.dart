import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/domain/entities/user.dart';
import '../controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:locato/core/services/media_service.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

import 'package:image_cropper/image_cropper.dart';

class AccountPage extends ConsumerStatefulWidget {
  const AccountPage({super.key});

  @override
  ConsumerState<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends ConsumerState<AccountPage> {
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> _updateLogo() async {
    final l10n = context.l10n;
    debugPrint('🖼️ [ACCOUNT] Opening logo picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) {
      debugPrint('🖼️ [ACCOUNT] No logo selected');
      return;
    }

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      String? logoPath = media.path;
      debugPrint('🖼️ [ACCOUNT] Selected logo path: $logoPath');

      if (!kIsWeb) {
        debugPrint('🖼️ [ACCOUNT] Cropping image (Mobile)...');
        logoPath = await mediaService.cropImage(
          media.path, 
          cropStyle: CropStyle.rectangle,
          aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        );
        debugPrint('🖼️ [ACCOUNT] Cropped path: $logoPath');
      }
      
      if (logoPath != null) {
        debugPrint('🖼️ [ACCOUNT] Uploading logo to Cloudinary...');
        final xFile = XFile(logoPath, name: media.fileName);
        final response = await mediaService.uploadXFile(xFile, folder: 'logos');
        
        if (response != null) {
          debugPrint('🖼️ [ACCOUNT] Upload success, updating backend: ${response.url}');
          await ref.read(customerProfileControllerProvider.notifier).updateProfile(logoUrl: response.url);
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.logoUpdated)));
        } else {
          debugPrint('🖼️ [ACCOUNT] Cloudinary upload returned null');
        }
      }
    } catch (e, stack) {
      debugPrint('❌ [ACCOUNT] Logo update failed: $e');
      debugPrint('❌ [ACCOUNT] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.failedToUpdateLogo(e.toString()))));
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  Future<void> _updateBanner() async {
    final l10n = context.l10n;
    debugPrint('🖼️ [ACCOUNT] Opening banner picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) {
      debugPrint('🖼️ [ACCOUNT] No banner selected');
      return;
    }

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      String? bannerPath = media.path;
      debugPrint('🖼️ [ACCOUNT] Selected banner path: $bannerPath');

      if (!kIsWeb) {
        debugPrint('🖼️ [ACCOUNT] Cropping banner (Mobile)...');
        bannerPath = await mediaService.cropImage(
          media.path, 
          cropStyle: CropStyle.rectangle,
          aspectRatio: CropAspectRatio(ratioX: 16, ratioY: 9),
        );
        debugPrint('🖼️ [ACCOUNT] Cropped path: $bannerPath');
      }

      if (bannerPath != null) {
        debugPrint('🖼️ [ACCOUNT] Uploading banner to Cloudinary...');
        final xFile = XFile(bannerPath, name: media.fileName);
        final response = await mediaService.uploadXFile(xFile, folder: 'banners');
        
        if (response != null) {
          debugPrint('🖼️ [ACCOUNT] Upload success, updating backend: ${response.url}');
          await ref.read(customerProfileControllerProvider.notifier).updateProfile(bannerUrl: response.url);
          if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bannerUpdated)));
        } else {
          debugPrint('🖼️ [ACCOUNT] Cloudinary upload returned null');
        }
      }
    } catch (e, stack) {
      debugPrint('❌ [ACCOUNT] Banner update failed: $e');
      debugPrint('❌ [ACCOUNT] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.failedToUpdateBanner(e.toString()))));
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  void _showLogoPreview(BuildContext context, String? url) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
                  ),
                  child: ClipOval(
                    child: url != null && url.isNotEmpty
                        ? Image.network(url, fit: BoxFit.cover)
                        : Image.asset('assets/images/default_logo.png', fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _updateLogo();
                  },
                  icon: const Icon(Icons.edit),
                  label: Text(l10n.changeLogo),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
            Positioned(
              right: 0,
              top: 0,
              child: IconButton(
                icon: const CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: Icon(Icons.close, color: Colors.white, size: 20),
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final dashboardAsync = ref.watch(shopkeeperDashboardControllerProvider);
    final userAsync = ref.watch(authControllerProvider);
    final customerProfile = ref.watch(customerProfileControllerProvider).value;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(l10n.profile, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none_outlined, color: theme.colorScheme.onSurface),
            onPressed: () => context.push(AppRoutes.activityFeed),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: theme.colorScheme.onSurface),
            onPressed: () => context.push(AppRoutes.settings),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: userAsync.when(
        data: (user) {
          // Use .value to keep UI visible while refreshing
          final dashboard = dashboardAsync.value ?? {};
          final isInitialLoading = dashboardAsync.isLoading && dashboard.isEmpty;
          
          if (isInitialLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          return _buildContent(context, dashboard, user, customerProfile);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(l10n.errorLoadingAccount(err.toString()))),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Map<String, dynamic> dashboard, User? user, CustomerProfile? customerProfile) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    
    String? _clean(dynamic value) {
      if (value == null) return null;
      final s = value.toString();
      if (s.isEmpty || s == 'null') return null;
      return s;
    }

    final hasShop = dashboard['shopId'] != null;
    final shopName = _clean(dashboard['shopName']) ?? (hasShop ? l10n.shops : '');
    final topName = hasShop ? shopName : (user?.fullName ?? l10n.profile);
    
    final phone = _clean(dashboard['mobileNumber']) ?? _clean(dashboard['phone']) ?? user?.phone ?? '';
    final address = _clean(dashboard['address']) ?? '';
    final userName = user?.fullName ?? user?.username ?? '';

    final logoUrl = customerProfile?.logoUrl ?? user?.imageUrl ?? dashboard['customerLogo'] ?? dashboard['logoUrl'] ?? dashboard['imageUrl'];
    final bannerUrl = customerProfile?.bannerUrl ?? dashboard['customerBanner'] ?? dashboard['bannerUrl'];

    void _validateAndPush(String route, {Object? extra}) {
      if (ModularLogic.validateShopOwnership(context, ref)) {
        context.push(route, extra: extra);
      }
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(authControllerProvider);
        ref.invalidate(shopkeeperDashboardControllerProvider);
        await ref.read(shopkeeperDashboardControllerProvider.future);
      },
      child: Stack(
        children: [
          SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileBanner(
                  bannerUrl: bannerUrl,
                  isOwner: true,
                  onEdit: _updateBanner,
                ),
                const SizedBox(height: 16),
                
                // NEW CUSTOM HEADER
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => _showLogoPreview(context, logoUrl),
                      child: CommonCircleAvatar(logoUrl, radius: 45),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(topName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          if (hasShop && userName.isNotEmpty)
                            Text(userName, style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 14)),
                          const SizedBox(height: 4),
                          if (phone.isNotEmpty)
                            Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text(phone, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                              ],
                            ),
                          if (address.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(address, style: const TextStyle(fontSize: 12, color: Colors.grey), maxLines: 2, overflow: TextOverflow.ellipsis)),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (hasShop)
                      GestureDetector(
                        onTap: () => context.pushNamed(
                          'profile-qr',
                          extra: {
                            'name': topName,
                            'shopId': dashboard['shopId'].toString(),
                            'slug': dashboard['slug']?.toString() ?? dashboard['shopId']?.toString(),
                            'logoUrl': logoUrl,
                          },
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: theme.colorScheme.onSurface, width: 3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: QrImageView(
                            data: dashboard['shopId'].toString(),
                            version: QrVersions.auto,
                            size: 70.0,
                            padding: EdgeInsets.zero,
                            eyeStyle: QrEyeStyle(eyeShape: QrEyeShape.square, color: theme.colorScheme.onSurface),
                            dataModuleStyle: QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: theme.colorScheme.onSurface),
                          ),
                        ),
                      ),
                  ],
                ),
                
                const SizedBox(height: 16),
                if (hasShop)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.analytics}'),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(l10n.analytics, style: TextStyle(color: theme.colorScheme.onSurface)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            context.push(
                              '${AppRoutes.account}/${AppRoutes.createShop}',
                              extra: dashboard,
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(l10n.manageShop, style: TextStyle(color: theme.colorScheme.onSurface)),
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => context.push('${AppRoutes.account}/${AppRoutes.createShop}'),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(l10n.createShop, style: TextStyle(color: theme.colorScheme.onSurface)),
                    ),
                  ),

                const Divider(thickness: 1, height: 32, color: Color(0xFFEEEEEE)),
                
                Text(l10n.dashboard, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProfileQuickAction(icon: Icons.dashboard_outlined, label: l10n.dashboard, color: Colors.orange, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.dashboard}')),
                    ProfileQuickAction(icon: Icons.add_box_outlined, label: l10n.addProduct, color: Colors.blue, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addProduct}')),
                    ProfileQuickAction(icon: Icons.video_call_outlined, label: l10n.reels, color: Colors.red, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addReel}')),
                    ProfileQuickAction(icon: Icons.design_services_outlined, label: l10n.services, color: Colors.green, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addService}')),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                ProfileMenuItem(icon: Icons.video_library_outlined, title: l10n.yourReels, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addReel}')),
                ProfileMenuItem(icon: Icons.shopping_bag_outlined, title: l10n.yourOrders, onTap: () => context.push(AppRoutes.orders)),
                ProfileMenuItem(icon: Icons.inventory_2_outlined, title: l10n.yourProducts, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addProduct}')),
                ProfileMenuItem(icon: Icons.build_circle_outlined, title: l10n.yourServices, onTap: () => _validateAndPush('${AppRoutes.account}/${AppRoutes.addService}')),
                const SizedBox(height: 32),
              ],
            ),
          ),
          if (_isUpdating)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
