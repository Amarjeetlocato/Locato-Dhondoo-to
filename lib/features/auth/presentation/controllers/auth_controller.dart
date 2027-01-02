import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/auth/domain/entities/user.dart';

final isLoggedInProvider = NotifierProvider<IsLoggedIn, bool>(IsLoggedIn.new);

class IsLoggedIn extends Notifier<bool> {
  @override
  bool build() {
    _init();
    return false;
  }

  Future<void> _init() async {
    final storage = ref.read(storageServiceProvider);

    final token = await storage.getToken();

    if (token != null && token.isNotEmpty) {
      final email = await storage.getUserEmail();
      final userId = await storage.getUserId();

      if (email != null &&
          email.isNotEmpty &&
          userId != null &&
          userId.isNotEmpty) {
        state = true;
      }
    }
  }

  void setLoggedIn(bool value) {
    state = value;
  }

  Future<String?> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final dio = ref.read(authDioProvider);

      final response = await dio.post(
        '/api/auth/register',
        data: {
          'fullName': fullName,
          'email': email,
          'password': password,
        },
      );

      final dynamic data = response.data;

      if (data is Map) {
        if (data['success'] == true ||
            data['success'] == 'true' ||
            response.statusCode == 201 ||
            response.statusCode == 200) {
          return null;
        }
        return data['message']?.toString() ?? 'REGISTRATION_FAILED';
      }

      if (response.statusCode == 201 || response.statusCode == 200) {
        return null;
      }

      return 'REGISTRATION_FAILED';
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

      final response = await dio.post(
        '/api/auth/verify-otp',
        data: {
          'email': email,
          'otp': otp,
        },
      );

      final dynamic data = response.data;

      if (data is Map) {
        if (data['success'] == true ||
            data['success'] == 'true' ||
            response.statusCode == 200) {
          return null;
        }
        return data['message']?.toString() ?? 'OTP_VERIFICATION_FAILED';
      }

      if (response.statusCode == 200) {
        return null;
      }

      return 'OTP_VERIFICATION_FAILED';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> forgotPassword({
    required String email,
  }) async {
    try {
      final dio = ref.read(authDioProvider);

      final response = await dio.post(
        '/api/auth/forgot-password',
        data: {
          'email': email.trim(),
        },
        options: Options(extra: {'noAuth': true}),
      );

      final dynamic data = response.data;

      if (data is Map &&
          (data['success'] == true || data['success'] == 'true')) {
        return null;
      }

      if (data is Map && data['message'] != null) {
        return data['message'].toString();
      }

      return 'FAILED_TO_SEND_OTP';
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

      final response = await dio.post(
        '/api/auth/verify-reset-otp',
        data: {
          'email': email.trim(),
          'otp': otp.trim(),
        },
        options: Options(extra: {'noAuth': true}),
      );

      final dynamic data = response.data;

      if (data is Map &&
          (data['success'] == true || data['success'] == 'true')) {
        return null;
      }

      if (data is Map && data['message'] != null) {
        return data['message'].toString();
      }

      return 'OTP_VERIFICATION_FAILED';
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

      final response = await dio.post(
        '/api/auth/update-password',
        data: {
          'email': email.trim(),
          'newPassword': newPassword,
        },
        options: Options(extra: {'noAuth': true}),
      );

      final dynamic data = response.data;

      if (data is Map &&
          (data['success'] == true || data['success'] == 'true')) {
        return null;
      }

      if (data is Map && data['message'] != null) {
        return data['message'].toString();
      }

      return 'PASSWORD_RESET_FAILED';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final dio = ref.read(authDioProvider);
      final storage = ref.read(storageServiceProvider);

      await storage.deleteToken();

      final response = await dio.post(
        '/api/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      final dynamic rootData = response.data;

      if (rootData['success'] == true) {
        final dynamic data = rootData['data'];

        if (data is Map) {
          final token = data['jwtToken']?.toString();
          final refreshToken = data['refreshToken']?.toString();
          final userId = data['userId']?.toString();
          final responseEmail = data['email']?.toString();

          if (token != null && token.isNotEmpty) {
            await _saveSession(
              token,
              refreshToken,
            );

            if (userId != null && userId.isNotEmpty) {
              await storage.setUserId(userId);
            }

            await storage.setUserEmail(
              responseEmail ?? email,
            );

            return null;
          }
        }
      }

      return rootData['message']?.toString() ?? 'LOGIN_FAILED';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> continueWithGoogle() async {
    try {
      debugPrint('🔐 [AUTH] Starting Continue with Google...');
      fb.UserCredential userCredential;

      if (kIsWeb) {
        final fb.GoogleAuthProvider googleProvider = fb.GoogleAuthProvider();
        googleProvider.addScope('email');
        googleProvider.addScope('profile');
        googleProvider.setCustomParameters({
          'prompt': 'select_account',
        });
        try {
          userCredential =
              await fb.FirebaseAuth.instance.signInWithPopup(googleProvider);
        } catch (e) {
          debugPrint('⚠️ [AUTH] signInWithPopup error: $e');
          if (e is fb.FirebaseAuthException &&
              (e.code == 'popup-closed-by-user' || e.code == 'canceled')) {
            return null;
          }
          try {
            await fb.FirebaseAuth.instance.signInWithRedirect(googleProvider);
            return null;
          } catch (_) {
            rethrow;
          }
        }
      } else {
        final GoogleSignIn googleSignIn = GoogleSignIn(
          scopes: ['email', 'profile'],
          serverClientId:
              '1004247711648-dkobmd5ql79fb6vjhalmvsoba8f4eajq.apps.googleusercontent.com',
        );
        // Ensure previous cached account session is cleared so user always gets the Gmail account selection prompt
        try {
          await googleSignIn.signOut();
        } catch (e) {
          debugPrint('ℹ️ [AUTH] Pre-signin Google signOut: $e');
        }
        final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
        if (googleUser == null) {
          debugPrint('ℹ️ [AUTH] Google sign-in was cancelled by user');
          return null;
        }
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;
        final fb.AuthCredential credential = fb.GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential =
            await fb.FirebaseAuth.instance.signInWithCredential(credential);
      }

      final fb.User? firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        return 'GOOGLE_USER_DETAILS_FAILED';
      }

      final String? idToken = await firebaseUser.getIdToken();
      if (idToken == null || idToken.isEmpty) {
        return 'FIREBASE_ID_TOKEN_FAILED';
      }

      debugPrint(
          '🔐 [AUTH] Firebase Auth success: ${firebaseUser.email}. Calling backend /api/auth/google...');

      final dio = ref.read(authDioProvider);
      final storage = ref.read(storageServiceProvider);

      await storage.deleteToken();

      final response = await dio.post(
        '/api/auth/google',
        data: {
          'email': firebaseUser.email,
          'fullName': firebaseUser.displayName ??
              (firebaseUser.email?.contains('@') == true
                  ? firebaseUser.email!.split('@').first
                  : 'User'),
          'photoUrl': firebaseUser.photoURL,
          'uid': firebaseUser.uid,
          'idToken': idToken,
        },
      );

      final dynamic rootData = response.data;
      debugPrint('🔐 [AUTH] /api/auth/google response: $rootData');

      if (rootData is Map) {
        if (rootData['success'] == true ||
            rootData['status'] == 200 ||
            response.statusCode == 200 ||
            response.statusCode == 201) {
          final dynamic data = rootData['data'] ?? rootData;
          if (data is Map) {
            final token =
                data['jwtToken']?.toString() ?? data['token']?.toString();
            final refreshToken = data['refreshToken']?.toString();
            final userId = data['userId']?.toString() ??
                data['id']?.toString() ??
                firebaseUser.uid;
            final responseEmail =
                data['email']?.toString() ?? firebaseUser.email;
            final responseName = data['fullName']?.toString() ??
                data['name']?.toString() ??
                firebaseUser.displayName;

            if (token != null && token.isNotEmpty) {
              await _saveSession(token, refreshToken);

              if (userId.isNotEmpty) {
                await storage.setUserId(userId);
              }
              if (responseEmail != null && responseEmail.isNotEmpty) {
                await storage.setUserEmail(responseEmail);
              }
              if (responseName != null && responseName.isNotEmpty) {
                await storage.setUserName(responseName);
              }
              return null;
            }
          }
        }
        return rootData['message']?.toString() ?? 'GOOGLE_AUTH_FAILED';
      }

      return 'GOOGLE_AUTH_FAILED';
    } catch (e) {
      debugPrint('❌ [AUTH] Continue with Google error: $e');
      if (e is fb.FirebaseAuthException) {
        if (e.code == 'popup-closed-by-user' || e.code == 'canceled') {
          return null;
        }
        return e.message ?? e.code;
      }
      return _getErrorMessage(e);
    }
  }

  String _getErrorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      final data = e.response!.data;

      if (data['message'] != null) {
        if (data['data'] is Map && data['message'] == 'Validation failed') {
          final Map fieldErrors = data['data'];

          return fieldErrors.values.map((v) => v.toString()).join('\n');
        }

        return data['message'].toString();
      }
    }

    return getDioError(e);
  }

  Future<void> _saveSession(
    String token,
    String? refreshToken,
  ) async {
    final storage = ref.read(storageServiceProvider);

    await storage.setToken(token);

    if (refreshToken != null && refreshToken.isNotEmpty) {
      await storage.setRefreshToken(refreshToken);
    }

    state = true;
  }

  Future<String?> changeEmail(
    String newEmail,
  ) async {
    try {
      final dio = ref.read(authDioProvider);

      final response = await dio.put(
        '/api/auth/change-email',
        data: {
          'newEmail': newEmail,
        },
      );

      final dynamic data = response.data;

      if (data['success'] == true) {
        return null;
      }

      return data['message']?.toString() ?? 'FAILED_TO_CHANGE_EMAIL';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<String?> deleteAccount() async {
    try {
      final dio = ref.read(authDioProvider);

      final response = await dio.delete(
        '/api/auth/me',
      );

      final dynamic data = response.data;

      if (data is Map && data['success'] == true) {
        // Revoke Google OAuth Token & Delete Firebase User
        try {
          final GoogleSignIn googleSignIn =
              GoogleSignIn(scopes: ['email', 'profile']);
          if (await googleSignIn.isSignedIn()) {
            await googleSignIn.disconnect();
          }
        } catch (e) {
          debugPrint('⚠️ [AUTH] Error during Google disconnect: $e');
        }

        try {
          await fb.FirebaseAuth.instance.currentUser?.delete();
        } catch (e) {
          debugPrint('⚠️ [AUTH] Error during FirebaseAuth delete: $e');
        }

        await logout();
        return null;
      }

      return data['message']?.toString() ?? 'FAILED_TO_DELETE_ACCOUNT';
    } catch (e) {
      return _getErrorMessage(e);
    }
  }

  Future<void> logout() async {
    final storage = ref.read(storageServiceProvider);

    await storage.deleteToken();
    await storage.setUserId('');
    await storage.setUserEmail('');
    await LocationService.clearPersistedLocation();

    try {
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
      );
      await googleSignIn.signOut();
    } catch (e) {
      debugPrint('⚠️ [AUTH] Error during Google signOut: $e');
    }

    try {
      await fb.FirebaseAuth.instance.signOut();
    } catch (e) {
      debugPrint('⚠️ [AUTH] Error during FirebaseAuth signOut: $e');
    }

    state = false;
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, User?>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<User?> {
  @override
  FutureOr<User?> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);

    if (!isLoggedIn) {
      return null;
    }

    try {
      final dio = ref.read(authDioProvider);

      final response = await dio.get(
        '/api/auth/home',
      );

      final dynamic rootData = response.data;

      if (rootData['success'] == true) {
        final userData = rootData['data'];

        try {
          final user = User.fromJson(userData);
          final storage = ref.read(storageServiceProvider);
          await storage.setUserName(user.fullName);
          return user;
        } catch (_) {
          final email = userData['email']?.toString() ?? '';

          final id =
              userData['userId']?.toString() ?? userData['id']?.toString();

          final name = userData['fullName']?.toString() ??
              userData['name']?.toString() ??
              userData['username']?.toString() ??
              (email.isNotEmpty ? email.split('@').first : 'User');

          return User(
            userId: id,
            email: email,
            fullName: name,
          );
        }
      }

      return null;
    } catch (_) {
      final storage = ref.read(storageServiceProvider);

      final email = await storage.getUserEmail();
      final id = await storage.getUserId();
      final storedName = await storage.getUserName();

      if (email != null && email.isNotEmpty) {
        return User(
          userId: id,
          email: email,
          fullName: (storedName != null && storedName.isNotEmpty)
              ? storedName
              : email.split('@').first,
        );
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

      final response = await dio.put(
        '/api/user/profile',
        data: {
          'fullName': fullName,
          'phone': phone,
          'imageUrl': imageUrl,
        },
      );

      state = AsyncValue.data(
        User.fromJson(response.data),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
