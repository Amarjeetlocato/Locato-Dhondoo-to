import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_entity.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preferencesAsync = ref.watch(notificationPreferencesProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationSettings),
      ),
      body: preferencesAsync.when(
        data: (NotificationPreferenceModel prefs) => ListView(
          children: [
            _buildSection(context, l10n.alerts),
            _buildToggle(
              l10n.orderNotifications,
              l10n.orderNotificationsSub,
              Icons.shopping_bag_outlined,
              prefs.orderNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(orderNotification: val)),
            ),
            _buildToggle(
              l10n.chatNotifications,
              l10n.chatNotificationsSub,
              Icons.chat_outlined,
              prefs.chatNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(chatNotification: val)),
            ),
            _buildToggle(
              l10n.reelNotifications,
              l10n.reelNotificationsSub,
              Icons.movie_outlined,
              prefs.reelNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(reelNotification: val)),
            ),
            _buildSection(context, l10n.shopping),
            _buildToggle(
              l10n.productUpdates,
              l10n.productUpdatesSub,
              Icons.inventory_2_outlined,
              prefs.productNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(productNotification: val)),
            ),
            _buildToggle(
              l10n.shopUpdates,
              l10n.shopUpdatesSub,
              Icons.storefront_outlined,
              prefs.shopNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(shopNotification: val)),
            ),
            _buildSection(context, l10n.other),
            _buildToggle(
              l10n.promotions,
              l10n.promotionsSub,
              Icons.local_offer_outlined,
              prefs.promotionNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(promotionNotification: val)),
            ),
            _buildToggle(
              l10n.followersNotification,
              l10n.followersNotificationSub,
              Icons.person_add_outlined,
              prefs.followNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(followNotification: val)),
            ),
            _buildToggle(
              l10n.adminMessages,
              l10n.adminMessagesSub,
              Icons.admin_panel_settings_outlined,
              prefs.adminNotification,
              (val) => ref
                  .read(notificationPreferencesProvider.notifier)
                  .updatePreference(prefs.copyWith(adminNotification: val)),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
            child: Text(EnvironmentConfig.isProduction
                ? l10n.somethingWentWrong
                : '${l10n.somethingWentWrong}: $err')),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildToggle(String title, String subtitle, IconData icon, bool value,
      ValueChanged<bool> onChanged) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
