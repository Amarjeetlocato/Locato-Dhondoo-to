import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

/// Step 2 Component: Business Name, 10-Digit Mobile, Business Type & Operating Hours
class ShopStepInfo extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final String businessType;
  final TimeOfDay openingTime;
  final TimeOfDay closingTime;
  final bool acceptingOrders;
  final bool autoMode;
  final ValueChanged<String> onBusinessTypeChanged;
  final ValueChanged<TimeOfDay> onOpeningTimeChanged;
  final ValueChanged<TimeOfDay> onClosingTimeChanged;
  final ValueChanged<bool> onAcceptingOrdersChanged;
  final ValueChanged<bool> onAutoModeChanged;
  final VoidCallback onBackStep;
  final VoidCallback onNextStep;

  const ShopStepInfo({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.businessType,
    required this.openingTime,
    required this.closingTime,
    required this.acceptingOrders,
    required this.autoMode,
    required this.onBusinessTypeChanged,
    required this.onOpeningTimeChanged,
    required this.onClosingTimeChanged,
    required this.onAcceptingOrdersChanged,
    required this.onAutoModeChanged,
    required this.onBackStep,
    required this.onNextStep,
  });

  static const List<Map<String, String>> businessTypeOptions = [
    {'value': 'RETAIL', 'label': 'Retail Store'},
    {'value': 'GROCERY', 'label': 'Grocery / Kirana'},
    {'value': 'RESTAURANT', 'label': 'Restaurant / Cafe'},
    {'value': 'PHARMACY', 'label': 'Pharmacy / Medical'},
    {'value': 'SERVICE', 'label': 'Service Provider'},
    {'value': 'STREET_VENDOR', 'label': 'Street Vendor / Tehla (Mobile Cart)'},
    {'value': 'B2B_SUPPLIER', 'label': 'B2B Supplier / Wholesale'},
    {'value': 'OTHER', 'label': 'Other'},
  ];

  Future<void> _selectTime(BuildContext context, TimeOfDay initial,
      ValueChanged<TimeOfDay> onPicked) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked != null) onPicked(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Business / Shop Name Input
          TextFormField(
            controller: nameController,
            maxLength: 150,
            decoration: const InputDecoration(
              labelText: 'Business / Shop Name *',
              hintText: 'e.g. Dhondoo Mart & Groceries',
              prefixIcon: Icon(Icons.storefront_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().length < 3) {
                return 'Business name must be between 3 and 150 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // 10-Digit Mobile Contact Input
          TextFormField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            maxLength: 10,
            decoration: const InputDecoration(
              labelText: '10-Digit Mobile Contact Number *',
              hintText: 'e.g. 9876543210',
              prefixText: '+91 ',
              prefixIcon: Icon(Icons.phone_android_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || !RegExp(r'^[0-9]{10}$').hasMatch(v.trim())) {
                return 'Valid 10-digit mobile number is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Business Type Dropdown
          DropdownButtonFormField<String>(
            value: businessTypeOptions.any((e) => e['value'] == businessType)
                ? businessType
                : 'RETAIL',
            decoration: const InputDecoration(
              labelText: 'Business Category / Type *',
              prefixIcon: Icon(Icons.category_outlined),
              border: OutlineInputBorder(),
            ),
            items: businessTypeOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt['value'], child: Text(opt['label']!));
            }).toList(),
            onChanged: (val) {
              if (val != null) onBusinessTypeChanged(val);
            },
          ),
          const SizedBox(height: 20),

          // Operating Hours Pickers
          Text('Operating Hours *',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () =>
                      _selectTime(context, openingTime, onOpeningTimeChanged),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.openingTime,
                            style: const TextStyle(
                                fontSize: 10, color: Colors.grey)),
                        const SizedBox(height: 2),
                        Text(openingTime.format(context),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () =>
                      _selectTime(context, closingTime, onClosingTimeChanged),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.l10n.closingTime,
                            style: const TextStyle(
                                fontSize: 10, color: Colors.grey)),
                        const SizedBox(height: 2),
                        Text(closingTime.format(context),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Operational Toggles
          SwitchListTile(
            title: Text(context.l10n.acceptingCustomerOrders,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text(context.l10n.turnOnAcceptOrdersSub,
                style: const TextStyle(fontSize: 11)),
            value: acceptingOrders,
            activeColor: Colors.orange.shade800,
            onChanged: onAcceptingOrdersChanged,
          ),
          SwitchListTile(
            title: Text(context.l10n.autoOperationalStatus,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text(context.l10n.autoModeDesc,
                style: const TextStyle(fontSize: 11)),
            value: autoMode,
            activeColor: Colors.orange.shade800,
            onChanged: onAutoModeChanged,
          ),
          const SizedBox(height: 24),

          // Navigation Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: onBackStep,
                  child: const Text('Back'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: onNextStep,
                  child: const Text('Next: Location & Review'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
