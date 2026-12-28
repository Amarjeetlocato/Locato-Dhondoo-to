import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:locato/features/auth/presentation/pages/login_page.dart';
import 'package:locato/features/auth/presentation/pages/register_page.dart';

final List<RouteBase> authRoutes = [
  GoRoute(
    path: AppRoutes.login,
    name: 'login',
    builder: (context, state) => const LoginPage(),
  ),
  GoRoute(
    path: AppRoutes.register,
    name: 'register',
    builder: (context, state) => const RegisterPage(),
  ),
  GoRoute(
    path: AppRoutes.forgotPassword,
    name: 'forgotPassword',
    builder: (context, state) => const ForgotPasswordPage(),
  ),
];
