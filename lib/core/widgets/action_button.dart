import 'package:flutter/material.dart';
import 'package:locato/core/utils/auto_semantics.dart';

class ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final String tooltip;
  final double iconSize;

  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    required this.tooltip,
    this.color = Colors.white,
    this.iconSize = 35,
  });

  @override
  Widget build(BuildContext context) {
    return AutoSemantics(
      label: tooltip.isNotEmpty ? tooltip : label,
      isButton: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: InkWell(
          onTap: onTap,
          child: Tooltip(
            message: tooltip,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: iconSize),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12, 
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(blurRadius: 4, color: Colors.black45)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
