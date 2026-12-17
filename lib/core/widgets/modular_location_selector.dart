import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/exact_location_picker_sheet.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

/// Universal Modular Location Selector Widget
/// Used across Explore Feed, Create Shop, Cart, and Header Bars for 100% consistent location management.
class ModularLocationSelector extends ConsumerStatefulWidget {
  final String? label;
  final bool isCompact;
  final VoidCallback? onLocationChanged;

  const ModularLocationSelector({
    super.key,
    this.label,
    this.isCompact = false,
    this.onLocationChanged,
  });

  /// Opens the global Location Selection Map directly from anywhere in the app
  static Future<void> showLocationPickerModal(
    BuildContext context,
    WidgetRef ref, {
    VoidCallback? onLocationChanged,
  }) async {
    final meta = ref.read(activeLocationMetaProvider);
    final pos = ref.read(locationServiceProvider).value;

    final picked = await ExactLocationPickerSheet.show(
      context,
      initialLat: meta?.latitude ?? pos?.latitude,
      initialLng: meta?.longitude ?? pos?.longitude,
      gpsLat: pos?.latitude,
      gpsLng: pos?.longitude,
      gpsAccuracyMeters: meta?.accuracyMeters ?? pos?.accuracy,
      title: context.l10n.selectLocation,
      confirmLabel: context.l10n.confirmLocation,
      showUseLiveGpsButton: true,
    );

    if (picked == null) return;

    if (picked.isManualPin) {
      await ref.read(locationServiceProvider.notifier).setManualLocation(
            latitude: picked.latitude,
            longitude: picked.longitude,
            areaLabel: picked.address?.shortLabel,
            pincode: picked.address?.pincode,
          );
    }

    final userId = ref.read(authControllerProvider).value?.userId;
    if (userId != null && userId.isNotEmpty) {
      try {
        ref.read(shopRepositoryProvider).updateCustomerLocation(
              latitude: picked.latitude,
              longitude: picked.longitude,
              userId: userId,
            );
      } catch (e) {
        debugPrint('⚠️ [LOCATION] Background backend sync deferred: $e');
      }
    }

    onLocationChanged?.call();
  }

  @override
  ConsumerState<ModularLocationSelector> createState() => _ModularLocationSelectorState();
}

class _ModularLocationSelectorState extends ConsumerState<ModularLocationSelector> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);

    final l10n = context.l10n;
    final isNativeAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final displayLabel = meta?.areaLabel?.isNotEmpty == true
        ? meta!.areaLabel!
        : (meta?.pincode?.isNotEmpty == true
            ? l10n.pincodeLabel(meta!.pincode!)
            : (locationAsync.value != null 
                ? (isNativeAndroid ? 'Exact GPS Location' : l10n.currentGpsLocation)
                : l10n.selectLocation));

    if (widget.isCompact) {
      return InkWell(
        onTap: () => ModularLocationSelector.showLocationPickerModal(
          context,
          ref,
          onLocationChanged: widget.onLocationChanged,
        ),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[850] : Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, size: 14, color: Colors.red),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  displayLabel,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey),
            ],
          ),
        ),
      );
    }

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => ModularLocationSelector.showLocationPickerModal(
          context,
          ref,
          onLocationChanged: widget.onLocationChanged,
        ),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.location_on, color: Colors.red, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label ?? l10n.location,
                      style: TextStyle(fontSize: 10, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      displayLabel,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      l10n.changeBtn,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: theme.colorScheme.primary),
                    ),
                    Icon(Icons.chevron_right, size: 14, color: theme.colorScheme.primary),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
