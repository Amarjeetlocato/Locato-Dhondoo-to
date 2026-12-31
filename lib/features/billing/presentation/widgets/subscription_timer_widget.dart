import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';

/// ⏱️ Live Stopwatch Countdown Timer Widget for Active Merchant Subscriptions
class SubscriptionTimerWidget extends StatefulWidget {
  final SubscriptionModel? subscription;
  final VoidCallback? onTap;
  final bool compactMode;

  const SubscriptionTimerWidget({
    super.key,
    required this.subscription,
    this.onTap,
    this.compactMode = false,
  });

  @override
  State<SubscriptionTimerWidget> createState() =>
      _SubscriptionTimerWidgetState();
}

class _SubscriptionTimerWidgetState extends State<SubscriptionTimerWidget> {
  Timer? _timer;
  late int _secondsLeft;

  @override
  void initState() {
    super.initState();
    _secondsLeft = widget.subscription?.calculatedRemainingSeconds ?? 0;
    _startTimer();
  }

  @override
  void didUpdateWidget(covariant SubscriptionTimerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.subscription?.id != oldWidget.subscription?.id ||
        widget.subscription?.remainingSeconds !=
            oldWidget.subscription?.remainingSeconds) {
      _timer?.cancel();
      _secondsLeft = widget.subscription?.calculatedRemainingSeconds ?? 0;
      _startTimer();
    }
  }

  void _startTimer() {
    if (_secondsLeft <= 0) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        setState(() {
          _secondsLeft = 0;
        });
        timer.cancel();
      } else {
        setState(() {
          _secondsLeft--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSubActive = widget.subscription != null &&
        widget.subscription!.isActive &&
        _secondsLeft > 0;

    if (widget.compactMode) {
      return InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: isSubActive
                ? Colors.green.withValues(alpha: 0.12)
                : Colors.blue.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSubActive ? Colors.green.shade600 : Colors.blue.shade600,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSubActive ? Icons.timer : Icons.card_membership_outlined,
                size: 16,
                color:
                    isSubActive ? Colors.green.shade700 : Colors.blue.shade700,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  isSubActive
                      ? widget.subscription!.formatRemainingTime(_secondsLeft)
                      : 'SUBSCRIPTION',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: isSubActive
                        ? Colors.green.shade800
                        : Colors.blue.shade800,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Full Card Banner Mode (For SubscriptionPlansPage)
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isSubActive
              ? [const Color(0xFF1B5E20), const Color(0xFF2E7D32)]
              : [Colors.orange.shade800, Colors.deepOrange.shade600],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: (isSubActive ? Colors.green : Colors.orange)
                .withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSubActive ? Icons.timer : Icons.warning_amber_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isSubActive
                          ? 'SUBSCRIPTION ACTIVE ⏱️'
                          : 'SUBSCRIPTION EXPIRED',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isSubActive
                          ? widget.subscription!
                              .formatRemainingTime(_secondsLeft)
                          : 'Renew now to post unlimited products, reels & services!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSubActive ? 22 : 14,
                        fontWeight: FontWeight.bold,
                        fontFeatures: isSubActive
                            ? const [FontFeature.tabularFigures()]
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isSubActive && widget.subscription?.endDate != null) ...[
            const SizedBox(height: 10),
            const Divider(color: Colors.white24, height: 1),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Valid Until: ${widget.subscription!.endDate}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Unlimited Posting Unlocked',
                  style: TextStyle(
                      color: Colors.amberAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
