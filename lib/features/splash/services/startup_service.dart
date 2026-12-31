import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/core/services/location_service.dart';

class StartupService {
  final Ref ref;

  StartupService(this.ref);

  Future<void> initialize(Function(String) onStatusChange) async {
    // 1. Quick Connectivity Check
    onStatusChange("STARTUP_CHECKING_INTERNET");
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.contains(ConnectivityResult.none)) {
        throw Exception("STARTUP_NO_INTERNET");
      }
    } catch (e) {
      if (e.toString().contains("STARTUP_NO_INTERNET")) rethrow;
    }

    // 2. Non-blocking Background Warmup for Logged-In Users
    onStatusChange("STARTUP_PREPARING_MARKETPLACE");
    final isLoggedIn = ref.read(isLoggedInProvider);
    if (isLoggedIn) {
      // Trigger background provider fetches asynchronously without blocking splash navigation!
      unawaited(ref
          .read(customerProfileControllerProvider.future)
          .then((_) => null, onError: (_, __) {}));
      unawaited(ref
          .read(shopkeeperDashboardControllerProvider.future)
          .then((_) => null, onError: (_, __) {}));
      unawaited(ref
          .read(cartControllerProvider.notifier)
          .fetchCart(isBackground: true));
      unawaited(ref
          .read(locationServiceProvider.notifier)
          .getCurrentLocation(fallbackToDefault: true));
    }

    onStatusChange("STARTUP_ALMOST_READY");
  }
}

final startupServiceProvider = Provider((ref) => StartupService(ref));
