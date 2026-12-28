import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shell/presentation/chat/header/chat_header.dart';
import 'package:locato/features/shell/presentation/chat/body/chat_body.dart';

class ChatListPage extends ConsumerStatefulWidget {
  const ChatListPage({super.key});

  @override
  ConsumerState<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends ConsumerState<ChatListPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(conversationControllerProvider.notifier).refresh();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            ChatHeader(
              searchController: _searchController,
              onSearchChanged: (val) => setState(() => _searchQuery = val),
            ),
            ChatBody(searchQuery: _searchQuery),
          ],
        ),
      ),
    );
  }
}
