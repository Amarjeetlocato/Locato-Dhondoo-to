import 'package:flutter/material.dart';
import 'package:locato/core/widgets/modular_components.dart';

class CategoriesWidget extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategoriesWidget({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return ModularCategoryBar(
      selectedCategory: selectedCategory,
      onCategorySelected: onCategorySelected,
    );
  }
}
