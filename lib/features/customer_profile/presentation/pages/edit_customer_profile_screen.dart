import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/customer_profile/presentation/controllers/customer_profile_controller.dart';

class EditCustomerProfileScreen extends ConsumerStatefulWidget {
  const EditCustomerProfileScreen({super.key});

  @override
  ConsumerState<EditCustomerProfileScreen> createState() =>
      _EditCustomerProfileScreenState();
}

class _EditCustomerProfileScreenState
    extends ConsumerState<EditCustomerProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  Uint8List? _pendingLogoBytes;
  Uint8List? _pendingBannerBytes;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authControllerProvider).value;
    final customerProfile = ref.read(customerProfileControllerProvider).value;

    final initialName = (customerProfile?.fullName?.trim().isNotEmpty == true)
        ? customerProfile!.fullName!
        : (user?.fullName ?? '');
    final initialEmail = (customerProfile?.email?.trim().isNotEmpty == true)
        ? customerProfile!.email!
        : (user?.email ?? '');

    _nameController = TextEditingController(text: initialName);
    _emailController = TextEditingController(text: initialEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickAndCropLogo() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final cropped = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.circle,
    );

    if (cropped != null && mounted) {
      setState(() {
        _pendingLogoBytes = cropped;
      });
    }
  }

  Future<void> _pickAndCropBanner() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final cropped = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.banner,
    );

    if (cropped != null && mounted) {
      setState(() {
        _pendingBannerBytes = cropped;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_isSaving) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    final l10n = context.l10n;
    final user = ref.read(authControllerProvider).value;

    try {
      final mediaService = ref.read(mediaServiceProvider);
      String? finalLogoUrl;
      String? finalBannerUrl;

      // 1. Deferred Cloudflare R2 Uploads (Executed ONLY on Save Press)
      if (_pendingLogoBytes != null) {
        final logoFile = XFile.fromData(
          _pendingLogoBytes!,
          name: 'logo_${DateTime.now().millisecondsSinceEpoch}.png',
          mimeType: 'image/png',
        );
        final resp = await mediaService.uploadXFile(logoFile, folder: 'logos');
        if (resp != null) finalLogoUrl = resp.url;
      }

      if (_pendingBannerBytes != null) {
        final bannerFile = XFile.fromData(
          _pendingBannerBytes!,
          name: 'banner_${DateTime.now().millisecondsSinceEpoch}.png',
          mimeType: 'image/png',
        );
        final resp =
            await mediaService.uploadXFile(bannerFile, folder: 'banners');
        if (resp != null) finalBannerUrl = resp.url;
      }

      // 2. Execute Update Profile API
      final newName = _nameController.text.trim();
      final newEmail = _emailController.text.trim();
      final currentEmail = (user?.email ?? '').trim().toLowerCase();
      final targetEmail = newEmail.toLowerCase();
      final shouldUpdateEmail =
          targetEmail.isNotEmpty && targetEmail != currentEmail;

      await ref.read(customerProfileControllerProvider.notifier).updateProfile(
            fullName: newName.isNotEmpty ? newName : null,
            email: shouldUpdateEmail ? newEmail : null,
            logoUrl: finalLogoUrl,
            customerBannerUrl: finalBannerUrl,
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.successfullyUpdated)),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.somethingWentWrong}: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;
    final customerProfile = ref.watch(customerProfileControllerProvider).value;

    final currentLogoUrl =
        CommonNetworkImage.cleanUrl(customerProfile?.logoUrl);
    final currentBannerUrl =
        CommonNetworkImage.cleanUrl(customerProfile?.customerBannerUrl);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Edit Customer Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Banner & Overlapping Logo Section
                      SizedBox(
                        height: 180,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Banner Card Container
                            Container(
                              height: 140,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.grey.shade900
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: theme.colorScheme.outlineVariant
                                      .withValues(alpha: 0.3),
                                ),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: _pendingBannerBytes != null
                                        ? Image.memory(_pendingBannerBytes!,
                                            fit: BoxFit.cover)
                                        : CommonNetworkImage(
                                            imageUrl: currentBannerUrl,
                                            fit: BoxFit.cover,
                                            placeholderAsset:
                                                'assets/images/default_banner.png',
                                            errorWidget: Image.asset(
                                              'assets/images/default_banner.png',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                  ),
                                  Positioned(
                                    top: 10,
                                    right: 10,
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black
                                            .withValues(alpha: 0.75),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      onPressed:
                                          _isSaving ? null : _pickAndCropBanner,
                                      icon: const Icon(
                                          Icons.camera_alt_outlined,
                                          size: 14),
                                      label: const Text('Change Banner',
                                          style: TextStyle(fontSize: 11)),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Overlapping Circular Logo Avatar
                            Positioned(
                              bottom: 0,
                              left: 20,
                              child: Stack(
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: theme.colorScheme.surface,
                                      border: Border.all(
                                          color: theme.colorScheme.surface,
                                          width: 3.5),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.2),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: _pendingLogoBytes != null
                                          ? Image.memory(_pendingLogoBytes!,
                                              fit: BoxFit.cover)
                                          : CommonNetworkImage(
                                              imageUrl: currentLogoUrl,
                                              fit: BoxFit.cover,
                                              placeholderAsset:
                                                  'assets/images/default_logo.png',
                                              errorWidget: Image.asset(
                                                'assets/images/default_logo.png',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap:
                                          _isSaving ? null : _pickAndCropLogo,
                                      child: Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(
                                          color: Colors.orange,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.camera_alt_rounded,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Form Input Fields
                      Text(
                        'Personal Information',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _nameController,
                        enabled: !_isSaving,
                        decoration: InputDecoration(
                          labelText: l10n.fullName,
                          prefixIcon: const Icon(Icons.person_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? context.l10n.validationRequired
                            : null,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _emailController,
                        enabled: !_isSaving,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: l10n.email,
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? context.l10n.validationRequired
                            : null,
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Sticky Save Profile Button
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange.shade800,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _isSaving ? null : _saveProfile,
                    icon: _isSaving
                        ? const SizedBox.shrink()
                        : const Icon(Icons.check_circle_outline, size: 20),
                    label: _isSaving
                        ? const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                'SAVING PROFILE...',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          )
                        : const Text(
                            'SAVE PROFILE',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
