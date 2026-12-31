abstract class BusinessAccessStateRepository {
  Future<Map<String, dynamic>> getBusinessAccessState(String businessId,
      {bool forceRefresh = false});
  void clearCache();
}
