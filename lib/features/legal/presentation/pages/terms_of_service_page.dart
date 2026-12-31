import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/localization/locale_provider.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/features/legal/data/legal_content_repository.dart';
import 'package:locato/features/legal/presentation/widgets/legal_language_button.dart';
import 'package:locato/l10n/app_localizations.dart';

class TermsOfServicePage extends ConsumerWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeProvider);
    final sections =
        LegalContentRepository.getTermsSections(currentLocale.languageCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.termsOfService,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.explore);
            }
          },
        ),
        actions: [
          const LegalLanguageButton(),
          IconButton(
            icon: const Icon(Icons.privacy_tip_outlined),
            tooltip: l10n.privacyPolicy,
            onPressed: () => context.push(AppRoutes.privacy),
          ),
        ],
      ),
      body: SelectionArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Badge
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark
                        ? Colors.blueGrey.shade800
                        : Colors.blueGrey.shade200,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.gavel_rounded,
                              color: theme.colorScheme.primary, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dhondoo To — ${l10n.termsOfService}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w900, fontSize: 16),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.governedUnderIndianLaw,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.65),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Wrap(
                      spacing: 16,
                      runSpacing: 6,
                      children: [
                        Text(l10n.effectiveDateLabel,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w600)),
                        Text(l10n.lastUpdatedLabel,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w600)),
                        Text(l10n.jurisdictionLabel,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              ...sections.map(
                (section) => _buildSection(
                  theme: theme,
                  title: section.title,
                  content: section.content,
                ),
              ),

              const SizedBox(height: 16),

              // Bottom Navigation Actions
              Center(
                child: Column(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => context.push(AppRoutes.privacy),
                      icon: const Icon(Icons.privacy_tip_rounded, size: 18),
                      label: Text(l10n.readPrivacyPolicy),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppRoutes.explore);
                        }
                      },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(l10n.acknowledgeAndClose),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.allRightsReservedFooter,
                      style: TextStyle(
                        fontSize: 11,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              const AppFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required ThemeData theme,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.55,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}
