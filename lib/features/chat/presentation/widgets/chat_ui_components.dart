import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';

import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/core/router/route_helpers.dart';

class ChatStatusIndicator extends StatelessWidget {
  final MessageStatus status;
  final Color? color;
  final double size;

  const ChatStatusIndicator({
    super.key,
    required this.status,
    this.color,
    this.size = 16,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.outline;

    switch (status) {
      case MessageStatus.SENDING:
        return SizedBox(
          width: size * 0.8,
          height: size * 0.8,
          child: CircularProgressIndicator(
            strokeWidth: 1.5,
            valueColor: AlwaysStoppedAnimation<Color>(effectiveColor),
          ),
        );
      case MessageStatus.SENT:
        return Icon(Icons.check, size: size, color: effectiveColor);
      case MessageStatus.DELIVERED:
        return Icon(Icons.done_all, size: size, color: effectiveColor);
      case MessageStatus.READ:
        return Icon(Icons.done_all, size: size, color: Colors.blue);
      case MessageStatus.FAILED:
        return Icon(Icons.error_outline,
            size: size, color: Theme.of(context).colorScheme.error);
    }
  }
}

class ChatDateSeparator extends StatelessWidget {
  final DateTime date;

  const ChatDateSeparator({super.key, required this.date});

  String _formatDate(BuildContext context, DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(date.year, date.month, date.day);

    if (dateToCheck == today) return context.l10n.today;
    if (dateToCheck == yesterday) return context.l10n.yesterday;
    if (now.difference(dateToCheck).inDays < 7)
      return DateFormat('EEEE', Localizations.localeOf(context).toString())
          .format(date);
    return DateFormat(
            'MMMM d, yyyy', Localizations.localeOf(context).toString())
        .format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest
              .withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          _formatDate(context, date),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class ChatEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const ChatEmptyState({
    super.key,
    this.title = '',
    this.subtitle = '',
    this.icon = Icons.chat_bubble_outline_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final displayTitle = title.isEmpty ? l10n.noMessagesYet : title;
    final displaySubtitle =
        subtitle.isEmpty ? l10n.startConversation : subtitle;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 80, color: Theme.of(context).colorScheme.outlineVariant),
            const SizedBox(height: 24),
            Text(
              displayTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              displaySubtitle,
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class ChatLoadingSkeleton extends StatelessWidget {
  const ChatLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor:
                  Theme.of(context).colorScheme.surfaceContainerHighest,
              radius: 28,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 16,
                    width: 120,
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShareCard extends ConsumerWidget {
  final String referenceId;
  final String referenceType;
  final String? title;
  final String? imageUrl;
  final String? subtitle;
  final VoidCallback? onTap;
  final bool isMe;

  const ShareCard({
    super.key,
    required this.referenceId,
    required this.referenceType,
    this.title,
    this.imageUrl,
    this.subtitle,
    this.onTap,
    this.isMe = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final asyncData = ref
        .watch(shareCardDataProvider((id: referenceId, type: referenceType)));

    return asyncData.when(
      data: (data) => _buildCard(context, theme, data),
      loading: () => _buildSkeleton(theme),
      error: (_, __) =>
          _buildCard(context, theme, {}), // Fallback to basic info
    );
  }

  Widget _buildSkeleton(ThemeData theme) {
    return Container(
      width: 240,
      height: 180,
      decoration: BoxDecoration(
        color: isMe
            ? Colors.black.withValues(alpha: 0.1)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant, width: 0.5),
      ),
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }

  String _getLocalizedSubtitle(
      BuildContext context, String type, dynamic value) {
    final l10n = context.l10n;
    final valStr = value.toString();
    if (type.toUpperCase() == 'ORDER') {
      switch (valStr.toUpperCase()) {
        case 'REQUESTED':
          return l10n.orderRequested;
        case 'ACCEPTED':
          return l10n.orderAccepted;
        case 'PREPARING':
          return l10n.orderPreparing;
        case 'READY':
          return l10n.orderReady;
        case 'DELIVERED':
          return l10n.orderDelivered;
        case 'CANCELLED':
          return l10n.orderCancelled;
        case 'REJECTED':
          return l10n.orderRejected;
        default:
          return valStr;
      }
    }
    // Handle currency/price
    if (valStr.contains('₹')) {
      return valStr; // Already has symbol, but we could localize symbol too
    }
    return valStr;
  }

  Widget _buildCard(
      BuildContext context, ThemeData theme, Map<String, dynamic> data) {
    final l10n = context.l10n;
    final displayTitle = data['name'] ??
        data['title'] ??
        title ??
        '${l10n.viewShop} $referenceType';
    final displayImage = data['imageUrl'] ?? data['image'] ?? imageUrl;

    String? displaySubtitle;
    if (referenceType.toUpperCase() == 'ORDER') {
      displaySubtitle = data['status']?.toString().toUpperCase() ?? 'PENDING';
    } else {
      displaySubtitle = data['price'] != null
          ? '₹${data['price']}'
          : (data['description'] ?? subtitle);
    }

    final cardColor =
        isMe ? Colors.black.withValues(alpha: 0.1) : theme.colorScheme.surface;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 240),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isMe
                ? theme.colorScheme.onPrimary.withValues(alpha: 0.2)
                : theme.colorScheme.outlineVariant,
            width: 0.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (displayImage != null && displayImage.isNotEmpty)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: CommonNetworkImage(
                  imageUrl: displayImage,
                  fit: BoxFit.cover,
                  errorWidget: Container(
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Icon(
                      _getIconForType(referenceType),
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _getIconForType(referenceType),
                        size: 14,
                        color: isMe
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        ModelTypeTranslator.translate(context, referenceType)
                            .toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                          color: isMe
                              ? theme.colorScheme.onPrimary
                                  .withValues(alpha: 0.7)
                              : theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    displayTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isMe
                          ? theme.colorScheme.onPrimary
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  if (displaySubtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      _getLocalizedSubtitle(
                          context, referenceType, displaySubtitle),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: isMe
                            ? theme.colorScheme.onPrimary.withValues(alpha: 0.7)
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (data.isNotEmpty) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: UniversalShopPreviewCard(
                  shopId: (referenceType.toUpperCase() == 'SHOP'
                          ? referenceId
                          : (data['shopId'] ??
                              data['shop']?['shopId'] ??
                              data['channel']?['email'] ??
                              ''))
                      .toString(),
                  compact: true,
                ),
              ),
              _buildActions(context, theme, data),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActions(
      BuildContext context, ThemeData theme, Map<String, dynamic> data) {
    final type = referenceType.toUpperCase();
    final shopId = (type == 'SHOP'
            ? referenceId
            : (data['shopId'] ?? data['shop']?['shopId'] ?? ''))
        .toString();
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => AppNav.openShop(context, shopId),
              style: OutlinedButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                textStyle:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
              ),
              child: Text(l10n.viewShop),
            ),
          ),
          const SizedBox(width: 8),
          if (type == 'PRODUCT' || type == 'SERVICE')
            Expanded(
              child: ElevatedButton(
                onPressed: () => onTap?.call(),
                style: ElevatedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  textStyle: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold),
                ),
                child: Text(
                    type == 'PRODUCT' ? l10n.buyProduct : l10n.bookService),
              ),
            ),
          if (type == 'REEL')
            Expanded(
              child: ElevatedButton(
                onPressed: () => onTap?.call(),
                style: ElevatedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  textStyle: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold),
                ),
                child: Text(l10n.viewReel),
              ),
            ),
        ],
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type.toUpperCase()) {
      case 'PRODUCT':
        return Icons.shopping_bag_rounded;
      case 'SERVICE':
        return Icons.build_rounded;
      case 'REEL':
        return Icons.play_circle_fill_rounded;
      case 'SHOP':
        return Icons.storefront_rounded;
      case 'ORDER':
        return Icons.receipt_long_rounded;
      default:
        return Icons.link_rounded;
    }
  }
}

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) => _Dot(index: index)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  final int index;
  const _Dot({required this.index});

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _controller.reverse();
        if (status == AnimationStatus.dismissed) _controller.forward();
      });

    Future.delayed(Duration(milliseconds: widget.index * 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          height: 6,
          width: 6,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.3 + (_controller.value * 0.7),
                ),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}
