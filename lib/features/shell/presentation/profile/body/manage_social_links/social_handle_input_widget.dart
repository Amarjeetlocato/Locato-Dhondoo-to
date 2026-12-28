import 'package:flutter/material.dart';

class SocialHandleInputWidget extends StatelessWidget {
  final String platform;
  final String label;
  final IconData icon;
  final TextEditingController controller;

  const SocialHandleInputWidget({
    super.key,
    required this.platform,
    required this.label,
    required this.icon,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}
