import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

import 'notification_translator.dart';

class NotificationCardFactory extends ConsumerWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;

  const NotificationCardFactory({
    super.key,
    required this.notification,
    this.onTap,
  });

  static Widget shimmer(BuildContext context) {
    return const _LoadingCard();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OSStyleNotificationCard(
      notification: notification,
      onTap: onTap,
    );
  }
}

class OSStyleNotificationCard extends ConsumerWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;

  const OSStyleNotificationCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isUnread = !notification.isRead;
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isUnread 
            ? (isDark ? Colors.blueGrey.withValues(alpha: 0.15) : Colors.blue.withValues(alpha: 0.05))
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(28), // Modern OS look
        border: Border.all(
          color: isUnread ? theme.colorScheme.primary.withValues(alpha: 0.2) : theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
          width: 0.5,
        ),
        boxShadow: [
          if (isUnread)
            BoxShadow(
              color: theme.colorScheme.primary.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: () => _showLongPressMenu(context, ref),
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. OS Header: Icon | App Name • Time
                Row(
                  children: [
                    _buildTypeIcon(),
                    const SizedBox(width: 8),
                    Text(
                      'LOCATO • ${_formatTime(context, notification.createdAt)}',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w900,
                        color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
                      ),
                    ),
                    const Spacer(),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: theme.colorScheme.primary, shape: BoxShape.circle),
                      ),
                    Icon(Icons.keyboard_arrow_down, size: 16, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
                  ],
                ),
                const SizedBox(height: 10),

                // 2. Main Content Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            NotificationTranslator.getTitle(context, notification),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isUnread ? FontWeight.w900 : FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            NotificationTranslator.getMessage(context, notification),
                            style: TextStyle(
                              fontSize: 14,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              height: 1.3,
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    // Large Thumbnail on right (System Style)
                    if (notification.imageUrl != null && notification.imageUrl!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CommonNetworkImage(
                          imageUrl: notification.imageUrl,
                          width: 64,
                          height: 64,
                          fit: BoxFit.cover,
                        ),
                        ),
                      ),
                  ],
                ),

                // 3. Conditional: Identity Component (Shop/Product/Reel)
                if (_hasIdentity()) ...[
                  const SizedBox(height: 16),
                  _buildIdentityWidget(context, ref),
                ],

                // 4. System Action Buttons
                const SizedBox(height: 16),
                _buildSystemActions(context, ref),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _hasIdentity() {
    return notification.shopId != null || notification.targetId != null;
  }

  Widget _buildIdentityWidget(BuildContext context, WidgetRef ref) {
    final shopId = notification.shopId ?? notification.targetId;
    if (shopId == null || shopId.isEmpty) return const SizedBox.shrink();

    // If it's a shop notification, show the Shop Identity Card
    if (notification.type == NotificationType.SHOP || 
        notification.type == NotificationType.SHOP_CREATED ||
        notification.shopId != null) {
      return UniversalShopPreviewCard(shopId: shopId, compact: true);
    }
    
    return const SizedBox.shrink();
  }

  Widget _buildTypeIcon() {
    IconData icon;
    Color color;
    switch (notification.type) {
      case NotificationType.ORDER:
      case NotificationType.ORDER_CREATED:
      case NotificationType.ORDER_ACCEPTED:
      case NotificationType.ORDER_COMPLETED:
        icon = Icons.shopping_bag_rounded; color = Colors.blue; break;
      case NotificationType.CHAT:
      case NotificationType.CHAT_MESSAGE:
        icon = Icons.chat_bubble_rounded; color = Colors.green; break;
      case NotificationType.PRODUCT:
      case NotificationType.NEW_PRODUCT:
        icon = Icons.inventory_2_rounded; color = Colors.orange; break;
      case NotificationType.REEL:
      case NotificationType.NEW_REEL:
        icon = Icons.play_circle_filled_rounded; color = Colors.pink; break;
      case NotificationType.SHOP:
      case NotificationType.SHOP_CREATED:
        icon = Icons.store_rounded; color = Colors.purple; break;
      default:
        icon = Icons.notifications_rounded; color = Colors.blueGrey;
    }
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
      child: Icon(icon, size: 12, color: color),
    );
  }

  Widget _buildSystemActions(BuildContext context, WidgetRef ref) {
    final List<Widget> actions = [];
    final l10n = context.l10n;

    switch (notification.type) {
      case NotificationType.CHAT:
      case NotificationType.CHAT_MESSAGE:
        actions.add(_osButton(l10n.reply, () => onTap?.call(), primary: true));
        actions.add(_osButton(l10n.markAsRead, () {
          ref.read(notificationListProvider(null).notifier).markAsRead(notification.notificationId);
        }));
        break;
      case NotificationType.PRODUCT:
      case NotificationType.NEW_PRODUCT:
      case NotificationType.PRODUCT_BACK_IN_STOCK:
        actions.add(_osButton(l10n.buyNow, () => onTap?.call(), primary: true));
        actions.add(_osButton(l10n.viewShop, () => AppNav.openShop(context, notification.shopId ?? '')));
        break;
      case NotificationType.REEL:
      case NotificationType.NEW_REEL:
        actions.add(_osButton(l10n.watchNow, () => onTap?.call(), primary: true));
        break;
      case NotificationType.ORDER:
        actions.add(_osButton(l10n.trackOrder, () => onTap?.call(), primary: true));
        break;
      default:
        actions.add(_osButton(l10n.open, () => onTap?.call(), primary: true));
        actions.add(_osButton(l10n.dismiss, () {
          ref.read(notificationListProvider(null).notifier).deleteNotification(notification.notificationId);
        }));
    }

    return Row(children: actions);
  }

  Widget _osButton(String label, VoidCallback onPressed, {bool primary = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 24),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: primary ? Colors.blue : Colors.blueGrey.withValues(alpha: 0.6),
              letterSpacing: 0.8,
            ),
          ),
        ),
      ),
    );
  }

  void _showLongPressMenu(BuildContext context, WidgetRef ref) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.mark_email_read_outlined),
            title: Text(context.l10n.markAsRead),
            onTap: () {
              ref.read(notificationListProvider(null).notifier).markAsRead(notification.notificationId);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Colors.red),
            title: Text(context.l10n.delete, style: const TextStyle(color: Colors.red)),
            onTap: () {
              ref.read(notificationListProvider(null).notifier).deleteNotification(notification.notificationId);
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _formatTime(BuildContext context, DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    final l10n = context.l10n;
    if (diff.inMinutes < 1) return l10n.justNow;
    if (diff.inMinutes < 60) return l10n.mAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.hAgo(diff.inHours);
    return DateFormat('MMM d', Localizations.localeOf(context).toString()).format(date).toUpperCase();
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        height: 110,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
      ),
    );
  }
}
