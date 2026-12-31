import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/services/connectivity_service.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class ServerStatusBanner extends ConsumerStatefulWidget {
  final Widget child;
  const ServerStatusBanner({super.key, required this.child});

  @override
  ConsumerState<ServerStatusBanner> createState() => _ServerStatusBannerState();
}

class _ServerStatusBannerState extends ConsumerState<ServerStatusBanner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  ServerStatus _previousStatus = ServerStatus.online;
  bool _showBackOnlineBanner = false;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _handleStatusChange(ServerStatus current) {
    if (_previousStatus == ServerStatus.offline &&
        current == ServerStatus.online) {
      // Transitioned from Offline to Online!
      setState(() => _showBackOnlineBanner = true);
      _controller.forward();
      _hideTimer?.cancel();
      _hideTimer = Timer(const Duration(milliseconds: 2500), () {
        if (mounted) {
          _controller.reverse().then((_) {
            if (mounted) setState(() => _showBackOnlineBanner = false);
          });
        }
      });
    } else if (current == ServerStatus.offline) {
      _hideTimer?.cancel();
      setState(() => _showBackOnlineBanner = false);
      _controller.forward();
    } else if (current == ServerStatus.online && !_showBackOnlineBanner) {
      _controller.reverse();
    }
    _previousStatus = current;
  }

  @override
  Widget build(BuildContext context) {
    final serverStatus = ref.watch(serverStatusProvider);

    ref.listen<ServerStatus>(serverStatusProvider, (prev, next) {
      _handleStatusChange(next);
    });

    final isOffline = serverStatus == ServerStatus.offline;
    final isBackOnline = _showBackOnlineBanner;
    final isVisible = isOffline || isBackOnline;

    return Stack(
      children: [
        widget.child,
        if (isVisible)
          Positioned(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).padding.bottom + 68,
            child: FadeTransition(
              opacity: _slideAnimation,
              child: SizeTransition(
                sizeFactor: _slideAnimation,
                alignment: Alignment.bottomCenter,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isBackOnline
                          ? const Color(0xFF16A34A)
                          : const Color(0xFFDC2626),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isBackOnline
                              ? Icons.wifi_rounded
                              : Icons.wifi_off_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            isBackOnline
                                ? 'Back online'
                                : context.l10n.serverUnreachableRetrying,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                        if (isOffline)
                          InkWell(
                            onTap: () => ref
                                .read(serverStatusProvider.notifier)
                                .checkHealth(),
                            borderRadius: BorderRadius.circular(6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                context.l10n.retryNow.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
