import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SafeBackButton extends StatelessWidget {
  final Color? color;
  final String fallbackRoute;
  final VoidCallback? onPressed;

  const SafeBackButton({
    super.key,
    this.color,
    this.fallbackRoute = '/explore',
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back, color: color),
      onPressed: onPressed ??
          () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else if (context.canPop()) {
              context.pop();
            } else {
              context.go(fallbackRoute);
            }
          },
    );
  }
}

extension SafeNavExtension on BuildContext {
  void safePop({String fallback = '/explore'}) {
    if (Navigator.of(this).canPop()) {
      Navigator.of(this).pop();
    } else if (canPop()) {
      pop();
    } else {
      go(fallback);
    }
  }
}
