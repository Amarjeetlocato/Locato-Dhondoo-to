import 'package:flutter/material.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class YourServicesWidget extends StatelessWidget {
  final VoidCallback onTap;

  const YourServicesWidget({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ProfileMenuItem(
      icon: Icons.build_circle_outlined,
      title: l10n.yourServices,
      onTap: onTap,
    );
  }
}
