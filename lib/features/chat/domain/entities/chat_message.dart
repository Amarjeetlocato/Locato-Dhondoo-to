import 'package:locato/features/chat/domain/entities/message_enums.dart';

class ChatMessage {
  final String id;
  final String? localId;
  final String? chatId;
  final String senderId;
  final String receiverId;
  final String content;
  final MessageType type;
  final MessageStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? mediaUrl;
  final String? thumbnailUrl;
  final String? fileName;
  final int? fileSize;
  final int? mediaWidth;
  final int? mediaHeight;
  final int? durationSeconds;
  final String? localMediaPath; // For optimistic UI preview
  final String? replyToMessageId;
  final String? replyToContent;
  final String? replyToSenderName;
  final String? replyToSenderId;
  final MessageType? replyToType;
  final String? referenceId;
  final String? referenceType;
  final bool isEdited;
  final bool isDeleted;
  final double? uploadProgress; // For media upload progress

  ChatMessage({
    required this.id,
    this.localId,
    this.chatId,
    required this.senderId,
    required this.receiverId,
    required this.content,
    this.type = MessageType.TEXT,
    this.status = MessageStatus.SENT,
    required this.createdAt,
    this.updatedAt,
    this.mediaUrl,
    this.thumbnailUrl,
    this.fileName,
    this.fileSize,
    this.mediaWidth,
    this.mediaHeight,
    this.durationSeconds,
    this.localMediaPath,
    this.replyToMessageId,
    this.replyToContent,
    this.replyToSenderName,
    this.replyToSenderId,
    this.replyToType,
    this.referenceId,
    this.referenceType,
    this.isEdited = false,
    this.isDeleted = false,
    this.uploadProgress,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: (json['id'] ?? '').toString(),
      localId: json['localId']?.toString(),
      chatId: (json['conversationId'] ?? json['chatId'] ?? json['conversation_id'])?.toString(),
      senderId: (json['senderId'] ?? json['sender_id'] ?? '').toString(),
      receiverId: (json['receiverId'] ?? json['receiver_id'] ?? json['recipientId'] ?? '').toString(),
      content: (json['text'] ?? json['content'] ?? json['message'])?.toString() ?? '',
      type: _parseType(json['messageType'] ?? json['type']),
      status: _parseStatus(json['status'] ?? (json['isRead'] == true || json['read'] == true ? 'READ' : 'SENT')),
      createdAt: _parseDateTime(json['timestamp'] ?? json['createdAt'] ?? json['created_at']),
      updatedAt: _parseNullableDateTime(json['updatedAt'] ?? json['updated_at']),
      mediaUrl: (json['mediaUrl'] ?? json['media_url'])?.toString(),
      thumbnailUrl: (json['thumbnailUrl'] ?? json['thumbnail_url'])?.toString(),
      fileName: (json['fileName'] ?? json['file_name'])?.toString(),
      fileSize: json['fileSize'] != null ? (json['fileSize'] as num).toInt() : null,
      mediaWidth: json['mediaWidth'] != null ? (json['mediaWidth'] as num).toInt() : null,
      mediaHeight: json['mediaHeight'] != null ? (json['mediaHeight'] as num).toInt() : null,
      durationSeconds: json['durationSeconds'] != null ? (json['durationSeconds'] as num).toInt() : null,
      localMediaPath: json['localMediaPath']?.toString(),
      replyToMessageId: (json['replyToMessageId'] ?? json['reply_to_message_id'])?.toString(),
      replyToContent: (json['replyPreview'] ?? json['reply_preview'] ?? json['replyToContent'])?.toString(),
      replyToSenderName: (json['replyToSenderName'] ?? json['reply_to_sender_name'])?.toString(),
      replyToSenderId: (json['replySenderId'] ?? json['reply_sender_id'])?.toString(),
      replyToType: json['replyToType'] != null ? _parseType(json['replyToType']) : null,
      referenceId: (json['referenceId'] ?? json['reference_id'])?.toString(),
      referenceType: (json['referenceType'] ?? json['reference_type'])?.toString(),
      isEdited: json['isEdited'] ?? json['is_edited'] ?? false,
      isDeleted: json['isDeleted'] ?? json['is_deleted'] ?? false,
    );
  }

  static MessageType _parseType(dynamic value) {
    if (value == null) return MessageType.TEXT;
    final val = value.toString().toUpperCase();
    return MessageType.values.firstWhere(
      (e) => e.name == val,
      orElse: () => MessageType.TEXT,
    );
  }

  static MessageStatus _parseStatus(dynamic value) {
    if (value == null) return MessageStatus.SENT;
    final val = value.toString().toUpperCase();
    return MessageStatus.values.firstWhere(
      (e) => e.name == val,
      orElse: () => MessageStatus.SENT,
    );
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is DateTime) return value.toLocal();
    if (value is int) {
      // Unix timestamp (seconds or milliseconds)
      if (value < 10000000000) {
        return DateTime.fromMillisecondsSinceEpoch(value * 1000).toLocal();
      }
      return DateTime.fromMillisecondsSinceEpoch(value).toLocal();
    }
    final str = value.toString().trim();
    if (str.isEmpty) return DateTime.now();
    try {
      final parsed = DateTime.tryParse(str);
      if (parsed != null) {
        // If the string doesn't specify 'Z' or offset, it was sent as UTC from backend LocalDateTime
        if (!str.endsWith('Z') && !RegExp(r'[+-]\d\d:?\d\d$').hasMatch(str)) {
          return DateTime.utc(
            parsed.year,
            parsed.month,
            parsed.day,
            parsed.hour,
            parsed.minute,
            parsed.second,
            parsed.millisecond,
            parsed.microsecond,
          ).toLocal();
        }
        return parsed.toLocal();
      }
    } catch (_) {}
    return DateTime.now();
  }

  static DateTime? _parseNullableDateTime(dynamic value) {
    if (value == null) return null;
    return _parseDateTime(value);
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      if (localId != null) 'localId': localId,
      if (chatId != null) 'conversationId': chatId,
      'senderId': senderId,
      'receiverId': receiverId,
      'text': content,
      'content': content,
      'message': content,
      'messageType': type.name,
      'status': status.name,
      'timestamp': createdAt.toIso8601String(),
      'isRead': status == MessageStatus.READ,
      if (mediaUrl != null) 'mediaUrl': mediaUrl,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      if (fileName != null) 'fileName': fileName,
      if (fileSize != null) 'fileSize': fileSize,
      if (mediaWidth != null) 'mediaWidth': mediaWidth,
      if (mediaHeight != null) 'mediaHeight': mediaHeight,
      if (durationSeconds != null) 'durationSeconds': durationSeconds,
      if (localMediaPath != null) 'localMediaPath': localMediaPath,
      if (replyToMessageId != null) 'replyToMessageId': replyToMessageId,
      if (replyToContent != null) ...{
        'replyPreview': replyToContent,
        'replyToContent': replyToContent,
      },
      if (replyToSenderName != null) 'replyToSenderName': replyToSenderName,
      if (replyToSenderId != null) 'replySenderId': replyToSenderId,
      if (replyToType != null) 'replyToType': replyToType!.name,
      if (referenceId != null) 'referenceId': referenceId,
      if (referenceType != null) 'referenceType': referenceType,
      'isEdited': isEdited,
      'isDeleted': isDeleted,
    };
  }

  ChatMessage copyWith({
    String? id,
    String? localId,
    String? chatId,
    String? senderId,
    String? receiverId,
    String? content,
    MessageType? type,
    MessageStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? mediaUrl,
    String? thumbnailUrl,
    String? fileName,
    int? fileSize,
    int? mediaWidth,
    int? mediaHeight,
    int? durationSeconds,
    String? localMediaPath,
    String? replyToMessageId,
    String? replyToContent,
    String? replyToSenderName,
    String? replyToSenderId,
    MessageType? replyToType,
    String? referenceId,
    String? referenceType,
    bool? isEdited,
    bool? isDeleted,
    double? uploadProgress,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      localId: localId ?? this.localId,
      chatId: chatId ?? this.chatId,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      type: type ?? this.type,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      fileName: fileName ?? this.fileName,
      fileSize: fileSize ?? this.fileSize,
      mediaWidth: mediaWidth ?? this.mediaWidth,
      mediaHeight: mediaHeight ?? this.mediaHeight,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      localMediaPath: localMediaPath ?? this.localMediaPath,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      replyToContent: replyToContent ?? this.replyToContent,
      replyToSenderName: replyToSenderName ?? this.replyToSenderName,
      replyToSenderId: replyToSenderId ?? this.replyToSenderId,
      replyToType: replyToType ?? this.replyToType,
      referenceId: referenceId ?? this.referenceId,
      referenceType: referenceType ?? this.referenceType,
      isEdited: isEdited ?? this.isEdited,
      isDeleted: isDeleted ?? this.isDeleted,
      uploadProgress: uploadProgress ?? this.uploadProgress,
    );
  }
}
