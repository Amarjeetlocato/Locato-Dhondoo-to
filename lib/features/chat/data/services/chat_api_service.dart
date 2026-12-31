import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';

final chatApiServiceProvider = Provider<ChatApiService>((ref) {
  return ChatApiService(ref.read(authDioProvider));
});

class ChatApiService {
  final Dio _dio;

  ChatApiService(this._dio);

  /// Matches Java Backend ConversationController GET /api/chat/conversations/user/{userId}
  Future<List<Conversation>> getConversations(String userId,
      {String? email}) async {
    if (userId.isEmpty || userId == 'null') return [];

    final response = await _dio.get('/api/chat/conversations/user/$userId');
    final List data = _extractList(response.data);

    return data
        .map((e) => Conversation.fromJson(
              Map<String, dynamic>.from(e as Map),
              currentUserId: userId,
              currentUserEmail: email,
            ))
        .toList();
  }

  /// Matches Java Backend MessageController GET /api/chat/conversations/{conversationId}/messages
  Future<List<ChatMessage>> getMessages(String conversationId,
      {int page = 0, int size = 50}) async {
    if (conversationId.isEmpty || conversationId == 'null') return [];

    final response = await _dio.get(
      '/api/chat/conversations/$conversationId/messages',
      queryParameters: {
        'page': page,
        'size': size,
      },
    );

    final List data = _extractList(response.data);
    return data
        .map((e) => ChatMessage.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  /// Matches Java Backend MessageController POST /api/chat/messages
  Future<ChatMessage> sendMessage(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/chat/messages', data: data);
    final raw = response.data;
    final map = raw is Map && raw.containsKey('data') && raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : Map<String, dynamic>.from(raw as Map);
    return ChatMessage.fromJson(map);
  }

  /// Matches Java Backend ConversationController DELETE /api/chat/conversations/{conversationId}
  Future<void> deleteConversation(String conversationId,
      {String? otherUserId, String? currentUserId}) async {
    if (conversationId.isEmpty || conversationId == 'null') return;
    try {
      await _dio.delete('/api/chat/conversations/$conversationId');
    } catch (e) {
      debugPrint('⚠️ [CHAT API] deleteConversation note: $e');
    }
  }

  /// Matches Java Backend MessageController DELETE /api/chat/messages/{messageId}
  Future<void> deleteMessage(String messageId, {String? conversationId}) async {
    if (messageId.isEmpty || messageId == 'null') return;
    try {
      await _dio.delete('/api/chat/messages/$messageId');
    } catch (e) {
      debugPrint('⚠️ [CHAT API] deleteMessage note: $e');
    }
  }

  /// Matches Java Backend MessageController DELETE /api/chat/messages
  Future<void> deleteMessages(List<String> messageIds) async {
    if (messageIds.isEmpty) return;
    try {
      await _dio.delete('/api/chat/messages', data: {'messageIds': messageIds});
    } catch (e) {
      debugPrint('⚠️ [CHAT API] deleteMessages note: $e');
    }
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      if (data['content'] is List) return data['content'] as List;
      if (data['data'] is List) return data['data'] as List;
      if (data['data'] is Map && data['data']['content'] is List) {
        return data['data']['content'] as List;
      }
    }
    return [];
  }
}
