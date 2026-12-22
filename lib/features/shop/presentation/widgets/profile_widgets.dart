import 'package:locato/core/config/environment_config.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

class ProfileBanner extends StatelessWidget {
  final String? bannerUrl;
  final VoidCallback? onEdit;
  final bool isOwner;
  final double? height;

  const ProfileBanner({
    super.key, 
    this.bannerUrl, 
    this.onEdit, 
    this.isOwner = false,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageContainer = Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CommonNetworkImage(
              imageUrl: bannerUrl,
              fit: BoxFit.cover,
              placeholderAsset: 'assets/images/default_banner.png',
            ),
            if (isOwner)
              Positioned(
                bottom: 12,
                right: 12,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.white),
                    onPressed: onEdit,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    if (height == null) {
      imageContainer = AspectRatio(
        aspectRatio: 16 / 9,
        child: imageContainer,
      );
    }

    return GestureDetector(
      onTap: isOwner ? onEdit : null,
      child: imageContainer,
    );
  }
}

class ProfileHeader extends StatelessWidget {
  final String name;
  final String? subName;
  final String? logoUrl;
  final String? email;
  final String? phone;
  final int followerCount;
  final Widget? followersWidget;
  final double rating;
  final String? address;
  final String? description;
  final bool isOwner;
  final bool isVerified;
  final String? verificationVideoUrl;
  final String? shopId;
  final VoidCallback? onLogoTap;
  final VoidCallback? onEditName;
  final VoidCallback? onQrTap;
  final Widget? statusWidget;
  final Widget? actionWidget;
  final Widget? trailing;

  const ProfileHeader({
    super.key,
    required this.name,
    this.subName,
    this.logoUrl,
    this.email,
    this.phone,
    this.followerCount = 0,
    this.followersWidget,
    this.rating = 0.0,
    this.address,
    this.description,
    this.isOwner = false,
    this.isVerified = false,
    this.verificationVideoUrl,
    this.shopId,
    this.onLogoTap,
    this.onEditName,
    this.onQrTap,
    this.statusWidget,
    this.actionWidget,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                VerifiedBadgeAvatar(
                  logoUrl: logoUrl,
                  radius: 40.0,
                  isVerified: isVerified,
                  verificationVideoUrl: verificationVideoUrl,
                  shopName: name,
                  onLogoTap: onLogoTap,
                  shopId: shopId,
                ),
                if (onQrTap != null)
                  Positioned(
                    right: -4,
                    bottom: 0,
                    child: InkWell(
                      onTap: onQrTap,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.surface, width: 2),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2))
                          ],
                        ),
                        child: const Icon(Icons.qr_code_2, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    name,
                                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (onEditName != null)
                                  IconButton(
                                    icon: const Icon(Icons.edit, size: 18),
                                    onPressed: onEditName,
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                              ],
                            ),
                            if (subName != null)
                              Text(subName!, style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6), fontSize: 14)),
                            const SizedBox(height: 4),
                            if (!EnvironmentConfig.isProduction) ...[
                              if (followersWidget != null)
                                followersWidget!
                              else
                                Text(AppLocalizations.of(context)!.followersCount(followerCount), style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                            ],
                          ],
                        ),
                      ),
                      if (statusWidget != null) statusWidget!,
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (actionWidget != null) actionWidget!,
                ],
              ),
            ),
          ],
        ),
        if (description != null && description!.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(description!, style: const TextStyle(fontSize: 14)),
        ],
        if (address != null && address!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(address!, style: const TextStyle(fontSize: 12, color: Colors.grey))),
            ],
          ),
        ],
        if (email != null && email!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.email_outlined, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(email!, style: const TextStyle(fontSize: 12, color: Colors.grey))),
            ],
          ),
        ],
        if (phone != null && phone!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Expanded(child: Text(phone!, style: const TextStyle(fontSize: 12, color: Colors.grey))),
            ],
          ),
        ],
        if (trailing != null) ...[
          const SizedBox(height: 16),
          trailing!,
        ],
      ],
    );
  }
}

class ProfileQuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const ProfileQuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: color ?? theme.colorScheme.onSurface.withValues(alpha: 0.7)),
      title: Text(title, style: TextStyle(fontSize: 15, color: color ?? theme.colorScheme.onSurface)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
    );
  }
}
