import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/auth/domain/entities/user.dart';

final isLoggedInProvider =
NotifierProvider<IsLoggedIn, bool>(IsLoggedIn.new);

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
  if (data['success'] == true || data['success'] == 'true' || response.statusCode == 201 || response.statusCode == 200) {
    return null;
  }
  return data['message']?.toString() ?? 'Registration failed';
}

if (response.statusCode == 201 || response.statusCode == 200) {
  return null;
}

return 'Registration failed';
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
  if (data['success'] == true || data['success'] == 'true' || response.statusCode == 200) {
    return null;
  }
  return data['message']?.toString() ?? 'OTP verification failed';
}

if (response.statusCode == 200) {
  return null;
}

return 'OTP verification failed';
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
'email': email,
},
);

final dynamic data = response.data;

if (data['success'] == true) {
return null;
}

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

final response = await dio.post(
'/api/auth/verify-reset-otp',
data: {
'email': email,
'otp': otp,
},
);

final dynamic data = response.data;

if (data['success'] == true) {
return null;
}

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

final response = await dio.post(
'/api/auth/update-password',
data: {
'email': email,
'newPassword': newPassword,
},
);

final dynamic data = response.data;

if (data['success'] == true) {
return null;
}

return data['message'] ?? 'Password reset failed';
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

return rootData['message'] ?? 'Login failed';
} catch (e) {
return _getErrorMessage(e);
}
}

String _getErrorMessage(Object e) {
if (e is DioException &&
e.response?.data is Map) {
final data = e.response!.data;

if (data['message'] != null) {
if (data['data'] is Map &&
data['message'] == 'Validation failed') {
final Map fieldErrors = data['data'];

return fieldErrors.values.join('\n');
}

return data['message'];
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

if (refreshToken != null &&
refreshToken.isNotEmpty) {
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

return data['message'] ?? 'Failed to change email';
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
final storage = ref.read(storageServiceProvider);

await storage.deleteToken();
await storage.setUserId('');
await storage.setUserEmail('');

state = false;
}
}

final authControllerProvider =
AsyncNotifierProvider<AuthController, User?>(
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
final email =
userData['email']?.toString() ?? '';

final id =
userData['userId']?.toString() ??
userData['id']?.toString();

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
fullName: (storedName != null && storedName.isNotEmpty) ? storedName : email.split('@').first,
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