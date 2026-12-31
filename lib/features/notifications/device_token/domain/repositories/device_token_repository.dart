import '../entities/device_token_entity.dart';

abstract class DeviceTokenRepository {
  Future<DeviceTokenEntity> registerDeviceToken({
    required String userId,
    required String deviceToken,
    String? deviceType,
  });

  Future<DeviceTokenSyncResponseEntity> syncDeviceToken({
    required String userId,
    required String deviceToken,
    String? deviceType,
  });

  Future<List<DeviceTokenEntity>> getActiveDeviceTokens(String userId);
  Future<void> deactivateDeviceToken(String deviceTokenId);
  Future<void> removeDeviceToken(
      {required String userId, required String deviceToken});
  Future<bool> hasActiveTokens(String userId);
  Future<void> deleteAllTokensForUser(String userId);
}
