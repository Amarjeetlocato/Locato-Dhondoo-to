import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

/// Step 2 Component: Product Price, Stock Quantity, Stock Status & Smart Options
class ProductStepInventory extends StatelessWidget {
  final TextEditingController priceController;
  final TextEditingController quantityController;
  final String stockStatus;
  final String quality;
  final String orderType;
  final String visibility;
  final String badges;
  final ValueChanged<String> onStockStatusChanged;
  final ValueChanged<String> onQualityChanged;
  final ValueChanged<String> onOrderTypeChanged;
  final ValueChanged<String> onVisibilityChanged;
  final ValueChanged<String> onBadgesChanged;
  final VoidCallback onBackStep;
  final VoidCallback onNextStep;

  const ProductStepInventory({
    super.key,
    required this.priceController,
    required this.quantityController,
    required this.stockStatus,
    required this.quality,
    required this.orderType,
    required this.visibility,
    required this.badges,
    required this.onStockStatusChanged,
    required this.onQualityChanged,
    required this.onOrderTypeChanged,
    required this.onVisibilityChanged,
    required this.onBadgesChanged,
    required this.onBackStep,
    required this.onNextStep,
  });

  static const List<String> stockOptions = [
    'AVAILABLE',
    'LOW_STOCK',
    'OUT_OF_STOCK'
  ];
  static const List<String> qualityOptions = [
    'NEW',
    'PREMIUM',
    'STANDARD',
    'REFURBISHED',
    'USED',
    'ECONOMY'
  ];
  static const List<String> orderTypeOptions = [
    'STANDARD',
    'PRE_ORDER',
    'CUSTOM',
    'BULK'
  ];
  static const List<String> visibilityOptions = ['PUBLIC', 'PRIVATE', 'HIDDEN'];
  static const List<String> badgeOptions = [
    'REGULAR',
    'FEATURED',
    'BESTSELLER',
    'NEW_ARRIVAL',
    'DISCOUNT'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Unit Price Input
          TextFormField(
            controller: priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Unit Price (₹) *',
              hintText: 'e.g. 120',
              prefixText: '₹ ',
              prefixIcon: Icon(Icons.currency_rupee_rounded),
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Product price is required';
              final val = double.tryParse(v.trim());
              if (val == null || val < 0)
                return 'Price must be a positive number';
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Stock Quantity Input
          TextFormField(
            controller: quantityController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Stock Quantity *',
              hintText: 'e.g. 10',
              prefixIcon: Icon(Icons.inventory_2_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Stock quantity is required';
              final val = int.tryParse(v.trim());
              if (val == null || val < 0)
                return 'Quantity must be a positive number';
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Stock Status Dropdown
          DropdownButtonFormField<String>(
            value:
                stockOptions.contains(stockStatus) ? stockStatus : 'AVAILABLE',
            decoration: InputDecoration(
              labelText: context.l10n.stockAvailabilityStatus,
              prefixIcon: const Icon(Icons.check_circle_outline_rounded),
              border: const OutlineInputBorder(),
            ),
            items: stockOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt, child: Text(opt.replaceAll('_', ' ')));
            }).toList(),
            onChanged: (val) {
              if (val != null) onStockStatusChanged(val);
            },
          ),
          const SizedBox(height: 16),

          Text(
            'Smart Options (Pre-configured)',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Quality Tier Dropdown
          DropdownButtonFormField<String>(
            value: qualityOptions.contains(quality) ? quality : 'NEW',
            decoration: InputDecoration(
              labelText: context.l10n.qualityTier,
              prefixIcon: const Icon(Icons.verified_outlined),
              border: const OutlineInputBorder(),
            ),
            items: qualityOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt, child: Text(opt.replaceAll('_', ' ')));
            }).toList(),
            onChanged: (val) {
              if (val != null) onQualityChanged(val);
            },
          ),
          const SizedBox(height: 12),

          // Order Type Dropdown
          DropdownButtonFormField<String>(
            value:
                orderTypeOptions.contains(orderType) ? orderType : 'STANDARD',
            decoration: InputDecoration(
              labelText: context.l10n.orderTypeRequired,
              prefixIcon: const Icon(Icons.shopping_cart_outlined),
              border: const OutlineInputBorder(),
            ),
            items: orderTypeOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt, child: Text(opt.replaceAll('_', ' ')));
            }).toList(),
            onChanged: (val) {
              if (val != null) onOrderTypeChanged(val);
            },
          ),
          const SizedBox(height: 12),

          // Display Badges Dropdown
          DropdownButtonFormField<String>(
            value: badgeOptions.contains(badges) ? badges : 'REGULAR',
            decoration: InputDecoration(
              labelText: context.l10n.displayBadge,
              prefixIcon: const Icon(Icons.stars_outlined),
              border: const OutlineInputBorder(),
            ),
            items: badgeOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt, child: Text(opt.replaceAll('_', ' ')));
            }).toList(),
            onChanged: (val) {
              if (val != null) onBadgesChanged(val);
            },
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
                    backgroundColor: Colors.blue.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: onNextStep,
                  child: const Text('Next: Details & Review'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
