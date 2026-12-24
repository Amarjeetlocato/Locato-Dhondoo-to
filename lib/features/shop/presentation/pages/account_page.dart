import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/auth/domain/entities/user.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/widgets/business_header.dart';
import 'package:locato/features/shop/presentation/widgets/profile_widgets.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';
import 'package:locato/core/widgets/app_footer.dart';

import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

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
  }

  Future<void> _updateLogo() async {
    final l10n = context.l10n;
    debugPrint('🖼️ [ACCOUNT] Opening logo picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) {
      debugPrint('🖼️ [ACCOUNT] No logo selected');
      return;
    }

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    // Interactive Circular Cropper for Shop Logo
    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.circle,
    );
    if (croppedBytes == null) {
      debugPrint('🖼️ [ACCOUNT] Logo cropping cancelled');
      return;
    }

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      debugPrint('🖼️ [ACCOUNT] Uploading circular logo to Cloudflare R2...');
      final xFile = XFile.fromData(
        croppedBytes,
        name: 'logo_${DateTime.now().millisecondsSinceEpoch}.png',
        mimeType: 'image/png',
      );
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
        debugPrint('🖼️ [ACCOUNT] Logo upload returned null');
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

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    // Interactive 16:9 Landscape Banner Cropper
    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.banner,
    );
    if (croppedBytes == null) {
      debugPrint('🖼️ [ACCOUNT] Banner cropping cancelled');
      return;
    }

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      debugPrint('🖼️ [ACCOUNT] Uploading 16:9 banner to Cloudflare R2...');
      final xFile = XFile.fromData(
        croppedBytes,
        name: 'banner_${DateTime.now().millisecondsSinceEpoch}.png',
        mimeType: 'image/png',
      );
      final response = await mediaService.uploadXFile(xFile, folder: 'banners');

      if (response != null) {
        debugPrint('🖼️ [ACCOUNT] Upload success, updating backend: ${response.url}');
        final currentDashboard = ref.read(shopkeeperDashboardControllerProvider).value;
        final oldBanner = currentDashboard?['bannerUrl']?.toString();
        await ref.read(customerProfileControllerProvider.notifier).updateProfile(bannerUrl: response.url);
        if (oldBanner != null && oldBanner.isNotEmpty && oldBanner != response.url) {
          ref.read(mediaServiceProvider).deleteMedia(oldBanner);
        }
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bannerUpdated)));
      } else {
        debugPrint('🖼️ [ACCOUNT] Banner upload returned null');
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
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10)],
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

  Future<void> _showEditProfileDialog(
    BuildContext context,
    User? user,
    CustomerProfile? customerProfile,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final nameCtrl = TextEditingController(
      text: (customerProfile?.fullName?.trim().isNotEmpty == true)
          ? customerProfile!.fullName!
          : (user?.fullName ?? ''),
    );
    final emailCtrl = TextEditingController(
      text: (customerProfile?.email?.trim().isNotEmpty == true)
          ? customerProfile!.email!
          : (user?.email ?? ''),
    );

    await showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Edit Customer Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: l10n.fullName,
                  prefixIcon: const Icon(Icons.person_outline),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: l10n.email,
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(dialogCtx);
                        _updateLogo();
                      },
                      icon: const Icon(Icons.account_circle_outlined, size: 18),
                      label: Text(l10n.changeLogo),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              final newName = nameCtrl.text.trim();
              final newEmail = emailCtrl.text.trim();
              Navigator.pop(dialogCtx);
              setState(() => _isUpdating = true);
              try {
                await ref.read(customerProfileControllerProvider.notifier).updateProfile(
                      fullName: newName.isNotEmpty ? newName : null,
                      email: newEmail.isNotEmpty ? newEmail : null,
                    );
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.successfullyUpdated)),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${l10n.somethingWentWrong}: $e')),
                  );
                }
              } finally {
                if (mounted) setState(() => _isUpdating = false);
              }
            },
            child: Text(l10n.save),
          ),
        ],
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
            icon: Icon(Icons.edit_outlined, color: theme.colorScheme.onSurface),
            tooltip: 'Edit Profile',
            onPressed: () => _showEditProfileDialog(context, userAsync.value, customerProfile),
          ),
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

    String? clean(dynamic value) {
      if (value == null) return null;
      final s = value.toString();
      if (s.isEmpty || s == 'null') return null;
      return s;
    }

    final hasShop = dashboard['shopId'] != null;
    final currentUserId = user?.userId ?? clean(dashboard['userId']);

    bool isValidDisplayName(String? value) {
      if (value == null) return false;
      final v = value.trim();
      if (v.isEmpty || v.contains('@')) return false;
      final lower = v.toLowerCase();
      if (lower == 'null' || lower == 'undefined') return false;
      final upper = v.toUpperCase();
      if (upper.startsWith('USER_') ||
          upper.startsWith('CUSTOMER_') ||
          upper.startsWith('BUSINESS_')) {
        return false;
      }
      if (currentUserId != null && currentUserId.isNotEmpty) {
        final cleanId = currentUserId.trim().toUpperCase();
        final strippedId = cleanId.replaceFirst('USER_', '');
        if (upper == cleanId || upper == strippedId || upper == 'USER $strippedId') {
          return false;
        }
      }
      if (RegExp(r'^User\s+[A-Za-z0-9_-]{6,}$', caseSensitive: false).hasMatch(v)) {
        return false;
      }
      return true;
    }

    final rawShopName = clean(dashboard['shopName']) ?? clean(dashboard['businessName']);
    final validShopName = (hasShop &&
            isValidDisplayName(rawShopName) &&
            rawShopName != 'Your Business' &&
            rawShopName != 'Business')
        ? rawShopName!.trim()
        : null;

    String? emailPrefix;
    if (user?.email != null && user!.email.contains('@') && !user.email.endsWith('@dhondoto.com')) {
      final prefix = user.email.split('@').first.trim();
      if (isValidDisplayName(prefix)) {
        emailPrefix = prefix;
      }
    }

    final userFullNameCandidate = isValidDisplayName(customerProfile?.fullName)
        ? customerProfile!.fullName!.trim()
        : isValidDisplayName(user?.fullName)
            ? user!.fullName.trim()
            : isValidDisplayName(clean(dashboard['customerName']))
                ? clean(dashboard['customerName'])!.trim()
                : validShopName ?? emailPrefix ?? l10n.profile;

    // Personal full name (never userId placeholder) shown next to logo, with Shop Name underneath when available
    final topName = userFullNameCandidate;

    final phone = clean(dashboard['mobileNumber']) ?? clean(dashboard['phone']) ?? '';
    final address = clean(dashboard['address']) ?? '';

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

    void openOwnerShopTab(int tabIndex) {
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
                  shopName: validShopName,
                  logoUrl: logoUrl,
                  bannerUrl: bannerUrl,
                  slug: clean(dashboard['slug']),
                  phone: phone,
                  address: address,
                  latitude: (dashboard['latitude'] is num)
                      ? (dashboard['latitude'] as num).toDouble()
                      : double.tryParse(dashboard['latitude']?.toString() ?? ''),
                  longitude: (dashboard['longitude'] is num)
                      ? (dashboard['longitude'] as num).toDouble()
                      : double.tryParse(dashboard['longitude']?.toString() ?? ''),
                  isVerified: dashboard['isVerified'] == true ||
                      dashboard['verified'] == true ||
                      clean(dashboard['verificationStatus'])?.toUpperCase() == 'VERIFICATION_APPROVED' ||
                      clean(dashboard['verificationStatus'])?.toUpperCase() == 'APPROVED',
                  verificationVideoUrl: clean(dashboard['verificationVideoUrl']),
                  shopId: clean(dashboard['shopId'] ?? dashboard['businessId'] ?? dashboard['id']),
                  dailyStatus: clean(dashboard['dailyStatus'] ?? dashboard['statusText'] ?? dashboard['dailyStatusText']),
                  onAddStatusTap: null,
                  showQr: hasShop,
                  onBannerTap: _updateBanner,
                  onLogoTap: () => _showLogoPreview(context, logoUrl),
                  onQrTap: hasShop
                      ? () => context.pushNamed(
                            'profile-qr',
                            extra: {
                              'name': validShopName ?? topName,
                              'shopId': dashboard['shopId'].toString(),
                              'slug': clean(dashboard['slug']) ?? dashboard['shopId']?.toString(),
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
                        child: AutoSemantics(
                          label: 'manage_business_button',
                          isButton: true,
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
                              l10n.manageBusiness,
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
                      ),
                      if (!EnvironmentConfig.isProduction) ...[
                        const SizedBox(width: 6),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(context.l10n.analyticsBetaNotice),
                                  duration: const Duration(seconds: 2),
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
                      child: Text(l10n.createBusiness, style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                    ),
                  ),

                const Divider(thickness: 1, color: Color(0xFFEEEEEE)),
                ProfileMenuItem(icon: Icons.video_library_outlined, title: l10n.yourReels, onTap: () => openOwnerShopTab(0)),
                ProfileMenuItem(icon: Icons.shopping_bag_outlined, title: l10n.yourOrders, onTap: () => context.push(AppRoutes.orders)),
                if (hasShop)
                  ProfileMenuItem(
                    icon: Icons.receipt_long_outlined,
                    title: l10n.createReceipt,
                    onTap: () => context.push('${AppRoutes.orders}/create-receipt'),
                  ),
                ProfileMenuItem(icon: Icons.inventory_2_outlined, title: l10n.yourProducts, onTap: () => openOwnerShopTab(1)),
                ProfileMenuItem(icon: Icons.build_circle_outlined, title: l10n.yourServices, onTap: () => openOwnerShopTab(2)),
                if (!EnvironmentConfig.isProduction)
                  ProfileMenuItem(
                    icon: Icons.bug_report_outlined,
                    title: l10n.developerTools,
                    onTap: () => context.push(AppRoutes.devTools),
                  ),

                if (parsedSocials.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  ShopSocialFooter(
                    socialLinks: parsedSocials,
                    shopName: topName,
                  ),
                ],

                const SizedBox(height: 20),
                const AppFooter(),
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
