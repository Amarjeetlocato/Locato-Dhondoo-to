import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';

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

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: imageContainer,
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? iconColor;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: Icon(icon, color: iconColor ?? theme.colorScheme.onSurface),
      title: Text(title,
          style: TextStyle(
              color: textColor ?? theme.colorScheme.onSurface,
              fontWeight: FontWeight.w600)),
      trailing: Icon(Icons.chevron_right,
          color: (iconColor ?? theme.colorScheme.onSurface)
              .withValues(alpha: 0.5)),
      onTap: onTap,
    );
  }
}
