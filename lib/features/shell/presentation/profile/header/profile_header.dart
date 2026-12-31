import 'package:flutter/material.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'settings_widget.dart';
import 'notification_widget.dart';

class ProfileHeader extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onEditProfile;

  const ProfileHeader({
    super.key,
    this.onEditProfile,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return AppBar(
      backgroundColor: theme.scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      title: Text(l10n.profile,
          style: const TextStyle(fontWeight: FontWeight.bold)),
      actions: [
        if (onEditProfile != null)
          IconButton(
            icon: Icon(Icons.edit_outlined, color: theme.colorScheme.onSurface),
            tooltip: 'Edit Profile',
            onPressed: onEditProfile,
          ),
        const NotificationWidget(),
        const SettingsWidget(),
        const SizedBox(width: 8),
      ],
    );
  }
}
