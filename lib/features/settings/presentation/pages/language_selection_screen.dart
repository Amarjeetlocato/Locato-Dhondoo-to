import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/localization/locale_provider.dart';

class LanguageSelectionScreen extends ConsumerWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final languages = [
      {'name': l10n.english, 'native': 'English', 'code': 'en'},
      {'name': l10n.hindi, 'native': 'हिन्दी', 'code': 'hi'},
      {'name': l10n.bengali, 'native': 'বাংলা', 'code': 'bn'},
      {'name': l10n.marathi, 'native': 'मराठी', 'code': 'mr'},
      {'name': l10n.tamil, 'native': 'தமிழ்', 'code': 'ta'},
      {'name': l10n.telugu, 'native': 'తెలుగు', 'code': 'te'},
      {'name': l10n.kannada, 'native': 'ಕನ್ನಡ', 'code': 'kn'},
      {'name': l10n.malayalam, 'native': 'മലയാളം', 'code': 'ml'},
      {'name': l10n.gujarati, 'native': 'ગુજરાતી', 'code': 'gu'},
      {'name': l10n.punjabi, 'native': 'ਪੰਜਾਬी', 'code': 'pa'},
      {'name': l10n.odia, 'native': 'ଓଡ଼ିଆ', 'code': 'or'},
      {'name': l10n.assamese, 'native': 'অসমীয়া', 'code': 'as'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.selectLanguage),
      ),
      body: ListView.separated(
        itemCount: languages.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final lang = languages[index];
          final isSelected = currentLocale.languageCode == lang['code'];

          return ListTile(
            title: Text(lang['native']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(lang['name']!),
            trailing: isSelected 
              ? Icon(Icons.check_circle, color: theme.colorScheme.primary) 
              : null,
            onTap: () {
              ref.read(localeProvider.notifier).setLocale(Locale(lang['code']!));
              context.pop();
            },
          );
        },
      ),
    );
  }
}
