import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:locato/core/api/api_config.dart';
import '../../domain/entities/chat_message.dart';

final chatSocketServiceProvider = Provider<ChatSocketService>((ref) {
  final service = ChatSocketService();
  ref.onDispose(() => service.dispose());
  return service;
});

class ChatSocketService {
  StompClient? _stompClient;
  bool _isConnected = false;
  
  final _messageController = StreamController<ChatMessage>.broadcast();
  final _typingController = StreamController<Map<String, dynamic>>.broadcast();
  final _statusController = StreamController<Map<String, dynamic>>.broadcast();
  final _connectionController = StreamController<bool>.broadcast();

  Stream<ChatMessage> get messageStream => _messageController.stream;
  Stream<Map<String, dynamic>> get typingStream => _typingController.stream;
  Stream<Map<String, dynamic>> get statusStream => _statusController.stream;
  Stream<bool> get connectionStream => _connectionController.stream;

  bool get isConnected => _isConnected;

  void init(String userId) {
    if (_stompClient != null && _stompClient!.isActive) return;

    final wsUrl = wsHostUrl;
    debugPrint('🔌 [SOCKET] Attempting connection...');
    debugPrint('   - URL: $wsUrl');
    debugPrint('   - UserID: $userId');
    
    if (!kIsWeb && wsUrl.contains('127.0.0.1')) {
      debugPrint('💡 [TIP] Running on Android? Ensure you ran: adb reverse tcp:8085 tcp:8085');
    }

    _stompClient = StompClient(
      config: StompConfig(
        url: wsUrl,
        reconnectDelay: const Duration(seconds: 5),
        onConnect: (frame) {
          debugPrint('✅ [SOCKET] Connected');
          _isConnected = true;
          _connectionController.add(true);
          _subscribe(userId);
        },
        onWebSocketError: (e) {
          debugPrint('🚨 [SOCKET] Error: $e');
          _isConnected = false;
          _connectionController.add(false);
        },
        onDisconnect: (frame) {
          debugPrint('🔌 [SOCKET] Disconnected');
          _isConnected = false;
          _connectionController.add(false);
        },
        onStompError: (frame) => debugPrint('🚨 [SOCKET] STOMP Error: ${frame.body}'),
      ),
    );
    _stompClient?.activate();
  }

  void _subscribe(String userId) {
    _stompClient?.subscribe(
      destination: '/topic/messages/$userId',
      callback: (frame) {
        if (frame.body != null) {
          final data = json.decode(frame.body!);
          _messageController.add(ChatMessage.fromJson(data));
        }
      },
    );

    _stompClient?.subscribe(
      destination: '/topic/typing/$userId',
      callback: (frame) {
        if (frame.body != null) {
          _typingController.add(json.decode(frame.body!));
        }
      },
    );

    _stompClient?.subscribe(
      destination: '/topic/status/$userId',
      callback: (frame) {
        if (frame.body != null) {
          _statusController.add(json.decode(frame.body!));
        }
      },
    );
  }

  void sendMessage(Map<String, dynamic> data) {
    if (_isConnected) {
      debugPrint("===== SOCKET PAYLOAD (sendMessage) =====");
      debugPrint(json.encode(data));
      _stompClient?.send(
        destination: '/app/chat.send',
        body: json.encode(data),
      );
    }
  }

  void sendTyping(Map<String, dynamic> data) {
    if (_isConnected) {
      debugPrint("===== SOCKET PAYLOAD (sendTyping) =====");
      debugPrint(json.encode(data));
      _stompClient?.send(
        destination: '/app/typing',
        body: json.encode(data),
      );
    }
  }

  void sendStatus(Map<String, dynamic> data) {
    if (_isConnected) {
      debugPrint("===== SOCKET PAYLOAD (sendStatus) =====");
      debugPrint(json.encode(data));
      _stompClient?.send(
        destination: '/app/status',
        body: json.encode(data),
      );
    }
  }

  void dispose() {
    _stompClient?.deactivate();
    _messageController.close();
    _typingController.close();
    _statusController.close();
    _connectionController.close();
  }
}
