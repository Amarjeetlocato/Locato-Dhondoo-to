import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/location_test.dart';

class FeedWidget extends ConsumerWidget {
  const FeedWidget({super.key});

  Future<void> _openLocationPicker(BuildContext context, WidgetRef ref) async {
    final pos = ref.read(locationServiceProvider).value;
    final res = await LocationTestScreen.showModalPicker(
      context,
      initialLat: pos?.latitude,
      initialLng: pos?.longitude,
    );
    if (res != null) {
      await applyLocationPinAndRefreshFeed(
        ref: ref,
        lat: res.latitude,
        lng: res.longitude,
        addressLabel: res.fullAddress,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    final pos = locationAsync.value;

    final String displayAddress = meta?.areaLabel ??
        (pos != null
            ? '${pos.latitude.toStringAsFixed(3)}, ${pos.longitude.toStringAsFixed(3)}'
            : 'Locating...');

    return InkWell(
      onTap: () => _openLocationPicker(context, ref),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.location_on, color: theme.colorScheme.primary, size: 18),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                displayAddress,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                size: 18),
          ],
        ),
      ),
    );
  }
}
