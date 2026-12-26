import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:locato/core/config/environment_config.dart';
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
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    _currentPage++;
    await ref.read(activityLogsProvider.notifier).fetchNextPage(page: _currentPage);
  }

  @override
  Widget build(BuildContext context) {
    final logsAsync = ref.watch(activityLogsProvider);
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.activityLog),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _currentPage = 0;
          ref.invalidate(activityLogsProvider);
        },
        child: logsAsync.when(
          data: (logs) {
            if (logs.isEmpty) {
              return Center(child: Text(l10n.noActivity));
            }

            return ListView.separated(
              controller: _scrollController,
              itemCount: logs.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final log = logs[index];
                return ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.history, size: 20),
                  ),
                  title: Text(log.activity),
                  subtitle: Text(log.details ?? ''),
                  trailing: Text(
                    _formatDate(log.createdAt),
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text(EnvironmentConfig.isProduction ? l10n.somethingWentWrong : '${l10n.somethingWentWrong}: $err')),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat.yMMMd().add_jm().format(date);
  }
}
