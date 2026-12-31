import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/localization/locale_provider.dart';
import 'package:locato/features/legal/data/legal_content_repository.dart';
import 'package:locato/l10n/app_localizations.dart';

class LegalLanguageButton extends ConsumerWidget {
  const LegalLanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final l10n = AppLocalizations.of(context)!;

    return IconButton(
      icon: const Icon(Icons.translate_rounded),
      tooltip: l10n.selectLanguage,
      onPressed: () {
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (sheetCtx) {
            return SafeArea(
              child: DraggableScrollableSheet(
                initialChildSize: 0.6,
                minChildSize: 0.4,
                maxChildSize: 0.85,
                expand: false,
                builder: (_, scrollController) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                        child: Row(
                          children: [
                            const Icon(Icons.translate_rounded, size: 22),
                            const SizedBox(width: 10),
                            Text(
                              l10n.selectLanguage,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      Expanded(
                        child: ListView.separated(
                          controller: scrollController,
                          itemCount:
                              LegalContentRepository.supportedLanguages.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (_, index) {
                            final lang = LegalContentRepository
                                .supportedLanguages[index];
                            final code = lang['code']!;
                            final isSelected =
                                currentLocale.languageCode == code;

                            return ListTile(
                              title: Text(
                                lang['native']!,
                                style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.w800
                                      : FontWeight.w500,
                                ),
                              ),
                              trailing: isSelected
                                  ? Icon(
                                      Icons.check_circle_rounded,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    )
                                  : null,
                              onTap: () {
                                ref
                                    .read(localeProvider.notifier)
                                    .setLocale(Locale(code));
                                Navigator.pop(sheetCtx);
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
