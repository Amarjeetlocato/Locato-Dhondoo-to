import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/l10n/app_localizations.dart';
import '../../controller/splash_controller.dart';
import 'package:locato/core/services/deployment_version_service.dart';
import 'package:locato/features/notifications/services/notification_action_executor_impl.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();

    // Fade and Scale Controller (1000ms total splash animation)
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutBack,
    );

    // Continuous Radar Pulse Controller
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashControllerProvider.notifier).init();
      ref.read(deploymentVersionProvider.notifier).checkForUpdates();
      _fadeController.forward();
    });

    _fadeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _checkAndNavigate();
      }
    });
  }

  void _checkAndNavigate() {
    final splashState = ref.read(splashControllerProvider);
    final elapsed = DateTime.now().difference(_startTime).inMilliseconds;

    // Strict Safety Cap: Max 1500ms (1.5 seconds) total wait time
    if (splashState.status == SplashStatus.success || elapsed >= 1500) {
      if (mounted) {
        String destination = AppRoutes.explore;

        // 1. Check if cold-started from notification
        final pendingRoute =
            NotificationActionExecutorImpl.consumePendingRoute();
        if (pendingRoute != null && pendingRoute.isNotEmpty) {
          destination = pendingRoute;
        } else {
          // 2. Check deep-link URL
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
                rawPath.contains('/chat/') ||
                rawPath.contains('/reel/')) {
              destination = rawPath;
            }
          } catch (_) {}
        }

        if (elapsed >= 1000) {
          context.go(destination);
        } else {
          Future.delayed(Duration(milliseconds: 1000 - elapsed), () {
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
      // Error state
    } else {
      Future.delayed(const Duration(milliseconds: 100), _checkAndNavigate);
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final splashState = ref.watch(splashControllerProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F172A) : Colors.white,
      body: Stack(
        children: [
          // Center Radar & Logo Content
          Center(
            child: FadeTransition(
              opacity: _fadeController,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(flex: 3),

                    // Radar Pulse Effect Behind Logo
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (context, child) {
                        final wave = _pulseController.value;
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer Radar Circle Wave 2
                            Container(
                              width: 170 + (wave * 60),
                              height: 170 + (wave * 60),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (isDark
                                        ? Colors.blue.shade400
                                        : Colors.blue.shade600)
                                    .withValues(alpha: (1.0 - wave) * 0.15),
                              ),
                            ),
                            // Inner Radar Circle Wave 1
                            Container(
                              width: 150 + (wave * 35),
                              height: 150 + (wave * 35),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (isDark
                                        ? Colors.blue.shade400
                                        : Colors.blue.shade600)
                                    .withValues(alpha: (1.0 - wave) * 0.25),
                              ),
                            ),
                            // Brand Logo Image
                            Image.asset(
                              'assets/images/app_logo.png',
                              width: 150,
                              height: 150,
                              fit: BoxFit.contain,
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 32),

                    // Brand Title
                    Text(
                      'Dhondoo To™',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Clean Subtitle (Discover Local Shops & Services Near You)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'Discover Local Shops & Services Near You',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const Spacer(flex: 4),
                  ],
                ),
              ),
            ),
          ),

          // Error Retry Handler
          if (splashState.status == SplashStatus.error)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(24),
                color: Colors.black54,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      splashState.statusMessage,
                      style: const TextStyle(
                          color: Colors.redAccent, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        _fadeController.reset();
                        _fadeController.forward();
                        ref.read(splashControllerProvider.notifier).retry();
                      },
                      child: Text(l10n?.retry.toUpperCase() ?? 'RETRY'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
