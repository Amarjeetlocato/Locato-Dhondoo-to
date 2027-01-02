import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_type.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart'
    hide NotificationModel;
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';

import 'notification_translator.dart';

class NotificationCardFactory extends ConsumerWidget {
  final NotificationModel notification;
  final NotificationType? listType;
  final VoidCallback? onTap;

  const NotificationCardFactory({
    super.key,
    required this.notification,
    this.listType,
    this.onTap,
  });

  static Widget shimmer(BuildContext context) {
    return const _LoadingCard();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OSStyleNotificationCard(
      notification: notification,
      listType: listType,
      onTap: onTap,
    );
  }
}

class OSStyleNotificationCard extends ConsumerWidget {
  final NotificationModel notification;
  final NotificationType? listType;
  final VoidCallback? onTap;

  const OSStyleNotificationCard({
    super.key,
    required this.notification,
    this.listType,
    this.onTap,
  });

  NotificationType get _effectiveType =>
      NotificationType.fromString(notification.type.name);

  Map<String, dynamic> get _metadata {
    if (notification.metadataJson == null ||
        notification.metadataJson!.isEmpty) {
      return {};
    }
    try {
      return Map<String, dynamic>.from(jsonDecode(notification.metadataJson!));
    } catch (_) {
      return {};
    }
  }

  String? _resolvePreviewShopId() {
    if (_effectiveType.isVerification ||
        notification.targetType?.toUpperCase() == 'BUSINESS_VERIFICATION' ||
        _effectiveType.isOrder ||
        notification.title.toLowerCase().contains('deleted')) {
      return null;
    }

    final meta = _metadata;
    final metaBId =
        meta['businessId']?.toString() ?? meta['shopId']?.toString();
    if (metaBId != null && metaBId.isNotEmpty) {
      return metaBId;
    }

    final tid = notification.targetId;
    if (tid != null && tid.startsWith('BUSINESS_')) {
      return tid;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isUnread = !notification.isRead;
    final isDark = theme.brightness == Brightness.dark;
    final previewShopId = _resolvePreviewShopId();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isUnread
            ? (isDark
                ? Colors.blueGrey.withValues(alpha: 0.15)
                : Colors.blue.withValues(alpha: 0.05))
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isUnread
              ? theme.colorScheme.primary.withValues(alpha: 0.2)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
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
                // 1. OS Header: Avatar/Icon | App Name • Time
                Row(
                  children: [
                    _buildAvatarOrTypeIcon(),
                    const SizedBox(width: 8),
                    Text(
                      'DHONDOO TO • ${_formatTime(context, notification.createdAt)}',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w900,
                        color: theme.colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.6),
                      ),
                    ),
                    const Spacer(),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.4),
                    ),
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
                            NotificationTranslator.getTitle(
                                context, notification),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  isUnread ? FontWeight.w900 : FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            NotificationTranslator.getMessage(
                                context, notification),
                            style: TextStyle(
                              fontSize: 14,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.7),
                              height: 1.3,
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    // Large Thumbnail on right (System Style)
                    if (notification.imageUrl != null &&
                        notification.imageUrl!.isNotEmpty)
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

                // 3. Conditional: Shop Identity Component
                if (previewShopId != null) ...[
                  const SizedBox(height: 16),
                  UniversalShopPreviewCard(
                      shopId: previewShopId, compact: true),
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

  Widget _buildAvatarOrTypeIcon() {
    final meta = _metadata;
    final bId = meta['businessId'] ??
        meta['shopId'] ??
        (notification.targetId != null &&
                notification.targetId!.startsWith('BUSINESS_')
            ? notification.targetId
            : null);
    final logo = notification.imageUrl ??
        meta['businessLogoUrl'] ??
        meta['logoUrl'] ??
        meta['avatarUrl'];
    final bName = meta['businessName'] ?? meta['shopName'];

    if (bId != null && bId.toString().isNotEmpty) {
      return BusinessAvatarWidget(
        shopId: bId.toString(),
        shopName: bName?.toString(),
        logoUrl: logo?.toString(),
        radius: 12,
        showName: false,
        showStatusRing: true,
        showDistanceAndStatus: false,
      );
    }

    final cId = meta['customerId'] ??
        meta['userId'] ??
        meta['senderId'] ??
        (notification.targetId != null &&
                (notification.targetId!.startsWith('USER_') ||
                    notification.targetId!.startsWith('CUSTOMER_'))
            ? notification.targetId
            : null);

    if (_effectiveType.isChat || (cId != null && cId.toString().isNotEmpty)) {
      if (logo != null && logo.toString().isNotEmpty) {
        return CommonCircleAvatar(
          logo.toString(),
          radius: 12,
        );
      }
      return const CustomerAvatarWidget(
        radius: 12,
        showName: false,
        showBadge: false,
      );
    }

    return _buildTypeIcon();
  }

  Widget _buildTypeIcon() {
    IconData icon;
    Color color;
    final effective = _effectiveType;

    if (effective == NotificationType.BUSINESS_VERIFICATION ||
        notification.targetType?.toUpperCase() == 'BUSINESS_VERIFICATION') {
      icon = Icons.verified_user_rounded;
      color = Colors.teal;
    } else if (effective.isOrder) {
      if (effective == NotificationType.ORDER_CANCELLED ||
          effective == NotificationType.ORDER_REJECTED) {
        icon = Icons.cancel_rounded;
        color = Colors.redAccent;
      } else if (effective == NotificationType.ORDER_DELIVERED ||
          effective == NotificationType.ORDER_COMPLETED) {
        icon = Icons.check_circle_rounded;
        color = Colors.green;
      } else {
        icon = Icons.shopping_bag_rounded;
        color = Colors.blue;
      }
    } else if (effective.isChat) {
      icon = Icons.chat_bubble_rounded;
      color = Colors.green;
    } else if (effective.isProduct) {
      icon = Icons.inventory_2_rounded;
      color = Colors.orange;
    } else if (effective.isService) {
      icon = Icons.home_repair_service_rounded;
      color = Colors.deepPurple;
    } else if (effective.isReel) {
      icon = Icons.play_circle_filled_rounded;
      color = Colors.pink;
    } else if (effective == NotificationType.FOLLOW) {
      icon = Icons.person_add_alt_1_rounded;
      color = Colors.indigo;
    } else if (effective.isShop) {
      icon = Icons.store_rounded;
      color = Colors.purple;
    } else if (effective == NotificationType.PROMOTION) {
      icon = Icons.local_offer_rounded;
      color = Colors.amber;
    } else if (effective == NotificationType.ADMIN) {
      icon = Icons.admin_panel_settings_rounded;
      color = Colors.red;
    } else {
      icon = Icons.notifications_rounded;
      color = Colors.blueGrey;
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 12, color: color),
    );
  }

  Widget _buildSystemActions(BuildContext context, WidgetRef ref) {
    final List<Widget> actions = [];
    final l10n = context.l10n;
    final effective = _effectiveType;

    if (effective == NotificationType.BUSINESS_VERIFICATION ||
        notification.targetType?.toUpperCase() == 'BUSINESS_VERIFICATION') {
      actions.add(_osButton(l10n.open, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else if (effective.isChat) {
      actions.add(_osButton(l10n.reply, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else if (effective.isProduct) {
      actions.add(_osButton(l10n.buyNow, () => onTap?.call(), primary: true));
      if (notification.targetId != null &&
          notification.targetId!.startsWith('BUSINESS_')) {
        actions.add(_osButton(
          l10n.viewShop,
          () => AppNav.openShop(context, notification.targetId!),
        ));
      }
    } else if (effective.isService) {
      actions.add(_osButton(l10n.open, () => onTap?.call(), primary: true));
      if (notification.targetId != null &&
          notification.targetId!.startsWith('BUSINESS_')) {
        actions.add(_osButton(
          l10n.viewShop,
          () => AppNav.openShop(context, notification.targetId!),
        ));
      }
    } else if (effective.isReel) {
      actions.add(_osButton(l10n.watchNow, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else if (effective.isOrder) {
      actions
          .add(_osButton(l10n.trackOrder, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else if (effective == NotificationType.FOLLOW) {
      final hasShopTarget = (notification.targetId != null &&
          notification.targetId!.startsWith('BUSINESS_'));
      actions.add(_osButton(
        hasShopTarget ? l10n.viewShop : l10n.open,
        () => onTap?.call(),
        primary: true,
      ));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else if (effective.isShop) {
      actions.add(_osButton(l10n.viewShop, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.markAsRead, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .markAsRead(notification.notificationId);
      }));
    } else {
      actions.add(_osButton(l10n.open, () => onTap?.call(), primary: true));
      actions.add(_osButton(l10n.dismiss, () {
        ref
            .read(notificationListProvider(listType).notifier)
            .deleteNotification(notification.notificationId);
      }));
    }

    return Row(children: actions);
  }

  Widget _osButton(String label, VoidCallback onPressed,
      {bool primary = false}) {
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
              color: primary
                  ? Colors.blue
                  : Colors.blueGrey.withValues(alpha: 0.6),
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
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.mark_email_read_outlined),
            title: Text(context.l10n.markAsRead),
            onTap: () {
              ref
                  .read(notificationListProvider(listType).notifier)
                  .markAsRead(notification.notificationId);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline, color: Colors.red),
            title: Text(
              context.l10n.delete,
              style: const TextStyle(color: Colors.red),
            ),
            onTap: () {
              ref
                  .read(notificationListProvider(listType).notifier)
                  .deleteNotification(notification.notificationId);
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _formatTime(BuildContext context, DateTime date) {
    final localDate = date.toLocal();
    final now = DateTime.now();
    final diff = now.difference(localDate);
    final l10n = context.l10n;
    if (diff.isNegative || diff.inMinutes < 1) return l10n.justNow;
    if (diff.inMinutes < 60) return l10n.mAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.hAgo(diff.inHours);
    return DateFormat('MMM d', Localizations.localeOf(context).toString())
        .format(localDate)
        .toUpperCase();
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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
      ),
    );
  }
}
