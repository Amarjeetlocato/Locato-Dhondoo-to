import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/localization/locale_provider.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/l10n/app_localizations.dart';

class LanguageSelectionScreen extends ConsumerWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final languages = [
      {'name': l10n.english, 'native': 'English', 'code': 'en'},
      {'name': l10n.telugu, 'native': 'తెలుగు (Telugu)', 'code': 'te'},
      {'name': l10n.hindi, 'native': 'हिन्दी (Hindi)', 'code': 'hi'},
      {'name': l10n.tamil, 'native': 'தமிழ் (Tamil)', 'code': 'ta'},
      {'name': l10n.kannada, 'native': 'ಕನ್ನಡ (Kannada)', 'code': 'kn'},
      {'name': l10n.malayalam, 'native': 'മലയാളം (Malayalam)', 'code': 'ml'},
      {'name': l10n.marathi, 'native': 'मराठी (Marathi)', 'code': 'mr'},
      {'name': l10n.bengali, 'native': 'বাংলা (Bengali)', 'code': 'bn'},
      {'name': l10n.gujarati, 'native': 'ગુજરાતી (Gujarati)', 'code': 'gu'},
      {'name': l10n.punjabi, 'native': 'ਪੰਜਾਬੀ (Punjabi)', 'code': 'pa'},
      {'name': l10n.odia, 'native': 'ଓଡ଼ିଆ (Odia)', 'code': 'or'},
      {'name': l10n.assamese, 'native': 'অসমীয়া (Assamese)', 'code': 'as'},
      {'name': l10n.urdu, 'native': 'اردو (Urdu)', 'code': 'ur'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.selectLanguage),
      ),
      body: Column(
        children: [
          // Auto-detect Language Action Tile
          ListTile(
            tileColor:
                theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
            leading: const Icon(Icons.my_location_rounded, color: Colors.blue),
            title: Text(
              l10n.autoDetectLanguage,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Text(
              l10n.autoDetectLanguageSub,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            onTap: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(context.l10n.detectingGpsLanguage),
                  duration: const Duration(seconds: 2),
                ),
              );
              await ref.read(localeProvider.notifier).resetManualOverride();
              final pos = await ref
                  .read(locationServiceProvider.notifier)
                  .getCurrentLocation();
              if (pos != null) {
                await ref
                    .read(localeProvider.notifier)
                    .autoDetectFromPosition(pos);
              }
              if (context.mounted) {
                context.pop();
              }
            },
          ),
          const Divider(height: 1),

          Expanded(
            child: ListView.separated(
              itemCount: languages.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final lang = languages[index];
                final isSelected = currentLocale.languageCode == lang['code'];

                return ListTile(
                  title: Text(lang['native']!,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(lang['name']!),
                  trailing: isSelected
                      ? Icon(Icons.check_circle,
                          color: theme.colorScheme.primary)
                      : null,
                  onTap: () {
                    ref
                        .read(localeProvider.notifier)
                        .setLocale(Locale(lang['code']!));
                    context.pop();
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
