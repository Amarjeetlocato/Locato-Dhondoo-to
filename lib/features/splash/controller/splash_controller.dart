import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/startup_service.dart';

enum SplashStatus { loading, success, error }

class SplashState {
  final SplashStatus status;
  final String statusMessage;
  final double progress;

  SplashState({
    required this.status,
    this.statusMessage = "",
    this.progress = 0.0,
  });

  SplashState copyWith({
    SplashStatus? status,
    String? statusMessage,
    double? progress,
  }) {
    return SplashState(
      status: status ?? this.status,
      statusMessage: statusMessage ?? this.statusMessage,
      progress: progress ?? this.progress,
    );
  }
}

class SplashController extends Notifier<SplashState> {
  @override
  SplashState build() {
    return SplashState(status: SplashStatus.loading);
  }

  Future<void> init() async {
    final startupService = ref.read(startupServiceProvider);
    state = state.copyWith(status: SplashStatus.loading, progress: 0.1);
    
    try {
      await startupService.initialize((message) {
        state = state.copyWith(statusMessage: message);
      });
      state = state.copyWith(status: SplashStatus.success, progress: 1.0);
    } catch (e) {
      state = state.copyWith(
        status: SplashStatus.error,
        statusMessage: e.toString().replaceFirst("Exception: ", ""),
      );
    }
  }

  void retry() {
    init();
  }
}

final splashControllerProvider = NotifierProvider<SplashController, SplashState>(SplashController.new);
