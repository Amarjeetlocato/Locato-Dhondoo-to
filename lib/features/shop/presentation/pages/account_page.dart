import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/domain/entities/user.dart';
import '../controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/widgets/business_header.dart';
import 'package:locato/features/shop/presentation/widgets/profile_widgets.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';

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
    // ⚡ Eager network invalidation removed to avoid repeated API requests on tab switch.
    // Fresh data is fetched on explicit user Pull-to-Refresh or state changes.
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
        debugPrint('🖼️ [ACCOUNT] Cropping circle logo (Mobile)...');
        logoPath = await mediaService.cropImage(
          media.path, 
          cropStyle: CropStyle.circle,
          aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
          title: 'Crop Shop Logo',
        );
        debugPrint('🖼️ [ACCOUNT] Cropped path: $logoPath');
      }
      
      if (logoPath != null) {
        debugPrint('🖼️ [ACCOUNT] Uploading logo to Cloudinary...');
        final xFile = XFile(logoPath, name: media.fileName);
        final response = await mediaService.uploadXFile(xFile, folder: 'logos');
        
        if (response != null) {
          debugPrint('🖼️ [ACCOUNT] Upload success, updating backend: ${response.url}');
          final currentProfile = ref.read(customerProfileControllerProvider).value;
          final oldLogo = currentProfile?.logoUrl;
          await ref.read(customerProfileControllerProvider.notifier).updateProfile(logoUrl: response.url);
          if (oldLogo != null && oldLogo.isNotEmpty && oldLogo != response.url) {
            ref.read(mediaServiceProvider).deleteMedia(oldLogo);
          }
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
        debugPrint('🖼️ [ACCOUNT] Cropping 16:9 banner (Mobile)...');
        bannerPath = await mediaService.cropImage(
          media.path, 
          cropStyle: CropStyle.rectangle,
          aspectRatio: const CropAspectRatio(ratioX: 16, ratioY: 9),
          title: 'Crop Shop Banner (16:9)',
        );
        debugPrint('🖼️ [ACCOUNT] Cropped path: $bannerPath');
      }

      if (bannerPath != null) {
        debugPrint('🖼️ [ACCOUNT] Uploading banner to Cloudinary...');
        final xFile = XFile(bannerPath, name: media.fileName);
        final response = await mediaService.uploadXFile(xFile, folder: 'banners');
        
        if (response != null) {
          debugPrint('🖼️ [ACCOUNT] Upload success, updating backend: ${response.url}');
          final currentProfile = ref.read(customerProfileControllerProvider).value;
          final oldBanner = currentProfile?.bannerUrl;
          await ref.read(customerProfileControllerProvider.notifier).updateProfile(bannerUrl: response.url);
          if (oldBanner != null && oldBanner.isNotEmpty && oldBanner != response.url) {
            ref.read(mediaServiceProvider).deleteMedia(oldBanner);
          }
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

    final hasRealShop = dashboard['shopId'] != null &&
        dashboard['shopName'] != null &&
        dashboard['shopName'].toString().trim().isNotEmpty &&
        dashboard['shopName'].toString().trim().toLowerCase() != 'my business' &&
        !dashboard['shopName'].toString().contains('@');

    final hasShop = dashboard['shopId'] != null;
    final shopName = _clean(dashboard['shopName']) ?? (hasShop ? l10n.shops : '');

    final userFullNameCandidate = (customerProfile?.fullName != null && customerProfile!.fullName!.trim().isNotEmpty && !customerProfile.fullName!.contains('@'))
        ? customerProfile.fullName!.trim()
        : (user?.fullName != null && user!.fullName.trim().isNotEmpty && !user.fullName.contains('@'))
            ? user.fullName.trim()
            : (dashboard['customerName'] != null && dashboard['customerName'].toString().trim().isNotEmpty && !dashboard['customerName'].toString().contains('@'))
                ? dashboard['customerName'].toString().trim()
                : (user?.email != null && user!.email.contains('@'))
                    ? user.email.split('@').first
                    : l10n.profile;

    final topName = hasRealShop ? shopName : userFullNameCandidate;
    
    final phone = _clean(dashboard['mobileNumber']) ?? _clean(dashboard['phone']) ?? '';
    final address = _clean(dashboard['address']) ?? '';
    final userName = user?.fullName ?? '';

    String? firstNonEmpty(List<dynamic> candidates) {
      for (final item in candidates) {
        if (item != null) {
          final str = item.toString().trim();
          if (str.isNotEmpty && str != 'null') return str;
        }
      }
      return null;
    }

    final logoUrl = firstNonEmpty([
      customerProfile?.logoUrl,
      dashboard['customerLogo'],
      dashboard['logoUrl'],
      dashboard['imageUrl'],
    ]);

    final bannerUrl = firstNonEmpty([
      customerProfile?.bannerUrl,
      dashboard['customerBanner'],
      dashboard['bannerUrl'],
    ]);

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

    final rawSocials = dashboard['socialLinks'] ?? dashboard['social_links'];
    final parsedSocials = parseSocials(rawSocials);

    void _validateAndPush(String route, {Object? extra}) {
      if (ModularLogic.validateShopOwnership(context, ref)) {
        context.push(route, extra: extra);
      }
    }

    void _openOwnerShopTab(int tabIndex) {
      if (!ModularLogic.validateShopOwnership(context, ref)) return;
      final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString();
      if (shopId != null && shopId.isNotEmpty) {
        String tabQuery = 'reels';
        if (tabIndex == 1) tabQuery = 'products';
        if (tabIndex == 2) tabQuery = 'services';

        context.push('/shop/$shopId?tab=$tabQuery');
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
                BusinessHeader(
                  name: topName,
                  logoUrl: logoUrl,
                  bannerUrl: bannerUrl,
                  slug: dashboard['slug']?.toString(),
                  phone: phone,
                  address: address,
                  isVerified: dashboard['isVerified'] == true ||
                      dashboard['verified'] == true ||
                      _clean(dashboard['verificationStatus'])?.toUpperCase() == 'VERIFICATION_APPROVED' ||
                      _clean(dashboard['verificationStatus'])?.toUpperCase() == 'APPROVED',
                  verificationVideoUrl: _clean(dashboard['verificationVideoUrl']),
                  shopId: dashboard['shopId']?.toString(),
                  onBannerTap: _updateBanner,
                  onLogoTap: () => _showLogoPreview(context, logoUrl),
                  onQrTap: hasShop
                      ? () => context.pushNamed(
                            'profile-qr',
                            extra: {
                              'name': topName,
                              'shopId': dashboard['shopId'].toString(),
                              'slug': dashboard['slug']?.toString() ?? dashboard['shopId']?.toString(),
                              'logoUrl': logoUrl,
                            },
                          )
                      : null,
                ),
                
                const SizedBox(height: 16),
                if (hasShop)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            final shopId = (dashboard['shopId'] ?? dashboard['businessId'])?.toString();
                            if (shopId != null && shopId.isNotEmpty) {
                              context.push('/shop/$shopId');
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(
                            'Dashboard',
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            context.pushNamed(AppRoutes.manageBusiness);
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(
                            'Manage Business',
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Analytics is currently in Beta version 🚀'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(
                            l10n.analytics,
                            style: TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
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
                      child: Text('Create Business', style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                    ),
                  ),

                const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                ProfileMenuItem(icon: Icons.video_library_outlined, title: l10n.yourReels, onTap: () => _openOwnerShopTab(0)),
                ProfileMenuItem(icon: Icons.shopping_bag_outlined, title: l10n.yourOrders, onTap: () => context.push(AppRoutes.orders)),
                ProfileMenuItem(icon: Icons.inventory_2_outlined, title: l10n.yourProducts, onTap: () => _openOwnerShopTab(1)),
                ProfileMenuItem(icon: Icons.build_circle_outlined, title: l10n.yourServices, onTap: () => _openOwnerShopTab(2)),
                ProfileMenuItem(
                  icon: Icons.bug_report_outlined,
                  title: 'Developer Tools (Camera & Media Test)',
                  onTap: () => context.push(AppRoutes.devTools),
                ),

                if (parsedSocials.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  ShopSocialFooter(
                    socialLinks: parsedSocials,
                    shopName: topName,
                  ),
                ],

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
