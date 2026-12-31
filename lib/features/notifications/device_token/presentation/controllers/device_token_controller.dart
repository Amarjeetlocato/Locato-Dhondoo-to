import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import '../../domain/entities/device_token_entity.dart';
import '../../domain/repositories/device_token_repository.dart';
import '../../data/repositories/device_token_repository_impl.dart';
import '../../../services/firebase_notification_service.dart';

final firebaseNotificationServiceProvider =
    Provider<FirebaseNotificationService>((ref) {
  return FirebaseNotificationService(ref);
});

final deviceTokenRepositoryProvider = Provider<DeviceTokenRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return DeviceTokenRepositoryImpl(dio);
});

class DeviceTokenState {
  final bool isSyncing;
  final List<DeviceTokenEntity> activeTokens;
  final String? error;

  const DeviceTokenState({
    this.isSyncing = false,
    this.activeTokens = const [],
    this.error,
  });

  DeviceTokenState copyWith({
    bool? isSyncing,
    List<DeviceTokenEntity>? activeTokens,
    String? error,
  }) {
    return DeviceTokenState(
      isSyncing: isSyncing ?? this.isSyncing,
      activeTokens: activeTokens ?? this.activeTokens,
      error: error ?? this.error,
    );
  }
}

final deviceTokenControllerProvider =
    NotifierProvider<DeviceTokenController, DeviceTokenState>(
  DeviceTokenController.new,
);

class DeviceTokenController extends Notifier<DeviceTokenState> {
  @override
  DeviceTokenState build() {
    return const DeviceTokenState();
  }

  Future<DeviceTokenSyncResponseEntity?> syncToken({
    required String userId,
    required String deviceToken,
    String? deviceType,
  }) async {
    state = state.copyWith(isSyncing: true, error: null);
    try {
      final repo = ref.read(deviceTokenRepositoryProvider);
      final result = await repo.syncDeviceToken(
        userId: userId,
        deviceToken: deviceToken,
        deviceType: deviceType,
      );
      state = state.copyWith(isSyncing: false);
      return result;
    } catch (e) {
      state = state.copyWith(isSyncing: false, error: e.toString());
      return null;
    }
  }

  Future<void> fetchActiveTokens(String userId) async {
    try {
      final repo = ref.read(deviceTokenRepositoryProvider);
      final tokens = await repo.getActiveDeviceTokens(userId);
      state = state.copyWith(activeTokens: tokens);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> removeToken({
    required String userId,
    required String deviceToken,
  }) async {
    try {
      final repo = ref.read(deviceTokenRepositoryProvider);
      await repo.removeDeviceToken(userId: userId, deviceToken: deviceToken);
      fetchActiveTokens(userId);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}
