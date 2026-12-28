import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import '../../domain/entities/activity_log_entity.dart';
import '../../domain/repositories/activity_log_repository.dart';
import '../../data/repositories/activity_log_repository_impl.dart';

final activityLogRepositoryProvider = Provider<ActivityLogRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ActivityLogRepositoryImpl(dio);
});

class ActivityLogState {
  final bool isLoading;
  final List<ActivityLogEntity> logs;
  final String? error;

  const ActivityLogState({
    this.isLoading = false,
    this.logs = const [],
    this.error,
  });

  ActivityLogState copyWith({
    bool? isLoading,
    List<ActivityLogEntity>? logs,
    String? error,
  }) {
    return ActivityLogState(
      isLoading: isLoading ?? this.isLoading,
      logs: logs ?? this.logs,
      error: error ?? this.error,
    );
  }
}

final activityLogControllerProvider = NotifierProvider.family<
    ActivityLogController,
    ActivityLogState,
    String>(
  (userId) => ActivityLogController(userId),
);

class ActivityLogController extends Notifier<ActivityLogState> {
  final String userId;

  ActivityLogController(this.userId);

  @override
  ActivityLogState build() {
    loadActivityLogs();
    return const ActivityLogState();
  }

  Future<void> loadActivityLogs({int page = 0, int size = 20}) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final repo = ref.read(activityLogRepositoryProvider);
      final list = await repo.getActivityLogs(userId, page: page, size: size);
      state = state.copyWith(isLoading: false, logs: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> addActivityLog({
    required String title,
    String? description,
  }) async {
    try {
      final repo = ref.read(activityLogRepositoryProvider);
      final newLog = await repo.createActivityLog(
        userId: userId,
        title: title,
        description: description,
      );
      state = state.copyWith(logs: [newLog, ...state.logs]);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}
