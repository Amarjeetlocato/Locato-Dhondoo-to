import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/auth/domain/entities/user.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

// part 'auth_controller.g.dart';

final isLoggedInProvider = NotifierProvider<IsLoggedIn, bool>(IsLoggedIn.new);

class IsLoggedIn extends Notifier<bool> {
  Timer? _locationTimer;

  @override
  bool build() {
    _init();
    ref.onDispose(() => _locationTimer?.cancel());
    return false;
  }

  Future<void> _init() async {
    final storage = ref.read(storageServiceProvider);
    final token = await storage.getToken();
    if (token != null && token.isNotEmpty) {
      final email = await storage.getUserEmail();
      final userId = await storage.getUserId();
      if (email != null && email.isNotEmpty && userId != null && userId.isNotEmpty) {
        state = true;
        // Verify session validity silently
        _validateSession();
      }
    }
  }

  Future<void> _validateSession() async {
    try {
      final dio = ref.read(authDioProvider);
      await dio.get('/api/auth/home');
    } catch (_) {
      // Interceptor will handle 401 and attempt refresh or trigger logout
    }
  }

  void setLoggedIn(bool value) {
    state = value;
  }


  Future<String?> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final dioAuth = ref.read(authDioProvider);
      final response = await dioAuth.post('/api/auth/register', data: {
        'usernme': username, // Exact spelling from RegisterRequest DTO
        'email': email,
        'password': password,
      });

      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'Registration failed';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.post('/api/auth/verify-otp', data: {
        'email': email,
        'otp': otp,
      });

      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'OTP verification failed';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> forgotPassword({
    required String email,
  }) async {
    try {
      final dioAuth = ref.read(authDioProvider);
      final response = await dioAuth.post('/api/auth/forgot-password', data: {
        'email': email,
      });

      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'Failed to send OTP';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.post('/api/auth/verify-reset-otp', data: {
        'email': email,
        'otp': otp,
      });

      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'OTP verification failed';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.post('/api/auth/update-password', data: {
        'email': email,
        'newPassword': newPassword,
      });

      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'Password reset failed';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> login({
    required String identifier,
    required String password,
  }) async {
    try {
      final dio = ref.read(authDioProvider);
      await ref.read(storageServiceProvider).deleteToken();

      final response = await dio.post('/api/auth/login', data: {
        'usernameOrEmail': identifier, // Matches LoginRequest DTO field name
        'password': password,
      });

      final dynamic rootData = response.data;
      if (rootData['success'] == true) {
        final data = rootData['data'];
        String? token;
        String? refreshToken;
        String? userId;
        String? email;
        
        if (data is Map) {
          token = data['jwtToken']?.toString() ?? data['accessToken']?.toString() ?? data['token']?.toString();
          refreshToken = data['refreshToken']?.toString();
          userId = data['userId']?.toString() ?? data['id']?.toString();
          email = data['email']?.toString();
        }

        if (token != null) {
          await _saveSession(token, refreshToken);
          if (userId != null) {
            await ref.read(storageServiceProvider).setUserId(userId);
          }
          
          final sessionIdentifier = email ?? identifier;
          await ref.read(storageServiceProvider).setUserEmail(sessionIdentifier);
          
          return null;
        }
      }
      return rootData['message'] ?? 'Login failed';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  String _getErrorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      final data = e.response!.data;
      if (data['message'] != null) {
        if (data['data'] is Map && data['message'] == 'Validation failed') {
          final Map fieldErrors = data['data'];
          return fieldErrors.values.join('\n');
        }
        return data['message'];
      }
    }
    return getDioError(e);
  }

  Future<void> _saveSession(String token, [String? refreshToken]) async {
    await ref.read(storageServiceProvider).setToken(token);
    if (refreshToken != null) {
      await ref.read(storageServiceProvider).setRefreshToken(refreshToken);
    }
    state = true;
  }

  Future<String?> changeEmail(String newEmail) async {
    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.put('/api/auth/change-email', data: {
        'newEmail': newEmail,
      });
      final dynamic data = response.data;
      if (data['success'] == true) return null;
      return data['message'] ?? 'Failed to change email';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> deleteAccount() async {
    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.delete('/api/auth/me');
      final dynamic data = response.data;
      if (data['success'] == true) {
        await logout();
        return null;
      }
      return data['message'] ?? 'Failed to delete account';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<void> logout() async {
    _locationTimer?.cancel();
    await ref.read(storageServiceProvider).deleteToken();
    await ref.read(storageServiceProvider).setUserId('');
    await ref.read(storageServiceProvider).setUserEmail('');
    ref.read(shopRepositoryProvider).clearCache();
    state = false;
    // authControllerProvider will automatically rebuild because it watches this
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, User?>(AuthController.new);

class AuthController extends AsyncNotifier<User?> {
  @override
  FutureOr<User?> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    if (!isLoggedIn) return null;

    try {
      final dio = ref.read(authDioProvider);
      final response = await dio.get('/api/auth/home');
      final dynamic rootData = response.data;
      if (rootData['success'] == true) {
        final userData = rootData['data'];
        try {
          return User.fromJson(userData);
        } catch (e) {
          final email = userData['email']?.toString() ?? '';
          final id = userData['id']?.toString() ?? userData['userId']?.toString();
          return User(id: id, email: email, fullName: email.split('@')[0]);
        }
      }
      return null;
    } catch (e) {
      final email = await ref.read(storageServiceProvider).getUserEmail();
      final id = await ref.read(storageServiceProvider).getUserId();
      if (email != null) {
        return User(id: id, email: email, fullName: email.split('@')[0]);
      }
      return null;
    }
  }

  Future<void> updateProfile({
    required String fullName,
    String? phone,
    String? imageUrl,
  }) async {
    state = const AsyncValue.loading();
    try {
      final dio = ref.read(dioProvider);
      final response = await dio.put('/api/user/profile', data: {
        'fullName': fullName,
        'phone': phone,
        'imageUrl': imageUrl,
      });
      state = AsyncValue.data(User.fromJson(response.data));
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
