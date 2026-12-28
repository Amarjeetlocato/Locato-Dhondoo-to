import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Notification Settings',
      icon: const Icon(Icons.settings_outlined, color: Colors.black87),
      onPressed: () => context.push('/notification-settings'),
    );
  }
}
