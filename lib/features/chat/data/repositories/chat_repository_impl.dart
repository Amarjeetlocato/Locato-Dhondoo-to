import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/domain/repositories/chat_repository.dart';
import 'package:locato/features/chat/data/services/chat_api_service.dart';
import 'package:locato/features/chat/data/services/chat_socket_service.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(
    ref.read(chatApiServiceProvider),
    ref.read(chatSocketServiceProvider),
  );
});

class ChatRepositoryImpl implements ChatRepository {
  final ChatApiService _apiService;
  final ChatSocketService _socketService;

  ChatRepositoryImpl(this._apiService, this._socketService);

  @override
  Future<List<Conversation>> getConversations(String userId, {String? email}) {
    return _apiService.getConversations(userId, email: email);
  }

  @override
  Future<List<ChatMessage>> getMessages(String conversationId, {int page = 0}) {
    return _apiService.getMessages(conversationId, page: page);
  }

  @override
  Future<void> deleteConversation(String conversationId, {String? otherUserId, String? currentUserId}) {
    return _apiService.deleteConversation(conversationId, otherUserId: otherUserId, currentUserId: currentUserId);
  }

  @override
  Future<void> deleteMessage(String messageId, {String? conversationId}) {
    return _apiService.deleteMessage(messageId, conversationId: conversationId);
  }

  @override
  void initSocket(String userId, {String? token}) {
    _socketService.init(userId, token: token);
  }

  @override
  void sendMessage(Map<String, dynamic> data) async {
    final senderId = data['senderId']?.toString() ?? '';
    final receiverId = data['receiverId']?.toString() ?? '';
    
    debugPrint("===== FINAL SEND VALIDATION (sendMessage) =====");
    debugPrint("senderId=$senderId");
    debugPrint("receiverId=$receiverId");

    final bool isInvalid = senderId == "USER" || 
                          receiverId == "USER" || 
                          RegExp(r'USER_.*USER_').hasMatch(senderId) || 
                          RegExp(r'USER_.*USER_').hasMatch(receiverId);

    if (isInvalid) {
      debugPrint("🚨 BLOCKED INVALID CHAT REQUEST: sendMessage");
      return;
    }

    debugPrint("===== SEND MESSAGE (Repository) =====");
    debugPrint("FINAL PAYLOAD: $data");
    
    // Send via socket if connected, otherwise try REST API fallback safely
    if (_socketService.isConnected) {
      _socketService.sendMessage(data);
    } else {
      try {
        await _apiService.sendMessage(data);
      } catch (e) {
        debugPrint("⚠️ [CHAT REPO] REST message send failed ($e)");
        if (_socketService.isConnected) {
          _socketService.sendMessage(data);
        }
      }
    }
  }

  @override
  void sendTyping(String senderId, String receiverId, bool typing, {String? conversationId}) {
    debugPrint("===== FINAL SEND VALIDATION (sendTyping) =====");
    debugPrint("senderId=$senderId");
    debugPrint("receiverId=$receiverId");

    final bool isInvalid = senderId == "USER" || 
                          receiverId == "USER" || 
                          RegExp(r'USER_.*USER_').hasMatch(senderId) || 
                          RegExp(r'USER_.*USER_').hasMatch(receiverId);

    if (isInvalid) {
      debugPrint("🚨 BLOCKED INVALID CHAT REQUEST: sendTyping");
      return;
    }

    debugPrint("===== SEND TYPING (Repository) =====");
    debugPrint("senderId: $senderId, receiverId: $receiverId, typing: $typing, conversationId: $conversationId");
    
    _socketService.sendTyping({
      'senderId': senderId,
      'receiverId': receiverId,
      'typing': typing,
      'isTyping': typing,
      if (conversationId != null) 'conversationId': conversationId,
    });
  }

  @override
  void sendStatus(String messageId, String receiverId, String status) {
    debugPrint("===== FINAL SEND VALIDATION (sendStatus) =====");
    debugPrint("receiverId=$receiverId");

    final bool isInvalid = receiverId == "USER" || 
                          RegExp(r'USER_.*USER_').hasMatch(receiverId);

    if (isInvalid) {
      debugPrint("🚨 BLOCKED INVALID CHAT REQUEST: sendStatus");
      return;
    }

    debugPrint("===== SEND STATUS (Repository) =====");
    debugPrint("messageId: $messageId, receiverId: $receiverId, status: $status");

    _socketService.sendStatus({
      'messageId': messageId,
      'receiverId': receiverId,
      'status': status,
    });
  }

  @override
  void sendPresence(String userId, String receiverId, bool online) {
    _socketService.sendPresence({
      'userId': userId,
      'senderId': userId,
      'receiverId': receiverId,
      'online': online,
      'status': online ? 'ONLINE' : 'OFFLINE',
    });
  }

  @override
  Stream<ChatMessage> get messageStream => _socketService.messageStream;

  @override
  Stream<Map<String, dynamic>> get typingStream => _socketService.typingStream;

  @override
  Stream<Map<String, dynamic>> get statusStream => _socketService.statusStream;

  @override
  Stream<bool> get connectionStream => _socketService.connectionStream;
}
