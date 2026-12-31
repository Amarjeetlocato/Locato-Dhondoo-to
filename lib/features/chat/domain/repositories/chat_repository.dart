import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';

abstract class ChatRepository {
  Future<List<Conversation>> getConversations(String userId, {String? email});
  Future<List<ChatMessage>> getMessages(String conversationId, {int page = 0});
  Future<void> deleteConversation(String conversationId,
      {String? otherUserId, String? currentUserId});
  Future<void> deleteMessage(String messageId, {String? conversationId});

  void initSocket(String userId, {String? token});
  void sendMessage(Map<String, dynamic> data);
  void sendTyping(String senderId, String receiverId, bool typing,
      {String? conversationId});
  void sendStatus(String messageId, String receiverId, String status);
  void sendPresence(String userId, String receiverId, bool online);

  Stream<ChatMessage> get messageStream;
  Stream<Map<String, dynamic>> get typingStream;
  Stream<Map<String, dynamic>> get statusStream;
  Stream<bool> get connectionStream;
}
