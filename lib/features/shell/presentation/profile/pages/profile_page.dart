import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/auth/domain/entities/user.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';
import 'package:locato/features/shell/presentation/profile/body/profile_body.dart';
import 'package:locato/features/shell/presentation/profile/header/profile_header.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/l10n/app_localizations.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _isUpdating = false;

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
                    child: CommonNetworkImage(
                      imageUrl: url,
                      fit: BoxFit.cover,
                      placeholderAsset: 'assets/images/default_logo.png',
                      errorWidget: Image.asset(
                        'assets/images/default_logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    final user = ref.read(authControllerProvider).value;
                    final customerProfile =
                        ref.read(customerProfileControllerProvider).value;
                    _showEditProfileDialog(context, user, customerProfile);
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

    Uint8List? pendingLogoBytes;
    Uint8List? pendingBannerBytes;
    bool isSaving = false;
    String? currentLogoUrl = customerProfile?.logoUrl;
    String? currentBannerUrl = customerProfile?.customerBannerUrl;

    await showDialog(
      context: context,
      barrierDismissible: !isSaving,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: const Row(
              children: [
                Icon(Icons.person_outline, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'Edit Customer Profile',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Customer Banner Preview Header
                  Container(
                    height: 90,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: pendingBannerBytes != null
                              ? Image.memory(pendingBannerBytes!,
                                  fit: BoxFit.cover)
                              : (currentBannerUrl != null &&
                                      currentBannerUrl.isNotEmpty
                                  ? Image.network(currentBannerUrl,
                                      fit: BoxFit.cover)
                                  : Container(
                                      color: Colors.grey.shade300,
                                      child: const Center(
                                        child: Text('No Customer Banner',
                                            style: TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey)),
                                      ),
                                    )),
                        ),
                        Positioned(
                          bottom: 4,
                          right: 4,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  Colors.black.withValues(alpha: 0.7),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: isSaving
                                ? null
                                : () async {
                                    final media =
                                        await MediaSourceBottomSheet.show(
                                            context,
                                            allowVideo: false);
                                    if (media == null) return;
                                    final rawBytes =
                                        await XFile(media.path).readAsBytes();
                                    if (!ctx.mounted) return;
                                    final cropped =
                                        await InteractiveSquareCropperDialog
                                            .show(
                                      context,
                                      rawBytes,
                                      shape: CropShape.banner,
                                    );
                                    if (cropped != null) {
                                      setModalState(() {
                                        pendingBannerBytes = cropped;
                                      });
                                    }
                                  },
                            icon:
                                const Icon(Icons.camera_alt_outlined, size: 12),
                            label: const Text('Banner',
                                style: TextStyle(fontSize: 10)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Avatar Photo Preview & Change Button Row
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.orange.shade100,
                        child: ClipOval(
                          child: pendingLogoBytes != null
                              ? Image.memory(pendingLogoBytes!,
                                  width: 52, height: 52, fit: BoxFit.cover)
                              : (currentLogoUrl != null &&
                                      currentLogoUrl.isNotEmpty
                                  ? Image.network(currentLogoUrl,
                                      width: 52, height: 52, fit: BoxFit.cover)
                                  : const Icon(Icons.person,
                                      size: 30, color: Colors.orange)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: isSaving
                            ? null
                            : () async {
                                final media = await MediaSourceBottomSheet.show(
                                    context,
                                    allowVideo: false);
                                if (media == null) return;
                                final rawBytes =
                                    await XFile(media.path).readAsBytes();
                                if (!ctx.mounted) return;
                                final cropped =
                                    await InteractiveSquareCropperDialog.show(
                                  context,
                                  rawBytes,
                                  shape: CropShape.circle,
                                );
                                if (cropped != null) {
                                  setModalState(() {
                                    pendingLogoBytes = cropped;
                                  });
                                }
                              },
                        icon:
                            const Icon(Icons.account_circle_outlined, size: 16),
                        label: const Text('Change Photo',
                            style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Input Fields
                  TextField(
                    controller: nameCtrl,
                    enabled: !isSaving,
                    decoration: InputDecoration(
                      labelText: l10n.fullName,
                      prefixIcon: const Icon(Icons.person_outline),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailCtrl,
                    enabled: !isSaving,
                    decoration: InputDecoration(
                      labelText: l10n.email,
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSaving ? null : () => Navigator.pop(dialogCtx),
                child: Text(l10n.cancel),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade800,
                  foregroundColor: Colors.white,
                ),
                onPressed: isSaving
                    ? null
                    : () async {
                        final newName = nameCtrl.text.trim();
                        final newEmail = emailCtrl.text.trim();
                        setModalState(() => isSaving = true);
                        setState(() => _isUpdating = true);

                        try {
                          final mediaService = ref.read(mediaServiceProvider);
                          String? finalLogoUrl;
                          String? finalBannerUrl;

                          // 1. Deferred Cloudflare R2 Uploads (Executed ONLY on SAVE tap)
                          if (pendingLogoBytes != null) {
                            final logoFile = XFile.fromData(
                              pendingLogoBytes!,
                              name:
                                  'logo_${DateTime.now().millisecondsSinceEpoch}.png',
                              mimeType: 'image/png',
                            );
                            final resp = await mediaService
                                .uploadXFile(logoFile, folder: 'logos');
                            if (resp != null) finalLogoUrl = resp.url;
                          }

                          if (pendingBannerBytes != null) {
                            final bannerFile = XFile.fromData(
                              pendingBannerBytes!,
                              name:
                                  'banner_${DateTime.now().millisecondsSinceEpoch}.png',
                              mimeType: 'image/png',
                            );
                            final resp = await mediaService
                                .uploadXFile(bannerFile, folder: 'banners');
                            if (resp != null) finalBannerUrl = resp.url;
                          }

                          // 2. Execute Update Profile API
                          final currentEmail =
                              (user?.email ?? '').trim().toLowerCase();
                          final targetEmail = newEmail.toLowerCase();
                          final shouldUpdateEmail = targetEmail.isNotEmpty &&
                              targetEmail != currentEmail;

                          await ref
                              .read(customerProfileControllerProvider.notifier)
                              .updateProfile(
                                fullName: newName.isNotEmpty ? newName : null,
                                email: shouldUpdateEmail ? newEmail : null,
                                logoUrl: finalLogoUrl,
                                customerBannerUrl: finalBannerUrl,
                              );

                          if (mounted) {
                            Navigator.pop(dialogCtx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.successfullyUpdated)),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                      Text('${l10n.somethingWentWrong}: $e')),
                            );
                          }
                        } finally {
                          if (mounted) {
                            setState(() => _isUpdating = false);
                          }
                        }
                      },
                child: isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : Text(l10n.save),
              ),
            ],
          );
        },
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
        onEditProfile: () => context
            .push('${AppRoutes.account}/${AppRoutes.editCustomerProfile}'),
      ),
      body: userAsync.when(
        data: (user) {
          if (user == null) {
            return Center(
              child: ElevatedButton(
                onPressed: () => context.go('/login'),
                child: Text(l10n.login),
              ),
            );
          }

          final dashboard = dashboardAsync.value ?? {};
          final hasShop = dashboard['businessId'] != null ||
              dashboard['shopId'] != null ||
              dashboard['id'] != null;

          final customerName = (customerProfile?.fullName != null &&
                  customerProfile!.fullName!.isNotEmpty)
              ? customerProfile.fullName!
              : (user.fullName.isNotEmpty ? user.fullName : 'Customer');

          final logoUrl = customerProfile?.logoUrl ??
              (dashboard['businessLogoUrl'] ?? dashboard['logoUrl']);
          final bannerUrl = customerProfile?.customerBannerUrl ??
              (dashboard['bannerUrl'] ?? dashboard['customerBannerUrl']);

          final String? socialLinksJson = dashboard['socialLinks']?.toString();
          List<Map<String, String>> parsedSocials = [];
          if (socialLinksJson != null && socialLinksJson.isNotEmpty) {
            try {
              final decoded = jsonDecode(socialLinksJson);
              if (decoded is List) {
                parsedSocials = decoded
                    .map((item) => Map<String, String>.from((item as Map)
                        .map((k, v) => MapEntry(k.toString(), v.toString()))))
                    .toList();
              }
            } catch (_) {}
          }

          return ProfileBody(
            dashboard: dashboard,
            topName: customerName,
            validShopName: dashboard['businessName']?.toString() ??
                dashboard['shopName']?.toString(),
            logoUrl: logoUrl,
            bannerUrl: bannerUrl,
            phone: (dashboard['phone'] ?? dashboard['phoneNumber'] ?? '')
                .toString(),
            address: (dashboard['address'] ?? dashboard['fullAddress'] ?? '')
                .toString(),
            hasShop: hasShop,
            parsedSocials: parsedSocials,
            onBannerTap: () {
              if (hasShop) {
                context
                    .push('${AppRoutes.account}/${AppRoutes.manageBusiness}');
              } else {
                context.push(
                    '${AppRoutes.account}/${AppRoutes.editCustomerProfile}');
              }
            },
            onLogoTap: () {
              if (hasShop) {
                context
                    .push('${AppRoutes.account}/${AppRoutes.manageBusiness}');
              } else {
                _showLogoPreview(context, logoUrl);
              }
            },
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (err, stack) => Center(
          child: Text('Error loading profile: $err'),
        ),
      ),
    );
  }
}
