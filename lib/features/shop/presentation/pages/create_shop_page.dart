import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/services/location_service.dart';

import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class CreateShopPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const CreateShopPage({super.key, this.initialData});

  @override
  ConsumerState<CreateShopPage> createState() => _CreateShopPageState();
}

class _CreateShopPageState extends ConsumerState<CreateShopPage> {
  final _formKey = GlobalKey<FormState>();
  
  String? _shopId, _logoUrl, _bannerUrl;
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  
  // Address fields
  final _villageController = TextEditingController();
  final _blockController = TextEditingController();
  final _districtController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController(text: 'India');
  final _pincodeController = TextEditingController();

  // Status and Operational fields
  String _activity = 'ACTIVE'; // ACTIVE, PAUSED
  String _status = 'OPEN'; // OPEN, CLOSED, AUTO
  String _businessType = 'RETAIL'; // RETAIL, SERVICE, FOOD, GROCERY, ELECTRONICS, OTHER
  bool _acceptingOrders = true;
  bool _autoMode = false;
  TimeOfDay _openingTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _closingTime = const TimeOfDay(hour: 21, minute: 0);

  double? _lat;
  double? _lng;
  bool _isLoadingLocation = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _fillForm();
    } else {
      _fetchCurrentLocation();
    }
  }

  void _fillForm() {
    final d = widget.initialData!;
    _shopId = d['shopId']?.toString();
    _nameController.text = d['shopName']?.toString() ?? d['fullName']?.toString() ?? '';
    _phoneController.text = d['mobileNumber']?.toString() ?? d['phone']?.toString() ?? '';
    
    _villageController.text = d['village']?.toString() ?? '';
    _blockController.text = d['block']?.toString() ?? '';
    _districtController.text = d['district']?.toString() ?? '';
    _stateController.text = d['state']?.toString() ?? d['regionState']?.toString() ?? '';
    _countryController.text = d['country']?.toString() ?? 'India';
    _pincodeController.text = d['pincode']?.toString() ?? '';

    _logoUrl = d['logoUrl']?.toString();
    _bannerUrl = d['bannerUrl']?.toString();

    _businessType = d['businessType']?.toString() ?? d['type']?.toString() ?? 'RETAIL';
    _status = d['status']?.toString() ?? 'OPEN';
    _activity = d['activity']?.toString() ?? 'ACTIVE';
    _acceptingOrders = d['acceptingOrders'] == true;
    _autoMode = d['autoMode'] == true;
    _lat = d['latitude'] as double?;
    _lng = d['longitude'] as double?;

    if (d['openingTime'] != null) _openingTime = _parseTime(d['openingTime']);
    if (d['closingTime'] != null) _closingTime = _parseTime(d['closingTime']);
  }

  TimeOfDay _parseTime(String time) {
    try {
      final parts = time.split(':');
      return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
    } catch (_) {
      return const TimeOfDay(hour: 9, minute: 0);
    }
  }

  Future<void> _fetchCurrentLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation(
        fallbackToDefault: false,
        accuracy: LocationAccuracy.high,
      );
      if (pos != null) {
        setState(() {
          _lat = pos.latitude;
          _lng = pos.longitude;
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not detect high-accuracy GPS. Please ensure Location is enabled.')),
        );
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoadingLocation = false);
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return "$hour:$minute:00";
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    
    final l10n = context.l10n;
    if (_lat == null || _lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.locationPermissionRequired)),
      );
      return;
    }

    if (LocationService.isDefaultLocation(_lat, _lng)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please tap the GPS button to detect your physical shop coordinates.')),
      );
      return;
    }

    final user = ref.read(authControllerProvider).value;
    if (user == null) return;

    final addressParts = [
      _villageController.text.trim(),
      _blockController.text.trim(),
      _districtController.text.trim(),
      _stateController.text.trim(),
      _pincodeController.text.trim(),
      _countryController.text.trim(),
    ].where((s) => s.isNotEmpty).toList();
    final address = addressParts.join(', ');

    await ref.read(shopManagementControllerProvider.notifier).updateShopDetails(
      shopId: _shopId,
      email: user.email,
      fullName: _nameController.text,
      phone: _phoneController.text,
      address: address,
      village: _villageController.text,
      block: _blockController.text,
      district: _districtController.text,
      regionState: _stateController.text,
      country: _countryController.text,
      pincode: _pincodeController.text,
      latitude: _lat!,
      longitude: _lng!,
      logoUrl: _logoUrl,
      bannerUrl: _bannerUrl,
      status: _status,
      activity: _activity,
      businessType: _businessType,
      acceptingOrders: _acceptingOrders,
      autoMode: _autoMode,
      openingTime: _formatTime(_openingTime),
      closingTime: _formatTime(_closingTime),
    );

    final state = ref.read(shopManagementControllerProvider);
    if (!state.hasError) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_shopId != null ? context.l10n.shopUpdated : context.l10n.shopCreated)),
        );
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${context.l10n.somethingWentWrong}: ${state.error}')),
        );
      }
    }
  }

  Future<void> _selectTime(BuildContext context, bool isOpening) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isOpening ? _openingTime : _closingTime,
    );
    if (picked != null) {
      setState(() {
        if (isOpening) {
          _openingTime = picked;
        } else {
          _closingTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final authState = ref.watch(shopManagementControllerProvider);

    InputDecoration _inputDecoration(String label, IconData icon) {
      return InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[700]),
        prefixIcon: Icon(icon, color: isDark ? Colors.grey[400] : Colors.black54),
        filled: true,
        fillColor: isDark ? Colors.grey[900] : Colors.grey[50],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: isDark ? BorderSide(color: Colors.grey[800]!) : BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[200]!)),
      );
    }

    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(_shopId != null ? l10n.editDetails : l10n.createShop, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.shopDetails, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                style: TextStyle(color: theme.colorScheme.onSurface),
                decoration: _inputDecoration(l10n.shop, Icons.store),
                validator: (v) => v!.isEmpty ? l10n.required : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                style: TextStyle(color: theme.colorScheme.onSurface),
                decoration: _inputDecoration(l10n.mobileNumber, Icons.phone),
                keyboardType: TextInputType.phone,
                validator: (v) => v!.isEmpty ? l10n.required : null,
              ),
              
              const SizedBox(height: 32),
              Text(l10n.addressInformation, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: TextFormField(controller: _villageController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.village, Icons.home_work), validator: (v) => v!.isEmpty ? l10n.required : null)),
                  const SizedBox(width: 12),
                  Expanded(child: TextFormField(controller: _blockController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.block, Icons.business), validator: (v) => v!.isEmpty ? l10n.required : null)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: TextFormField(controller: _districtController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.district, Icons.location_city), validator: (v) => v!.isEmpty ? l10n.required : null)),
                  const SizedBox(width: 12),
                  Expanded(child: TextFormField(controller: _stateController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.state, Icons.map), validator: (v) => v!.isEmpty ? l10n.required : null)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: TextFormField(controller: _countryController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.country, Icons.public), validator: (v) => v!.isEmpty ? l10n.required : null)),
                  const SizedBox(width: 12),
                  Expanded(child: TextFormField(controller: _pincodeController, style: TextStyle(color: theme.colorScheme.onSurface), decoration: _inputDecoration(l10n.pincode, Icons.pin_drop), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? l10n.required : null)),
                ],
              ),

              const SizedBox(height: 32),
              Text(l10n.operationalSettings, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _status,
                style: TextStyle(color: theme.colorScheme.onSurface),
                dropdownColor: isDark ? Colors.grey[900] : Colors.white,
                decoration: _inputDecoration(l10n.manualOverrideStatus, Icons.settings_remote),
                items: [
                  DropdownMenuItem(value: 'OPEN', child: Text(l10n.open)),
                  DropdownMenuItem(value: 'CLOSED', child: Text(l10n.closed)),
                  DropdownMenuItem(value: 'AUTO', child: Text(l10n.autoTimeBased)),
                ],
                onChanged: (v) => setState(() => _status = v!),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: Text(l10n.acceptingOrders, style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                subtitle: Text(l10n.allowPlaceOrders, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                value: _acceptingOrders,
                activeColor: theme.colorScheme.primary,
                onChanged: (v) => setState(() => _acceptingOrders = v),
              ),
              SwitchListTile(
                title: Text(l10n.autoMode, style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                subtitle: Text(l10n.autoModeDescription, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                value: _autoMode,
                activeColor: theme.colorScheme.primary,
                onChanged: (v) => setState(() => _autoMode = v),
              ),
              
              const SizedBox(height: 16),
              Text(l10n.shopTimings, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 8),
              Material(
                color: isDark ? Colors.grey[900] : Colors.grey[50],
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.opening, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        subtitle: Text(_openingTime.format(context), style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                        onTap: () => _selectTime(context, true),
                      ),
                    ),
                    Container(width: 1, height: 40, color: isDark ? Colors.grey[800] : Colors.grey[200]),
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.closing, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        subtitle: Text(_closingTime.format(context), style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold)),
                        onTap: () => _selectTime(context, false),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              Text(l10n.location, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[50], 
                  borderRadius: BorderRadius.circular(12), 
                  border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!)
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.red),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _isLoadingLocation
                          ? Text(l10n.fetchingLocation, style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5)))
                          : Text(
                              _lat != null ? l10n.coordinates(_lat!.toStringAsFixed(6), _lng!.toStringAsFixed(6)) : l10n.locationNotDetected,
                              style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.w500),
                            ),
                    ),
                    IconButton(
                      icon: Icon(Icons.my_location, color: theme.colorScheme.primary), 
                      onPressed: _fetchCurrentLocation
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: authState.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18), 
                  backgroundColor: theme.colorScheme.onSurface, 
                  foregroundColor: theme.colorScheme.surface, 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: authState.isLoading 
                  ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) 
                  : Text(_shopId != null ? l10n.updateShop : l10n.createShop, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _villageController.dispose();
    _blockController.dispose();
    _districtController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }
}
