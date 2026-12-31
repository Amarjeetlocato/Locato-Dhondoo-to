import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/l10n/app_localizations.dart';

class ChatComposer extends StatefulWidget {
  final Function(String) onSend;
  final VoidCallback? onAttach;
  final ChatMessage? replyingTo;
  final VoidCallback? onCancelReply;
  final Function(bool)? onTyping;
  final Widget? attachmentPreview;
  final bool canSendWithoutText;

  const ChatComposer({
    super.key,
    required this.onSend,
    this.onAttach,
    this.replyingTo,
    this.onCancelReply,
    this.onTyping,
    this.attachmentPreview,
    this.canSendWithoutText = false,
  });

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  bool _hasText = false;
  Timer? _typingTimer;
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTextChanged);
  }

  @override
  void didUpdateWidget(ChatComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.replyingTo != null && oldWidget.replyingTo == null) {
      _focusNode.requestFocus();
    }
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _controller.removeListener(_handleTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChanged() {
    final text = _controller.text;
    final hasText = text.trim().isNotEmpty;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }

    if (widget.onTyping != null) {
      if (!_isTyping && text.isNotEmpty) {
        _isTyping = true;
        widget.onTyping!(true);
      }

      _typingTimer?.cancel();
      _typingTimer = Timer(const Duration(seconds: 2), () {
        if (_isTyping) {
          _isTyping = false;
          widget.onTyping!(false);
        }
      });
    }
  }

  void _onSend() {
    final text = _controller.text.trim();
    if (text.isNotEmpty || widget.canSendWithoutText) {
      widget.onSend(text);
      _controller.clear();
      _isTyping = false;
      _typingTimer?.cancel();
      widget.onTyping?.call(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final canSend = _hasText || widget.canSendWithoutText;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.replyingTo != null) _buildReplyPreview(theme),
        if (widget.attachmentPreview != null) widget.attachmentPreview!,
        Container(
          padding: EdgeInsets.only(
            left: 8,
            right: 8,
            top: 8,
            bottom: MediaQuery.of(context).padding.bottom + 8,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: AutoSemantics(
                    hint: 'chat_message_input',
                    isTextField: true,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: 5,
                      minLines: 1,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: '${l10n.messages}...',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              AnimatedScale(
                duration: const Duration(milliseconds: 200),
                scale: canSend ? 1.0 : 0.8,
                child: AutoSemantics(
                  label: 'send_chat_message_button',
                  isButton: true,
                  child: IconButton(
                    onPressed: canSend ? _onSend : null,
                    icon: Icon(
                      Icons.send_rounded,
                      color: canSend
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.38),
                    ),
                    padding: const EdgeInsets.all(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReplyPreview(ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    String previewText = widget.replyingTo!.content;
    IconData? icon;

    switch (widget.replyingTo!.type) {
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

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
            top: BorderSide(
                color: theme.colorScheme.outlineVariant, width: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 32,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.replyingTo,
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                Row(
                  children: [
                    if (icon != null) ...[
                      Icon(icon,
                          size: 14, color: theme.colorScheme.onSurfaceVariant),
                      const SizedBox(width: 4),
                    ],
                    Expanded(
                      child: Text(
                        previewText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: widget.onCancelReply,
            icon: const Icon(Icons.close_rounded, size: 20),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}
