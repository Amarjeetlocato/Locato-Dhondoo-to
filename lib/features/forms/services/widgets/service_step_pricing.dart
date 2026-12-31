import 'package:flutter/material.dart';
import 'package:locato/features/forms/services/service_duration_picker.dart';

/// Step 2 Component: Service Price, Clock Stopwatch Duration Selector & Smart Default Configuration
class ServiceStepPricing extends StatelessWidget {
  final TextEditingController priceController;
  final TextEditingController categoryController;
  final String currentDuration;
  final String orderType;
  final String suggestion;
  final String badges;
  final String visibility;
  final ValueChanged<String> onDurationChanged;
  final ValueChanged<String> onOrderTypeChanged;
  final ValueChanged<String> onSuggestionChanged;
  final ValueChanged<String> onBadgesChanged;
  final ValueChanged<String> onVisibilityChanged;
  final VoidCallback onBackStep;
  final VoidCallback onNextStep;

  const ServiceStepPricing({
    super.key,
    required this.priceController,
    required this.categoryController,
    required this.currentDuration,
    required this.orderType,
    required this.suggestion,
    required this.badges,
    required this.visibility,
    required this.onDurationChanged,
    required this.onOrderTypeChanged,
    required this.onSuggestionChanged,
    required this.onBadgesChanged,
    required this.onVisibilityChanged,
    required this.onBackStep,
    required this.onNextStep,
  });

  static const List<String> orderTypeOptions = [
    'ON_SITE',
    'BOOKING',
    'REMOTE',
    'STANDARD'
  ];
  static const List<String> suggestionOptions = [
    'RECOMMENDED',
    'POPULAR',
    'BEST_VALUE',
    'DEFAULT'
  ];
  static const List<String> badgeOptions = [
    'TOP_RATED',
    'FEATURED',
    'NEW',
    'REGULAR'
  ];
  static const List<String> visibilityOptions = ['PUBLIC', 'PRIVATE', 'HIDDEN'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Input Field
          TextFormField(
            controller: priceController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Service Price (₹) *',
              hintText: 'e.g. 499',
              prefixText: '₹ ',
              prefixIcon: Icon(Icons.currency_rupee_rounded),
              border: OutlineInputBorder(),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty)
                return 'Service price is required';
              final val = double.tryParse(v.trim());
              if (val == null || val < 0)
                return 'Price must be a positive number';
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Category Input Field
          TextFormField(
            controller: categoryController,
            decoration: const InputDecoration(
              labelText: 'Category *',
              hintText: 'e.g. Home Repairs, Salon, Cleaning...',
              prefixIcon: Icon(Icons.category_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Category is required' : null,
          ),
          const SizedBox(height: 18),

          // Interactive Clock / Stopwatch Duration Picker
          ServiceDurationPicker(
            currentDuration: currentDuration,
            onDurationChanged: onDurationChanged,
          ),
          const SizedBox(height: 18),

          // Smart Defaults Options Section
          Text(
            'Smart Configurations (Pre-configured)',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Order Type Dropdown
          DropdownButtonFormField<String>(
            value: orderTypeOptions.contains(orderType) ? orderType : 'ON_SITE',
            decoration: const InputDecoration(
              labelText: 'Service Delivery / Order Type',
              prefixIcon: Icon(Icons.location_on_outlined),
              border: OutlineInputBorder(),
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

          // Suggestion Dropdown
          DropdownButtonFormField<String>(
            value: suggestionOptions.contains(suggestion)
                ? suggestion
                : 'RECOMMENDED',
            decoration: const InputDecoration(
              labelText: 'Suggestion Tag',
              prefixIcon: Icon(Icons.thumb_up_outlined),
              border: OutlineInputBorder(),
            ),
            items: suggestionOptions.map((opt) {
              return DropdownMenuItem(
                  value: opt, child: Text(opt.replaceAll('_', ' ')));
            }).toList(),
            onChanged: (val) {
              if (val != null) onSuggestionChanged(val);
            },
          ),
          const SizedBox(height: 12),

          // Badges Dropdown
          DropdownButtonFormField<String>(
            value: badgeOptions.contains(badges) ? badges : 'TOP_RATED',
            decoration: const InputDecoration(
              labelText: 'Display Badge',
              prefixIcon: Icon(Icons.star_outline_rounded),
              border: OutlineInputBorder(),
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
                    backgroundColor: Colors.teal,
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
