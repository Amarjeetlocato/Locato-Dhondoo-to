import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/notifications/activity_log/presentation/controllers/activity_log_controller.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class ActivityFeedScreen extends ConsumerStatefulWidget {
  const ActivityFeedScreen({super.key});

  @override
  ConsumerState<ActivityFeedScreen> createState() => _ActivityFeedScreenState();
}

class _ActivityFeedScreenState extends ConsumerState<ActivityFeedScreen> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    _currentPage++;
    final user = ref.read(authControllerProvider).value;
    if (user?.userId != null && user!.userId!.isNotEmpty) {
      ref
          .read(activityLogControllerProvider(user.userId!).notifier)
          .loadActivityLogs(page: _currentPage);
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) {
      return DateFormat('hh:mm a').format(date);
    } else if (diff.inDays < 7) {
      return DateFormat('EEE, hh:mm a').format(date);
    }
    return DateFormat('dd MMM yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final authUser = ref.watch(authControllerProvider).value;
    final userId = authUser?.userId ?? '';
    final state = ref.watch(activityLogControllerProvider(userId));
    final logs = state.logs;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.activityLog),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _currentPage = 0;
          ref.invalidate(activityLogControllerProvider(userId));
        },
        child: state.isLoading && logs.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : (logs.isEmpty
                ? Center(child: Text(l10n.noActivity))
                : ListView.separated(
                    controller: _scrollController,
                    itemCount: logs.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final log = logs[index];
                      return ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.history, size: 20),
                        ),
                        title: Text(log.title),
                        subtitle: Text(log.description ?? ''),
                        trailing: Text(
                          _formatDate(log.createdAt),
                          style:
                              const TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                      );
                    },
                  )),
      ),
    );
  }
}
