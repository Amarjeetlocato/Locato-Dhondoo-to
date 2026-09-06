import 'package:flutter/material.dart';

class BottomBranding extends StatelessWidget {
  final Animation<double> animation;

  const BottomBranding({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final double opacity = animation.value;
        final double yOffset = 10 * (1.0 - animation.value);

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, yOffset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Dhondoo To',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 28,
                    fontWeight: FontWeight.w700, // Bold 700
                    color: Color(0xFF1F2937),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'BY WHOAMI',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w500, // Medium 500
                    color: Color(0xFF6B7280),
                    letterSpacing: 3.0, // Strict requirement
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
