import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/location_test.dart';

class CartHomeDeliveryWidget extends ConsumerStatefulWidget {
  final TextEditingController addressController;

  const CartHomeDeliveryWidget({
    super.key,
    required this.addressController,
  });

  @override
  ConsumerState<CartHomeDeliveryWidget> createState() =>
      _CartHomeDeliveryWidgetState();
}

class _CartHomeDeliveryWidgetState
    extends ConsumerState<CartHomeDeliveryWidget> {
  bool _isGettingLocation = false;
  double? _selectedLat;
  double? _selectedLng;

  Future<void> _useCurrentLocation() async {
    setState(() => _isGettingLocation = true);
    try {
      final pos =
          await ref.read(locationServiceProvider.notifier).getCurrentLocation(
                fallbackToDefault: false,
                forceGps: true,
                accuracy: LocationAccuracy.bestForNavigation,
                targetAccuracyMeters: 20.0,
              );
      if (pos != null &&
          LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
          !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
        _selectedLat = pos.latitude;
        _selectedLng = pos.longitude;
        final addr = await ref
            .read(geocodingServiceProvider)
            .reverseGeocode(pos.latitude, pos.longitude);
        if (mounted) {
          setState(() {
            if (widget.addressController.text.trim().isEmpty ||
                widget.addressController.text.startsWith('GPS:')) {
              widget.addressController.text = (addr
                          ?.formattedAddress.isNotEmpty ==
                      true)
                  ? addr!.formattedAddress
                  : 'GPS: ${pos.latitude.toStringAsFixed(6)}, ${pos.longitude.toStringAsFixed(6)}';
            }
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(context.l10n
                    .exactDeliveryGpsCaptured(pos.accuracy.round()))),
          );
        }
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _pickLocationOnMap() async {
    final res = await LocationTestScreen.showModalPicker(
      context,
      initialLat: _selectedLat,
      initialLng: _selectedLng,
    );
    if (res != null && mounted) {
      setState(() {
        _selectedLat = res.latitude;
        _selectedLng = res.longitude;
        if (res.fullAddress.isNotEmpty) {
          widget.addressController.text = res.fullAddress;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextField(
        controller: widget.addressController,
        decoration: InputDecoration(
          hintText: '${l10n.deliveryAddress} *',
          prefixIcon: const Icon(Icons.location_on_outlined),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(
                  Icons.pin_drop_outlined,
                  color: _selectedLat != null
                      ? Colors.deepOrange
                      : Colors.blueGrey,
                ),
                tooltip: l10n.pinDeliveryLocationOnMap,
                onPressed: _pickLocationOnMap,
              ),
              IconButton(
                icon: _isGettingLocation
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : Icon(
                        _selectedLat != null
                            ? Icons.my_location
                            : Icons.location_searching,
                        color:
                            _selectedLat != null ? Colors.green : Colors.blue,
                      ),
                tooltip: l10n.useCurrentGpsLocation,
                onPressed: _useCurrentLocation,
              ),
            ],
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey[50],
        ),
      ),
    );
  }
}
