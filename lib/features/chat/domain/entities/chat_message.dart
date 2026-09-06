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
      chatId: (json['conversationId'] ?? json['chatId'])?.toString(),
      senderId: (json['senderId'] ?? '').toString(),
      receiverId: (json['receiverId'] ?? json['recipientId'] ?? '').toString(),
      content: json['message'] ?? json['text'] ?? json['content'] ?? '',
      type: _parseType(json['messageType'] ?? json['type']),
      status: _parseStatus(json['status'] ?? (json['read'] == true ? 'READ' : 'SENT')),
      createdAt: json['timestamp'] != null 
          ? DateTime.parse(json['timestamp']) 
          : (json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now()),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      mediaUrl: json['mediaUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      fileName: json['fileName'],
      fileSize: json['fileSize'] != null ? (json['fileSize'] as num).toInt() : null,
      mediaWidth: json['mediaWidth'] != null ? (json['mediaWidth'] as num).toInt() : null,
      mediaHeight: json['mediaHeight'] != null ? (json['mediaHeight'] as num).toInt() : null,
      durationSeconds: json['durationSeconds'] != null ? (json['durationSeconds'] as num).toInt() : null,
      localMediaPath: json['localMediaPath'],
      replyToMessageId: json['replyToMessageId']?.toString(),
      replyToContent: (json['replyPreview'] ?? json['replyToContent'])?.toString(),
      replyToSenderName: json['replyToSenderName']?.toString(),
      replyToSenderId: json['replySenderId']?.toString(),
      replyToType: json['replyToType'] != null ? _parseType(json['replyToType']) : null,
      referenceId: json['referenceId']?.toString(),
      referenceType: json['referenceType']?.toString(),
      isEdited: json['isEdited'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'localId': localId,
      'conversationId': chatId,
      'senderId': senderId,
      'receiverId': receiverId,
      'message': content,
      'messageType': type.name,
      'status': status.name,
      'timestamp': createdAt.toIso8601String(),
      'mediaUrl': mediaUrl,
      'thumbnailUrl': thumbnailUrl,
      'fileName': fileName,
      'fileSize': fileSize,
      'mediaWidth': mediaWidth,
      'mediaHeight': mediaHeight,
      'durationSeconds': durationSeconds,
      'localMediaPath': localMediaPath,
      'replyToMessageId': replyToMessageId,
      'replyToContent': replyToContent,
      'replyToSenderName': replyToSenderName,
      'replySenderId': replyToSenderId,
      'replyToType': replyToType?.name,
      'referenceId': referenceId,
      'referenceType': referenceType,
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
