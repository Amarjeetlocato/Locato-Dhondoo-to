import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/exact_location_picker_sheet.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Universal Modular Location Selector Widget
/// Used across Explore Feed, Create Shop, Cart, and Header Bars for 100% consistent location management.
class ModularLocationSelector extends ConsumerStatefulWidget {
  final String label;
  final bool isCompact;
  final VoidCallback? onLocationChanged;

  const ModularLocationSelector({
    super.key,
    this.label = 'Location',
    this.isCompact = false,
    this.onLocationChanged,
  });

  /// Opens the global 3-Tier Location Selection Modal from anywhere in the app
  static Future<void> showLocationPickerModal(
    BuildContext context,
    WidgetRef ref, {
    VoidCallback? onLocationChanged,
  }) async {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final meta = ref.read(activeLocationMetaProvider);
    final pos = ref.read(locationServiceProvider).value;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? Colors.grey[900] : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return _ModularLocationModalContent(
          onLocationChanged: onLocationChanged,
        );
      },
    );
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

    final displayLabel = meta?.areaLabel?.isNotEmpty == true
        ? meta!.areaLabel!
        : (meta?.pincode?.isNotEmpty == true
            ? 'Pincode ${meta!.pincode}'
            : (locationAsync.value != null ? 'Current GPS Location' : 'Select Location / Pincode'));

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
                      widget.label,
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
                      'Change',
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

class _ModularLocationModalContent extends ConsumerStatefulWidget {
  final VoidCallback? onLocationChanged;

  const _ModularLocationModalContent({this.onLocationChanged});

  @override
  ConsumerState<_ModularLocationModalContent> createState() => _ModularLocationModalContentState();
}

class _ModularLocationModalContentState extends ConsumerState<_ModularLocationModalContent> {
  final TextEditingController _pincodeController = TextEditingController();
  bool _isLoadingGps = false;
  bool _isLoadingPincode = false;
  String? _statusText;

  Future<void> _detectAutoGps() async {
    setState(() {
      _isLoadingGps = true;
      _statusText = 'Locking GPS location...';
    });
    try {
      final pos = await ref.read(locationServiceProvider.notifier).switchToLiveGps();
      if (!mounted) return;
      if (pos != null) {
        final userId = ref.read(authControllerProvider).value?.userId;
        if (userId != null && userId.isNotEmpty) {
          try {
            ref.read(shopRepositoryProvider).updateCustomerLocation(
                  latitude: pos.latitude,
                  longitude: pos.longitude,
                  userId: userId,
                );
          } catch (e) {
            debugPrint('⚠️ [LOCATION] Background backend sync deferred: $e');
          }
        }
        widget.onLocationChanged?.call();
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.greenAccent, size: 18),
                SizedBox(width: 8),
                Text('Location updated via Auto GPS'),
              ],
            ),
          ),
        );
      } else {
        setState(() {
          _statusText = 'GPS signal unavailable. Please enter 6-digit Pincode below:';
        });
      }
    } finally {
      if (mounted) setState(() => _isLoadingGps = false);
    }
  }

  Future<void> _applyPincode(String input) async {
    final clean = input.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(clean)) {
      setState(() {
        _statusText = '❌ Please enter a valid 6-digit Indian Pincode (e.g. 110001, 800001)';
      });
      return;
    }

    setState(() {
      _isLoadingPincode = true;
      _statusText = '🔍 Looking up Pincode $clean...';
    });

    try {
      final results = await ref.read(geocodingServiceProvider).searchLocations(clean);
      if (!mounted) return;

      if (results.isNotEmpty && results.first.latitude != null && results.first.longitude != null) {
        final first = results.first;
        await ref.read(locationServiceProvider.notifier).setManualLocation(
              latitude: first.latitude!,
              longitude: first.longitude!,
              areaLabel: first.shortLabel.isNotEmpty ? first.shortLabel : 'Pincode $clean',
              pincode: clean,
            );

        final userId = ref.read(authControllerProvider).value?.userId;
        if (userId != null && userId.isNotEmpty) {
          try {
            ref.read(shopRepositoryProvider).updateCustomerLocation(
                  latitude: first.latitude!,
                  longitude: first.longitude!,
                  userId: userId,
                );
          } catch (e) {
            debugPrint('⚠️ [LOCATION] Background backend sync deferred: $e');
          }
        }

        widget.onLocationChanged?.call();
        if (Navigator.canPop(context)) {
          Navigator.of(context).pop();
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.greenAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(child: Text('Location updated to ${first.shortLabel} ($clean) 📍')),
              ],
            ),
            backgroundColor: Colors.grey[900],
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        setState(() {
          _statusText = '❌ Pincode $clean not found. Please check pincode or use Map Pin.';
        });
      }
    } catch (e) {
      setState(() {
        _statusText = '❌ Error checking Pincode $clean. Please check internet connection.';
      });
    } finally {
      if (mounted) setState(() => _isLoadingPincode = false);
    }
  }

  Future<void> _openMapPin() async {
    Navigator.of(context).pop();
    final meta = ref.read(activeLocationMetaProvider);
    final pos = ref.read(locationServiceProvider).value;

    final picked = await ExactLocationPickerSheet.show(
      context,
      initialLat: meta?.latitude ?? pos?.latitude,
      initialLng: meta?.longitude ?? pos?.longitude,
      gpsLat: pos?.latitude,
      gpsLng: pos?.longitude,
      gpsAccuracyMeters: meta?.accuracyMeters ?? pos?.accuracy,
      title: 'Pinpoint Location on Map',
      confirmLabel: 'Confirm This Location',
      showUseLiveGpsButton: true,
    );

    if (picked == null || !mounted) return;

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
      ref.read(shopRepositoryProvider).updateCustomerLocation(
            latitude: picked.latitude,
            longitude: picked.longitude,
            userId: userId,
          );
    }

    widget.onLocationChanged?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.red, size: 22),
              const SizedBox(width: 8),
              const Text('Select Your Location', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const Divider(),

          if (_statusText != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                _statusText!,
                style: TextStyle(
                  fontSize: 12,
                  color: _statusText!.startsWith('❌') ? Colors.red : theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

          // Tier 1: 1-Tap Auto GPS Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _isLoadingGps ? null : _detectAutoGps,
              icon: _isLoadingGps
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.my_location, color: Colors.white),
              label: const Text('📍 Detect Location via Auto-GPS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: Divider()),
              Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('OR ENTER PINCODE', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold))),
              Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 12),

          // Tier 2: 6-Digit Pincode Entry
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _pincodeController,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  decoration: InputDecoration(
                    hintText: 'Enter 6-digit Pincode (e.g. 110001)',
                    counterText: '',
                    prefixIcon: const Icon(Icons.pin_drop_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  ),
                  onSubmitted: _applyPincode,
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _isLoadingPincode ? null : () => _applyPincode(_pincodeController.text),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _isLoadingPincode
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text('Apply', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Tier 3: Map Pin Picker Option
          OutlinedButton.icon(
            onPressed: _openMapPin,
            icon: const Icon(Icons.map_outlined, size: 18),
            label: const Text('🗺️ Pin Exact Building / Shop on Map'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pincodeController.dispose();
    super.dispose();
  }
}
