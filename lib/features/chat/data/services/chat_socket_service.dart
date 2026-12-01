import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';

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

  void init(String userId, {String? token}) {
    if (_stompClient != null && _stompClient!.isActive) return;

    var wsUrl = wsHostUrl;
    if (token != null && token.isNotEmpty && !wsUrl.contains('token=')) {
      final separator = wsUrl.contains('?') ? '&' : '?';
      wsUrl = '$wsUrl${separator}token=$token';
    }

    debugPrint('🔌 [SOCKET] Attempting connection...');
    debugPrint('   - URL: $wsUrl');
    debugPrint('   - UserID: $userId');
    
    if (!kIsWeb && wsUrl.contains('127.0.0.1')) {
      debugPrint('💡 [TIP] Running on Android? Ensure you ran: adb reverse tcp:8085 tcp:8085');
    }

    void createClient(bool useSockJs) {
      final endpoint = useSockJs
          ? (wsUrl.contains('/ws-sockjs') ? wsUrl : wsUrl.replaceAll('/ws', '/ws-sockjs'))
          : wsUrl;

      final config = useSockJs
          ? StompConfig.sockJS(
              url: endpoint.replaceFirst('wss://', 'https://').replaceFirst('ws://', 'http://'),
              stompConnectHeaders: {
                if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
              },
              webSocketConnectHeaders: {
                if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
              },
              reconnectDelay: const Duration(seconds: 5),
              onConnect: (frame) {
                debugPrint('✅ [SOCKET] Connected via SockJS');
                _isConnected = true;
                _connectionController.add(true);
                _subscribe(userId);
              },
              onWebSocketError: (e) {
                debugPrint('🚨 [SOCKET] SockJS Error: $e');
                _isConnected = false;
                _connectionController.add(false);
              },
              onDisconnect: (frame) {
                debugPrint('🔌 [SOCKET] Disconnected');
                _isConnected = false;
                _connectionController.add(false);
              },
              onStompError: (frame) => debugPrint('🚨 [SOCKET] STOMP Error: ${frame.body}'),
            )
          : StompConfig(
              url: endpoint,
              stompConnectHeaders: {
                if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
              },
              webSocketConnectHeaders: {
                if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
              },
              reconnectDelay: const Duration(seconds: 5),
              onConnect: (frame) {
                debugPrint('✅ [SOCKET] Connected via raw WebSocket');
                _isConnected = true;
                _connectionController.add(true);
                _subscribe(userId);
              },
              onWebSocketError: (e) {
                debugPrint('🚨 [SOCKET] Raw WebSocket Error: $e. Falling back to SockJS...');
                _isConnected = false;
                _connectionController.add(false);
                // Attempt automatic SockJS fallback
                _stompClient?.deactivate();
                createClient(true);
              },
              onDisconnect: (frame) {
                debugPrint('🔌 [SOCKET] Disconnected');
                _isConnected = false;
                _connectionController.add(false);
              },
              onStompError: (frame) => debugPrint('🚨 [SOCKET] STOMP Error: ${frame.body}'),
            );

      _stompClient = StompClient(config: config);
      _stompClient?.activate();
    }

    createClient(false);
  }

  void _subscribe(String userId) {
    final targets = <String>{userId};
    if (userId.startsWith('USER_')) {
      final stripped = userId.replaceFirst('USER_', '');
      if (stripped.isNotEmpty) targets.add(stripped);
    } else {
      targets.add('USER_$userId');
    }

    for (final target in targets) {
      _stompClient?.subscribe(
        destination: '/topic/messages/$target',
        callback: (frame) {
          if (frame.body != null) {
            try {
              final data = json.decode(frame.body!);
              _messageController.add(ChatMessage.fromJson(data));
            } catch (e) {
              debugPrint('⚠️ [SOCKET] Error decoding message: $e');
            }
          }
        },
      );

      _stompClient?.subscribe(
        destination: '/topic/typing/$target',
        callback: (frame) {
          if (frame.body != null) {
            try {
              _typingController.add(json.decode(frame.body!));
            } catch (e) {
              debugPrint('⚠️ [SOCKET] Error decoding typing: $e');
            }
          }
        },
      );

      _stompClient?.subscribe(
        destination: '/topic/status/$target',
        callback: (frame) {
          if (frame.body != null) {
            try {
              _statusController.add(json.decode(frame.body!));
            } catch (e) {
              debugPrint('⚠️ [SOCKET] Error decoding status: $e');
            }
          }
        },
      );

      _stompClient?.subscribe(
        destination: '/topic/presence/$target',
        callback: (frame) {
          if (frame.body != null) {
            try {
              _statusController.add(json.decode(frame.body!));
            } catch (e) {
              debugPrint('⚠️ [SOCKET] Error decoding presence: $e');
            }
          }
        },
      );
    }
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

  void sendPresence(Map<String, dynamic> data) {
    if (_isConnected) {
      debugPrint("===== SOCKET PAYLOAD (sendPresence) =====");
      debugPrint(json.encode(data));
      _stompClient?.send(
        destination: '/app/presence',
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
