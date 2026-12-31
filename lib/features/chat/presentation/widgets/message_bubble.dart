import 'dart:io';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/features/chat/presentation/widgets/chat_ui_components.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/l10n/app_localizations.dart';

enum BubblePosition { top, middle, bottom, single }

class MessageBubble extends StatefulWidget {
  final ChatMessage message;
  final bool isMe;
  final BubblePosition position;
  final Widget? content;
  final ChatMessage? repliedMessage;
  final VoidCallback? onReply;
  final VoidCallback? onReplyTap;
  final bool isHighlighted;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final List<PopupMenuItem<String>>? contextMenuItems;
  final Function(String)? onContextMenuItemSelected;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
    this.position = BubblePosition.single,
    this.content,
    this.repliedMessage,
    this.onReply,
    this.onReplyTap,
    this.isHighlighted = false,
    this.isSelected = false,
    this.isSelectionMode = false,
    this.onTap,
    this.onLongPress,
    this.contextMenuItems,
    this.onContextMenuItemSelected,
  });

  @override
  State<MessageBubble> createState() => _MessageBubbleState();
}

class _MessageBubbleState extends State<MessageBubble>
    with SingleTickerProviderStateMixin {
  late AnimationController _highlightController;
  late Animation<Color?> _highlightAnimation;
  double _swipeOffset = 0;
  bool _hapticTriggered = false;

  @override
  void initState() {
    super.initState();
    _highlightController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _highlightAnimation = ColorTween(
      begin: Colors.transparent,
      end: Colors.amber.withValues(alpha: 0.3),
    ).animate(CurvedAnimation(
      parent: _highlightController,
      curve: Curves.easeInOut,
    ));

    if (widget.isHighlighted) {
      _triggerHighlight();
    }
  }

  @override
  void didUpdateWidget(MessageBubble oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isHighlighted && !oldWidget.isHighlighted) {
      _triggerHighlight();
    }
  }

  void _triggerHighlight() {
    _highlightController.forward().then((_) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) _highlightController.reverse();
      });
    });
  }

  @override
  void dispose() {
    _highlightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: widget.isSelectionMode ? widget.onTap : widget.onTap,
      onHorizontalDragUpdate: widget.isSelectionMode
          ? null
          : (details) {
              if (widget.onReply != null && details.delta.dx > 0) {
                setState(() {
                  _swipeOffset =
                      (_swipeOffset + details.delta.dx).clamp(0, 100);
                  if (_swipeOffset >= 60 && !_hapticTriggered) {
                    HapticFeedback.lightImpact();
                    _hapticTriggered = true;
                  }
                });
              }
            },
      onHorizontalDragEnd: widget.isSelectionMode
          ? null
          : (details) {
              if (_swipeOffset >= 60) {
                widget.onReply?.call();
              }
              setState(() {
                _swipeOffset = 0;
                _hapticTriggered = false;
              });
            },
      onLongPressStart: (details) {
        if (widget.isSelectionMode) {
          widget.onTap?.call();
        } else if (widget.onLongPress != null) {
          widget.onLongPress?.call();
        } else {
          _showContextMenu(context, details.globalPosition);
        }
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (_swipeOffset > 0 && !widget.isSelectionMode)
            Positioned(
              left: -30 + (_swipeOffset * 0.4),
              top: 0,
              bottom: 0,
              child: Opacity(
                opacity: (_swipeOffset / 60).clamp(0, 1),
                child: Icon(
                  Icons.reply_rounded,
                  color: _swipeOffset >= 60
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                ),
              ),
            ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            transform: Matrix4.translationValues(_swipeOffset, 0, 0),
            child: AnimatedBuilder(
              animation: _highlightAnimation,
              builder: (context, child) {
                return Container(
                  color: widget.isSelected
                      ? Colors.blue.withValues(alpha: 0.15)
                      : _highlightAnimation.value,
                  child: child,
                );
              },
              child: Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: _getTopPadding(),
                  bottom: _getBottomPadding(),
                ),
                child: Row(
                  children: [
                    if (widget.isSelectionMode)
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Icon(
                          widget.isSelected
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                          color: widget.isSelected ? Colors.blue : Colors.grey,
                          size: 22,
                        ),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: widget.isMe
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: widget.isMe
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: widget.isMe
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme
                                            .surfaceContainerHighest,
                                    borderRadius: _getBorderRadius(),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (widget.repliedMessage != null)
                                        _buildReplyPreview(theme),
                                      if (widget.message.type ==
                                              MessageType.IMAGE ||
                                          widget.message.type ==
                                              MessageType.VIDEO ||
                                          widget.message.type ==
                                              MessageType.REEL)
                                        _buildMediaContent(theme),
                                      if (widget.message.type ==
                                              MessageType.PRODUCT ||
                                          widget.message.type ==
                                              MessageType.SERVICE ||
                                          widget.message.type ==
                                              MessageType.SHOP ||
                                          widget.message.type ==
                                              MessageType.ORDER)
                                        _buildRichCardPreview(theme),
                                      if (widget.content != null) ...[
                                        widget.content!,
                                        const SizedBox(height: 4),
                                      ],
                                      if (widget.message.content.isNotEmpty)
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: (widget.message.type ==
                                                          MessageType.IMAGE ||
                                                      widget.message.type ==
                                                          MessageType.VIDEO)
                                                  ? 8
                                                  : 0),
                                          child: Text(
                                            widget.message.content,
                                            style: TextStyle(
                                              color: widget.isMe
                                                  ? theme.colorScheme.onPrimary
                                                  : theme.colorScheme.onSurface,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      const SizedBox(height: 2),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            DateFormat('hh:mm a').format(
                                                widget.message.createdAt),
                                            style: TextStyle(
                                              fontSize: 10,
                                              color: widget.isMe
                                                  ? theme.colorScheme.onPrimary
                                                      .withValues(alpha: 0.7)
                                                  : theme.colorScheme
                                                      .onSurfaceVariant
                                                      .withValues(alpha: 0.7),
                                            ),
                                          ),
                                          if (widget.isMe) ...[
                                            const SizedBox(width: 4),
                                            ChatStatusIndicator(
                                              status: widget.message.status,
                                              color: theme.colorScheme.onPrimary
                                                  .withValues(alpha: 0.8),
                                              size: 14,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReplyPreview(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    String? senderName = widget.message.replyToSenderName;
    String? content = widget.message.replyToContent;
    MessageType? type = widget.message.replyToType;

    // Fallback to local message if snapshot is missing
    if (senderName == null && widget.repliedMessage != null) {
      content = widget.repliedMessage!.content;
      type = widget.repliedMessage!.type;
    }

    // If we still have no name, use ID or default
    senderName ??= widget.message.replyToSenderId;
    if (senderName != null && senderName.startsWith('USER_')) {
      senderName = senderName.replaceFirst('USER_', '');
    }
    senderName ??= l10n.profile;

    if (content == null) return const SizedBox.shrink();

    String previewText = content;
    IconData? icon;

    switch (type) {
      case MessageType.IMAGE:
        previewText = l10n.gallery;
        icon = Icons.camera_alt_rounded;
        break;
      case MessageType.VIDEO:
        previewText = l10n.galleryVideo;
        icon = Icons.videocam_rounded;
        break;
      case MessageType.DOCUMENT:
        previewText = l10n.documents;
        icon = Icons.insert_drive_file_rounded;
        break;
      case MessageType.PRODUCT:
        previewText = l10n.addProduct;
        icon = Icons.shopping_bag_rounded;
        break;
      case MessageType.REEL:
        previewText = l10n.reels;
        icon = Icons.video_collection_rounded;
        break;
      case MessageType.ORDER:
        previewText = l10n.orders;
        icon = Icons.receipt_long_rounded;
        break;
      default:
        break;
    }

    return GestureDetector(
      onTap: widget.onReplyTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: (widget.isMe ? Colors.black : theme.colorScheme.surface)
              .withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border(
            left: BorderSide(
                color: widget.isMe
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.primary,
                width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              senderName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: widget.isMe
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.primary,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon,
                      size: 12,
                      color: (widget.isMe
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.onSurfaceVariant)
                          .withValues(alpha: 0.8)),
                  const SizedBox(width: 4),
                ],
                Flexible(
                  child: Text(
                    previewText,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: (widget.isMe
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.onSurfaceVariant)
                          .withValues(alpha: 0.8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaContent(ThemeData theme) {
    final m = widget.message;
    final isImage = m.type == MessageType.IMAGE;
    final isVideo = m.type == MessageType.VIDEO;
    final isReel = m.type == MessageType.REEL;

    if (!isImage && !isVideo && !isReel) return const SizedBox.shrink();

    final url = m.mediaUrl ?? m.localMediaPath;
    if (url == null) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () {
        if (isImage) {
          context.push('/chat/media/image',
              extra: {'url': url, 'messageId': m.id});
        } else if (isVideo) {
          context.push('/chat/media/video',
              extra: {'url': url, 'thumbnail': m.thumbnailUrl});
        } else if (isReel) {
          final reelId = m.referenceId?.trim();
          if (reelId != null && reelId.isNotEmpty) {
            context.push('/reel/${Uri.encodeComponent(reelId)}');
          } else if (m.mediaUrl != null && m.mediaUrl!.startsWith('http')) {
            context.push('/chat/media/video',
                extra: {'url': m.mediaUrl, 'thumbnail': m.thumbnailUrl});
          } else {
            context.go('/reels');
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.65,
          maxHeight: 300,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isMe
                ? theme.colorScheme.onPrimary.withValues(alpha: 0.2)
                : theme.colorScheme.outlineVariant,
            width: 0.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isImage)
              _buildImagePreview(url)
            else
              _buildVideoPreview(url, m.thumbnailUrl),
            if (isVideo || isReel)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
                child: Icon(isReel ? Icons.play_circle_fill : Icons.play_arrow,
                    color: Colors.white, size: 30),
              ),
            if (m.uploadProgress != null &&
                m.uploadProgress! < 0.99 &&
                m.status == MessageStatus.SENDING)
              Container(
                color: Colors.black38,
                child: Center(
                  child: CircularProgressIndicator(
                    value: m.uploadProgress,
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
              ),
            if (isVideo && m.durationSeconds != null)
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _formatDuration(m.durationSeconds!),
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRichCardPreview(ThemeData theme) {
    final m = widget.message;
    if (m.type != MessageType.PRODUCT &&
        m.type != MessageType.SERVICE &&
        m.type != MessageType.SHOP &&
        m.type != MessageType.ORDER) {
      return const SizedBox.shrink();
    }

    final refId = m.referenceId?.trim() ?? '';
    final mediaUrl = m.mediaUrl;
    final isProduct = m.type == MessageType.PRODUCT;
    final isService = m.type == MessageType.SERVICE;
    final isShop = m.type == MessageType.SHOP;
    final isOrder = m.type == MessageType.ORDER;

    IconData cardIcon = Icons.shopping_bag_outlined;
    String badgeText = 'PRODUCT';
    Color badgeColor = Colors.orange.shade700;

    if (isService) {
      cardIcon = Icons.miscellaneous_services_outlined;
      badgeText = 'SERVICE';
      badgeColor = Colors.purple.shade600;
    } else if (isShop) {
      cardIcon = Icons.storefront_outlined;
      badgeText = 'SHOP';
      badgeColor = Colors.blue.shade700;
    } else if (isOrder) {
      cardIcon = Icons.receipt_long_outlined;
      badgeText = 'ORDER';
      badgeColor = Colors.green.shade700;
    }

    return GestureDetector(
      onTap: () {
        if (refId.isEmpty) return;
        if (isProduct) {
          context.push('/product/$refId');
        } else if (isService) {
          context.push('/service/$refId');
        } else if (isShop) {
          context.push('/shop/$refId');
        } else if (isOrder) {
          context.push('/orders/$refId');
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: widget.isMe
              ? Colors.white.withValues(alpha: 0.18)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isMe ? Colors.white30 : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (mediaUrl != null && mediaUrl.startsWith('http'))
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CommonNetworkImage(
                  imageUrl: mediaUrl,
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                  errorWidget: Container(
                    width: 44,
                    height: 44,
                    color: badgeColor.withValues(alpha: 0.2),
                    child: Icon(cardIcon, color: badgeColor, size: 22),
                  ),
                ),
              )
            else
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(cardIcon, color: badgeColor, size: 22),
              ),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      badgeText,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: badgeColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    m.content.isNotEmpty ? m.content : 'Shared $badgeText',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: widget.isMe ? Colors.white : Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              Icons.chevron_right,
              color: widget.isMe ? Colors.white70 : Colors.grey.shade600,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePreview(String url) {
    if (url.startsWith('http')) {
      return CommonNetworkImage(
        imageUrl: url,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      );
    } else {
      return Image.file(
        File(url),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Icon(Icons.broken_image),
        ),
      );
    }
  }

  Widget _buildVideoPreview(String url, String? thumbnailUrl) {
    if (thumbnailUrl != null && thumbnailUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: thumbnailUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, url) => Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
        errorWidget: (context, url, error) => _buildVideoFallback(url),
      );
    }
    return _buildVideoFallback(url);
  }

  Widget _buildVideoFallback(String url) {
    if (url.contains('cloudinary.com') && url.contains('/video/upload/')) {
      final thumbUrl = url
          .replaceAll('/video/upload/', '/video/upload/so_0/')
          .replaceAll(RegExp(r'\.(mp4|mov|webm)$'), '.jpg');
      return CachedNetworkImage(
        imageUrl: thumbUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorWidget: (context, url, error) => Container(
          color: Colors.black87,
          child: const Icon(Icons.videocam, color: Colors.white),
        ),
      );
    }

    return Container(
      color: Colors.black87,
      width: double.infinity,
      height: double.infinity,
      child: const Icon(Icons.videocam, color: Colors.white),
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _showContextMenu(BuildContext context, Offset position) async {
    if (widget.contextMenuItems == null) return;

    HapticFeedback.mediumImpact();

    final result = await showMenu<String>(
      context: context,
      position: RelativeRect.fromLTRB(
          position.dx, position.dy, position.dx, position.dy),
      items: widget.contextMenuItems!,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );

    if (result != null) {
      widget.onContextMenuItemSelected?.call(result);
    }
  }

  double _getTopPadding() {
    switch (widget.position) {
      case BubblePosition.top:
      case BubblePosition.single:
        return 12.0;
      case BubblePosition.middle:
      case BubblePosition.bottom:
        return 2.0;
    }
  }

  double _getBottomPadding() {
    switch (widget.position) {
      case BubblePosition.bottom:
      case BubblePosition.single:
        return 4.0;
      case BubblePosition.top:
      case BubblePosition.middle:
        return 2.0;
    }
  }

  BorderRadius _getBorderRadius() {
    const radius = Radius.circular(18);
    const smallRadius = Radius.circular(4);

    if (widget.isMe) {
      switch (widget.position) {
        case BubblePosition.top:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: radius,
              topRight: radius,
              bottomRight: smallRadius);
        case BubblePosition.middle:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: radius,
              topRight: smallRadius,
              bottomRight: smallRadius);
        case BubblePosition.bottom:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: radius,
              topRight: smallRadius,
              bottomRight: radius);
        case BubblePosition.single:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: radius,
              topRight: radius,
              bottomRight: smallRadius);
      }
    } else {
      switch (widget.position) {
        case BubblePosition.top:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: smallRadius,
              topRight: radius,
              bottomRight: radius);
        case BubblePosition.middle:
          return const BorderRadius.only(
              topLeft: smallRadius,
              bottomLeft: smallRadius,
              topRight: radius,
              bottomRight: radius);
        case BubblePosition.bottom:
          return const BorderRadius.only(
              topLeft: smallRadius,
              bottomLeft: radius,
              topRight: radius,
              bottomRight: radius);
        case BubblePosition.single:
          return const BorderRadius.only(
              topLeft: radius,
              bottomLeft: smallRadius,
              topRight: radius,
              bottomRight: radius);
      }
    }
  }
}
