import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/auth/domain/entities/user.dart';

final isLoggedInProvider = NotifierProvider<IsLoggedIn, bool>(IsLoggedIn.new);

class IsLoggedIn extends Notifier<bool> {
  @override
  bool build() => false;
  void setLoggedIn(bool value) => state = value;
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, User?>(AuthController.new);

class AuthController extends AsyncNotifier<User?> {
  @override
  Future<User?> build() async => null;
  void setUser(User? user) => state = AsyncValue.data(user);
}
