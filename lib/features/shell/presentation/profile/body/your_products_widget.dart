import 'package:flutter/material.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class YourProductsWidget extends StatelessWidget {
  final VoidCallback onTap;

  const YourProductsWidget({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ProfileMenuItem(
      icon: Icons.inventory_2_outlined,
      title: l10n.yourProducts,
      onTap: onTap,
    );
  }
}
