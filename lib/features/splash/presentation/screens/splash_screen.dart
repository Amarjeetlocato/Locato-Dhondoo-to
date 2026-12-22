import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/l10n/app_localizations.dart';
import '../../controller/splash_controller.dart';
import '../widgets/bottom_branding.dart';
import 'package:locato/features/notifications/services/notification_action_executor_impl.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashControllerProvider.notifier).init();
      _controller.forward();
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _checkAndNavigate();
      }
    });
  }

  void _checkAndNavigate() {
    final splashState = ref.read(splashControllerProvider);
    final elapsed = DateTime.now().difference(_startTime).inMilliseconds;

    // Safety Timeout: Guarantee navigation within 3.5s max to prevent white screen deadlocks
    if (splashState.status == SplashStatus.success || elapsed >= 3500) {
      if (mounted) {
        String destination = AppRoutes.explore;

        // 1. Check if app was cold-started by tapping a notification (Awesome / FCM)
        final pendingNotificationRoute =
            NotificationActionExecutorImpl.consumePendingRoute();
        if (pendingNotificationRoute != null &&
            pendingNotificationRoute.isNotEmpty) {
          destination = pendingNotificationRoute;
          debugPrint(
              '🔔 [COLD START NOTIFICATION] Redirecting after splash to: $destination');
        } else {
          // 2. Detect if app was launched via deep link URL (/shop/..., /s/..., /product/...)
          try {
            final baseUri = Uri.base;
            String rawPath = baseUri.path;
            if (baseUri.hasFragment && baseUri.fragment.isNotEmpty) {
              rawPath = baseUri.fragment;
            }

            if (rawPath.contains('/shop/') ||
                rawPath.contains('/s/') ||
                rawPath.contains('/business/') ||
                rawPath.contains('/product/') ||
                rawPath.contains('/service/') ||
                rawPath.contains('/reel/')) {
              destination = rawPath;
              debugPrint(
                  '🔗 [DEEP LINK DETECTED] Preserving initial deep link path: $destination');
            }
          } catch (_) {}
        }

        if (elapsed >= 1500) {
          context.go(destination);
        } else {
          Future.delayed(Duration(milliseconds: 1500 - elapsed), () {
            if (mounted) {
              final latePending =
                  NotificationActionExecutorImpl.consumePendingRoute();
              context.go(
                (latePending != null && latePending.isNotEmpty)
                    ? latePending
                    : destination,
              );
            }
          });
        }
      }
    } else if (splashState.status == SplashStatus.error) {
      // Error state handled in UI
    } else {
      // Still loading, check again in 200ms
      Future.delayed(const Duration(milliseconds: 200), _checkAndNavigate);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final splashState = ref.watch(splashControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFEAF7FF),
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFEAF7FF), Color(0xFFDFF3FF)],
              ),
            ),
          ),
          
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _controller,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 3),
                    
                    // App Logo
                    Image.asset(
                      'assets/images/app_logo.png',
                      width: 180,
                      height: 180,
                      fit: BoxFit.contain,
                    ),
                    
                    const SizedBox(height: 48),

                    // Branding Text
                    const BottomBranding(animation: AlwaysStoppedAnimation(1.0)),
                    
                    const Spacer(flex: 4),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Status Message
          _buildBottomStatus(context, splashState),
        ],
      ),
    );
  }

  String _translateStatus(AppLocalizations? l10n, String statusKey) {
    switch (statusKey) {
      case 'STARTUP_CHECKING_INTERNET':
        return l10n?.startupCheckingInternet ?? 'Checking Internet...';
      case 'STARTUP_NO_INTERNET':
        return l10n?.startupNoInternet ?? 'No Internet Connection';
      case 'STARTUP_AUTHENTICATING':
        return l10n?.startupAuthenticating ?? 'Authenticating...';
      case 'STARTUP_CHECKING_PERMISSIONS':
        return l10n?.startupCheckingPermissions ?? 'Checking Permissions...';
      case 'STARTUP_LOADING_SYSTEM':
        return l10n?.startupLoadingSystem ?? 'Loading System Data...';
      case 'STARTUP_PREPARING_MARKETPLACE':
        return l10n?.startupPreparingMarketplace ?? 'Preparing Marketplace...';
      case 'STARTUP_LOADING_PROFILE':
        return l10n?.startupLoadingProfile ?? 'Loading Profile...';
      case 'STARTUP_ALMOST_READY':
        return l10n?.startupAlmostReady ?? 'Almost Ready...';
      default:
        return statusKey;
    }
  }

  Widget _buildBottomStatus(BuildContext context, SplashState state) {
    final l10n = AppLocalizations.of(context);
    final translatedStatus = _translateStatus(l10n, state.statusMessage);
    if (state.status == SplashStatus.error) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          padding: const EdgeInsets.all(24),
          color: Colors.black45,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                translatedStatus,
                style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  _controller.reset();
                  _controller.forward();
                  ref.read(splashControllerProvider.notifier).retry();
                },
                child: Text(l10n?.retry.toUpperCase() ?? 'RETRY'),
              ),
            ],
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 40.0),
        child: Text(
          translatedStatus.toUpperCase(),
          style: TextStyle(
            color: Colors.black.withValues(alpha: 0.3),
            fontSize: 10,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
