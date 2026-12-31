import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shopping_list/presentation/widgets/list_scanner_bottom_sheet.dart';

class ScannerWidget extends ConsumerWidget {
  const ScannerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return IconButton(
      tooltip: 'Scan QR Code',
      icon: Icon(Icons.qr_code_scanner,
          color: theme.colorScheme.onSurface, size: 24),
      onPressed: () => ListScannerBottomSheet.show(context),
    );
  }
}
