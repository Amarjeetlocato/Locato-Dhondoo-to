import 'package:flutter/material.dart';

/// Step Progress Indicator for Guided Product Creation Studio
class ProductStepProgressBar extends StatelessWidget {
  final int currentStep;
  final bool hasImages;
  final bool hasPricing;
  final bool hasTitle;
  final ValueChanged<int> onStepSelected;

  const ProductStepProgressBar({
    super.key,
    required this.currentStep,
    required this.hasImages,
    required this.hasPricing,
    required this.hasTitle,
    required this.onStepSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: theme.colorScheme.surface,
      child: Row(
        children: [
          _StepChip(
            number: 1,
            label: 'Product Photos',
            isActive: currentStep == 0,
            isCompleted: hasImages,
            onTap: () => onStepSelected(0),
          ),
          const Expanded(child: Divider(indent: 8, endIndent: 8)),
          _StepChip(
            number: 2,
            label: 'Price & Stock',
            isActive: currentStep == 1,
            isCompleted: hasPricing,
            onTap: () => onStepSelected(1),
          ),
          const Expanded(child: Divider(indent: 8, endIndent: 8)),
          _StepChip(
            number: 3,
            label: 'Details & Review',
            isActive: currentStep == 2,
            isCompleted: hasTitle,
            onTap: () => onStepSelected(2),
          ),
        ],
      ),
    );
  }
}

class _StepChip extends StatelessWidget {
  final int number;
  final String label;
  final bool isActive;
  final bool isCompleted;
  final VoidCallback onTap;

  const _StepChip({
    required this.number,
    required this.label,
    required this.isActive,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: isCompleted
                ? Colors.green
                : (isActive ? Colors.blue.shade700 : Colors.grey.shade300),
            child: isCompleted
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : Text(
                    '$number',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isActive ? Colors.white : Colors.black87,
                    ),
                  ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              color: isActive ? Colors.blue.shade700 : Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
