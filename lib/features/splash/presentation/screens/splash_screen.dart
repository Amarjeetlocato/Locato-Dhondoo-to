import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import '../../controller/splash_controller.dart';
import '../widgets/bottom_branding.dart';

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

    if (splashState.status == SplashStatus.success) {
      // Navigate if backend is ready AND at least 1.5s have passed
      if (elapsed >= 1500) {
        final isLoggedIn = ref.read(isLoggedInProvider);
        if (isLoggedIn) {
          context.go(AppRoutes.explore);
        } else {
          context.go(AppRoutes.login);
        }
      } else {
        // Wait for the remaining time
        Future.delayed(Duration(milliseconds: 1500 - elapsed), _checkAndNavigate);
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
                      'assets/images/app_logo.jpeg',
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
          _buildBottomStatus(splashState),
        ],
      ),
    );
  }

  Widget _buildBottomStatus(SplashState state) {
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
                state.statusMessage,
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
                child: const Text('RETRY'),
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
          state.statusMessage.toUpperCase(),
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
