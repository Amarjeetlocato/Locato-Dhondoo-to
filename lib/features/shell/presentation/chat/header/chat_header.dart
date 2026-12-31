import 'package:flutter/material.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'settings_widget.dart';
import 'search_widget.dart';

class ChatHeader extends StatelessWidget {
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;

  const ChatHeader({
    super.key,
    required this.searchController,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 10, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.messages,
                style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1),
              ),
              const SettingsWidget(),
            ],
          ),
        ),
        SearchWidget(
          controller: searchController,
          onChanged: onSearchChanged,
        ),
      ],
    );
  }
}
