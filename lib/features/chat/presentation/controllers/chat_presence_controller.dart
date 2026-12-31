import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatPresenceState {
  final String? activeConversationId;
  final String? backendConversationId;
  final bool isChatScreenVisible;
  final AppLifecycleState lifecycleState;

  ChatPresenceState({
    this.activeConversationId,
    this.backendConversationId,
    this.isChatScreenVisible = false,
    this.lifecycleState = AppLifecycleState.resumed,
  });

  ChatPresenceState copyWith({
    String? activeConversationId,
    String? backendConversationId,
    bool? isChatScreenVisible,
    AppLifecycleState? lifecycleState,
    bool clearActiveId = false,
  }) {
    return ChatPresenceState(
      activeConversationId: clearActiveId
          ? null
          : (activeConversationId ?? this.activeConversationId),
      backendConversationId: clearActiveId
          ? null
          : (backendConversationId ?? this.backendConversationId),
      isChatScreenVisible: isChatScreenVisible ?? this.isChatScreenVisible,
      lifecycleState: lifecycleState ?? this.lifecycleState,
    );
  }
}

class ChatPresenceController extends Notifier<ChatPresenceState> {
  @override
  ChatPresenceState build() {
    return ChatPresenceState();
  }

  void setActiveConversation(String conversationId) {
    debugPrint('💬 ACTIVE CONVO CHANGED (UI): $conversationId');
    state = state.copyWith(
      activeConversationId: conversationId,
      isChatScreenVisible: true,
    );
  }

  void setBackendConversationId(String conversationId) {
    if (state.backendConversationId == conversationId) return;
    debugPrint('💬 ACTIVE CONVO CHANGED (BACKEND): $conversationId');
    state = state.copyWith(
      backendConversationId: conversationId,
    );
  }

  void clearActiveConversation() {
    debugPrint('💬 ACTIVE CONVO CLEARED');
    state = state.copyWith(
      clearActiveId: true,
      isChatScreenVisible: false,
    );
  }

  void setLifecycleState(AppLifecycleState lifecycleState) {
    state = state.copyWith(lifecycleState: lifecycleState);
  }

  bool shouldSuppressNotification(String? conversationId) {
    if (state.lifecycleState != AppLifecycleState.resumed) return false;
    if (!state.isChatScreenVisible) return false;

    if (conversationId == null || conversationId.isEmpty) return false;

    // Fuzzy Match Helper
    bool fuzzyMatch(String? a, String? b) {
      if (a == null || b == null || a.isEmpty || b.isEmpty) return false;
      final cleanA = a.toLowerCase().replaceAll('user_', '').trim();
      final cleanB = b.toLowerCase().replaceAll('user_', '').trim();
      return cleanA == cleanB;
    }

    final bool matchUI = fuzzyMatch(state.activeConversationId, conversationId);
    final bool matchBackend =
        fuzzyMatch(state.backendConversationId, conversationId);

    return matchUI || matchBackend;
  }
}

final chatPresenceProvider =
    NotifierProvider<ChatPresenceController, ChatPresenceState>(
  ChatPresenceController.new,
);
