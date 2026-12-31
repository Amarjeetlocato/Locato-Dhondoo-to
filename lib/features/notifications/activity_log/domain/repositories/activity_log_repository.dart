import '../entities/activity_log_entity.dart';

abstract class ActivityLogRepository {
  Future<List<ActivityLogEntity>> getActivityLogs(String userId,
      {int page = 0, int size = 20});
  Future<ActivityLogEntity> createActivityLog({
    required String userId,
    required String title,
    String? description,
  });
}
