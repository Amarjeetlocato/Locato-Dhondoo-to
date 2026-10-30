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

  Future<List<Conversation>> getConversations(String userId, {String? email}) async {
    Response response;
    try {
      response = await _dio.get('/api/chat/conversations/user/$userId');
    } catch (_) {
      try {
        response = await _dio.get('/api/chat/users/$userId/conversations');
      } catch (_) {
        response = await _dio.get('/api/chat/conversations');
      }
    }
    debugPrint("===== RAW CONVERSATIONS (getConversations) =====");
    debugPrint(response.data.toString());
    
    final List data = _extractList(response.data);
    return data.map((e) => Conversation.fromJson(
      Map<String, dynamic>.from(e as Map), 
      currentUserId: userId,
      currentUserEmail: email,
    )).toList();
  }

  Future<List<ChatMessage>> getMessages(String conversationId, {int page = 0, int size = 50}) async {
    final response = await _dio.get('/api/chat/conversations/$conversationId/messages', queryParameters: {
      'page': page,
      'size': size,
    });
    debugPrint("===== RAW MESSAGES (getMessages) =====");
    debugPrint(response.data.toString());

    final List data = _extractList(response.data);
    return data.map((e) => ChatMessage.fromJson(e)).toList();
  }

  Future<ChatMessage> sendMessage(Map<String, dynamic> data) async {
    final response = await _dio.post('/api/chat/messages', data: data);
    return ChatMessage.fromJson(response.data['data'] ?? response.data);
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data.containsKey('content')) return data['content'] as List;
    if (data is Map && data.containsKey('data')) {
      final d = data['data'];
      if (d is List) return d;
      if (d is Map && d.containsKey('content')) return d['content'] as List;
    }
    return [];
  }
}
