import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class CreateReceiptWidget extends StatelessWidget {
  final bool hasShop;

  const CreateReceiptWidget({
    super.key,
    required this.hasShop,
  });

  @override
  Widget build(BuildContext context) {
    if (!hasShop) return const SizedBox.shrink();
    final l10n = context.l10n;

    return ProfileMenuItem(
      icon: Icons.receipt_long_outlined,
      title: l10n.createReceipt,
      onTap: () => context.push('${AppRoutes.orders}/create-receipt'),
    );
  }
}
