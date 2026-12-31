import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';

import 'package:locato/l10n/app_localizations.dart';

class AuthExpirationListener extends ConsumerStatefulWidget {
  final Widget child;
  const AuthExpirationListener({super.key, required this.child});

  @override
  ConsumerState<AuthExpirationListener> createState() =>
      _AuthExpirationListenerState();
}

class _AuthExpirationListenerState
    extends ConsumerState<AuthExpirationListener> {
  StreamSubscription? _subscription;
  bool _isShowingDialog = false;

  @override
  void initState() {
    super.initState();
    _subscription = authEventStreamController.stream.listen((event) {
      if ((event == 'expired' || event == 'TOKEN_EXPIRED') &&
          !_isShowingDialog) {
        final loggedIn = ref.read(isLoggedInProvider);
        if (!loggedIn) return;

        final router = ref.read(appRouterProvider);
        // Safely get current location from GoRouter
        final String location =
            router.routerDelegate.currentConfiguration.uri.path;

        if (location != AppRoutes.login &&
            location != AppRoutes.register &&
            location != AppRoutes.forgotPassword) {
          _showExpirationDialog();
        }
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  void _showExpirationDialog() {
    final context = rootNavigatorKey.currentContext;
    if (context == null || !mounted) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() => _isShowingDialog = true);

    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.lock_clock, color: Colors.red),
            const SizedBox(width: 10),
            Text(l10n.sessionExpired),
          ],
        ),
        content: Text(
          l10n.sessionExpiredMessage,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final navigator = Navigator.of(context);
              // 1. Clear local state and storage
              await ref.read(isLoggedInProvider.notifier).logout();

              if (mounted) {
                // 2. Close dialog
                navigator.pop();
                setState(() => _isShowingDialog = false);

                // 3. Redirect to login
                ref.read(appRouterProvider).go(AppRoutes.login);
              }
            },
            child: Text(l10n.ok,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
