import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/auth/domain/entities/user.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';
import 'package:locato/features/customer_profile/presentation/controllers/customer_profile_controller.dart';
import 'package:locato/features/shell/presentation/profile/body/profile_body.dart';
import 'package:locato/features/shell/presentation/profile/header/profile_header.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/l10n/app_localizations.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _isUpdating = false;

  Future<void> _updateLogo() async {
    final l10n = context.l10n;
    debugPrint('🖼️ [PROFILE] Opening logo picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.circle,
    );
    if (croppedBytes == null) return;

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      final xFile = XFile.fromData(
        croppedBytes,
        name: 'logo_${DateTime.now().millisecondsSinceEpoch}.png',
        mimeType: 'image/png',
      );
      final response = await mediaService.uploadXFile(xFile, folder: 'logos');

      if (response != null) {
        final currentProfile =
            ref.read(customerProfileControllerProvider).value;
        final oldLogo = currentProfile?.logoUrl;
        await ref
            .read(customerProfileControllerProvider.notifier)
            .updateProfile(logoUrl: response.url);
        if (oldLogo != null && oldLogo.isNotEmpty && oldLogo != response.url) {
          ref.read(mediaServiceProvider).deleteMedia(oldLogo);
        }
        if (mounted)
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.logoUpdated)));
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.failedToUpdateLogo(e.toString()))));
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  Future<void> _updateBanner() async {
    final l10n = context.l10n;
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.banner,
    );
    if (croppedBytes == null) return;

    setState(() => _isUpdating = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      final xFile = XFile.fromData(
        croppedBytes,
        name: 'banner_${DateTime.now().millisecondsSinceEpoch}.png',
        mimeType: 'image/png',
      );
      final response = await mediaService.uploadXFile(xFile, folder: 'banners');

      if (response != null) {
        final currentProfile =
            ref.read(customerProfileControllerProvider).value;
        final oldBanner = currentProfile?.customerBannerUrl;
        await ref
            .read(customerProfileControllerProvider.notifier)
            .updateProfile(customerBannerUrl: response.url);
        if (oldBanner != null &&
            oldBanner.isNotEmpty &&
            oldBanner != response.url) {
          ref.read(mediaServiceProvider).deleteMedia(oldBanner);
        }
        if (mounted)
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.bannerUpdated)));
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.failedToUpdateBanner(e.toString()))));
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
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10)
                    ],
                  ),
                  child: ClipOval(
                    child: url != null && url.isNotEmpty
                        ? Image.network(url, fit: BoxFit.cover)
                        : Image.asset('assets/images/default_logo.png',
                            fit: BoxFit.cover),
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
        title: const Text('Edit Customer Profile',
            style: TextStyle(fontWeight: FontWeight.bold)),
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
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(dialogCtx);
                        _updateBanner();
                      },
                      icon: const Icon(Icons.image_outlined, size: 18),
                      label: const Text('Banner'),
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
                await ref
                    .read(customerProfileControllerProvider.notifier)
                    .updateProfile(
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
      appBar: ProfileHeader(
        onEditProfile: () =>
            _showEditProfileDialog(context, userAsync.value, customerProfile),
      ),
      body: userAsync.when(
        data: (user) {
          if (user == null) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CustomerAvatarWidget(
                      radius: 40,
                      showName: false,
                      showBadge: false,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Welcome to Dhondoo To',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Sign in or create an account to start shopping and managing your local business.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade800,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => context.go('/login'),
                      icon: const Icon(Icons.login),
                      label: const Text('Sign In / Create Account',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            );
          }

          final dashboard = dashboardAsync.value ?? {};
          final isInitialLoading =
              dashboardAsync.isLoading && dashboard.isEmpty;

          if (isInitialLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return _buildContent(context, dashboard, user, customerProfile);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text(l10n.errorLoadingAccount(err.toString()))),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Map<String, dynamic> dashboard,
      User? user, CustomerProfile? customerProfile) {
    final l10n = AppLocalizations.of(context)!;

    String? clean(dynamic value) {
      if (value == null) return null;
      final s = value.toString();
      if (s.isEmpty || s == 'null') return null;
      return s;
    }

    final String? resolvedShopId = clean(dashboard['businessId']) ??
        clean(dashboard['shopId']) ??
        clean(dashboard['id']);
    final bool hasShop = resolvedShopId != null && resolvedShopId.isNotEmpty;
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
        if (upper == cleanId ||
            upper == strippedId ||
            upper == 'USER $strippedId') {
          return false;
        }
      }
      if (RegExp(r'^User\s+[A-Za-z0-9_-]{6,}$', caseSensitive: false)
          .hasMatch(v)) {
        return false;
      }
      return true;
    }

    final rawShopName =
        clean(dashboard['shopName']) ?? clean(dashboard['businessName']);
    final validShopName = (hasShop &&
            isValidDisplayName(rawShopName) &&
            rawShopName != 'Your Business' &&
            rawShopName != 'Business')
        ? rawShopName!.trim()
        : null;

    String? emailPrefix;
    if (user?.email != null &&
        user!.email.contains('@') &&
        !user.email.endsWith('@dhondoto.com')) {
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

    final topName = userFullNameCandidate;
    final phone =
        clean(dashboard['mobileNumber']) ?? clean(dashboard['phone']) ?? '';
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
      dashboard['businessLogoUrl'],
      dashboard['customerLogo'],
      dashboard['logoUrl'],
      dashboard['imageUrl'],
    ]);

    final bannerUrl = firstNonEmpty([
      customerProfile?.customerBannerUrl,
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
        return raw
            .map((item) {
              if (item is Map) {
                return {
                  'platform': (item['platform'] ?? item['type'] ?? 'website')
                      .toString(),
                  'url': (item['url'] ?? item['link'] ?? '').toString(),
                };
              }
              return <String, String>{};
            })
            .where((map) => map['url'] != null && map['url']!.isNotEmpty)
            .toList();
      }
      return const [];
    }

    final rawSocials = dashboard['socialLinks'] ?? dashboard['social_links'];
    final parsedSocials = parseSocials(rawSocials);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(authControllerProvider);
        ref.invalidate(shopkeeperDashboardControllerProvider);
        await ref.read(shopkeeperDashboardControllerProvider.future);
      },
      child: Stack(
        children: [
          ProfileBody(
            dashboard: dashboard,
            topName: topName,
            validShopName: validShopName,
            logoUrl: logoUrl,
            bannerUrl: bannerUrl,
            phone: phone,
            address: address,
            hasShop: hasShop,
            parsedSocials: parsedSocials,
            onBannerTap: _updateBanner,
            onLogoTap: () => _showLogoPreview(context, logoUrl),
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
