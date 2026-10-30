import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/services/location_service.dart';

class StartupService {
  final Ref ref;
  final _storage = const FlutterSecureStorage();

  StartupService(this.ref);

  Future<void> initialize(Function(String) onStatusChange) async {
    // 1. Connectivity Check
    onStatusChange("Checking Internet...");
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      throw Exception("No Internet Connection");
    }

    // 2. Load and Validate JWT
    onStatusChange("Authenticating...");
    final token = await _storage.read(key: 'auth_token');
    if (token != null) {
      // Logic to validate token could go here
      // For now, we assume if it exists we check the auth provider
    }

    // 3. Permissions (Non-blocking with 2s timeout)
    onStatusChange("Checking Permissions...");
    try {
      await [
        Permission.location,
        Permission.notification,
      ].request().timeout(const Duration(seconds: 2));
    } catch (_) {}

    // 4. App Version & Info
    onStatusChange("Loading System Data...");
    await PackageInfo.fromPlatform();

    // 5. User Profile & Shopkeeper Dashboard (Warming up)
    onStatusChange("Preparing Marketplace...");
    final isLoggedIn = ref.read(isLoggedInProvider);
    if (isLoggedIn) {
      onStatusChange("Loading Profile...");
      // Triggering provider reads to start fetching
      await Future.wait([
        ref.read(customerProfileControllerProvider.future),
        ref.read(shopkeeperDashboardControllerProvider.future),
      ]).catchError((_) => []);
    }

    // 6. Final Polish
    onStatusChange("Almost Ready...");
    await Future.delayed(const Duration(milliseconds: 500));
  }
}

final startupServiceProvider = Provider((ref) => StartupService(ref));
