import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class DistanceFilterBar extends ConsumerWidget {
  const DistanceFilterBar({super.key});

  static const List<double> radiusOptions = [
    1.0,
    2.0,
    5.0,
    10.0,
    25.0,
    50.0,
    100.0,
  ];

  static String _labelForRadius(double radius) {
    if (radius < 1.0) {
      return '${(radius * 1000).round()}m';
    } else if (radius >= 100.0) {
      return '100km (Max)';
    } else {
      return '${radius.toInt()}km';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentRadius = ref.watch(nearbyRadiusProvider);

    return Container(
      height: 38,
      margin: const EdgeInsets.only(top: 4, bottom: 6),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: radiusOptions.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            // Leading Badge
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.radar_rounded, size: 16, color: theme.colorScheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    'Radius:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            );
          }

          final radius = radiusOptions[index - 1];
          final isSelected = (currentRadius - radius).abs() < 0.01;

          return InkWell(
            onTap: () {
              ref.read(nearbyRadiusProvider.notifier).setRadius(radius);
            },
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? theme.colorScheme.primary
                    : (isDark ? Colors.grey[900] : Colors.grey[100]),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected
                      ? theme.colorScheme.primary
                      : (isDark ? Colors.grey[800]! : Colors.grey[300]!),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Text(
                _labelForRadius(radius),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? theme.colorScheme.onPrimary
                      : theme.colorScheme.onSurface,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
