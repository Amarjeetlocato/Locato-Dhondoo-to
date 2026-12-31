import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/core/widgets/safe_back_button.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

class HelpSupportPage extends ConsumerWidget {
  const HelpSupportPage({super.key});

  Future<void> _launchUrlString(BuildContext context, String urlString) async {
    try {
      final Uri uri = Uri.parse(urlString);
      final launched =
          await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        await launchUrl(uri);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(context.l10n.couldNotOpenLink(e.toString(), urlString)),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _launchEmail(BuildContext context, WidgetRef ref) async {
    final user = ref.read(authControllerProvider).value;
    final userId = user?.userId ?? 'Anonymous';
    final email = user?.email ?? 'N/A';
    final devicePlatform =
        kIsWeb ? 'Web' : (Platform.isIOS ? 'iOS' : 'Android');

    final subject = Uri.encodeComponent('Support Request - Dhondoo To');
    final body = Uri.encodeComponent(
      'User ID: $userId\nEmail: $email\nApp Version: ${EnvironmentConfig.appVersion} (${EnvironmentConfig.buildNumber})\nPlatform: $devicePlatform\n-----------------------------------\nPlease describe your issue here:\n\n',
    );

    final mailUrl = 'mailto:dhondooto@gmail.com?subject=$subject&body=$body';
    await _launchUrlString(context, mailUrl);
  }

  Future<void> _launchWhatsApp(BuildContext context) async {
    final message = Uri.encodeComponent(
        'Hi Dhondoo Support! I need help with my account/order.');
    final whatsappUrl =
        'https://whatsapp.com/channel/0029VbE2nPu2Jl8JPsYZpp3x?text=$message';
    await _launchUrlString(context, whatsappUrl);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        leading: const SafeBackButton(),
        title: Text(
          l10n.helpSupportHub,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
                      : [const Color(0xFFEFF6FF), const Color(0xFFDBEAFE)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.support_agent_rounded,
                        color: Colors.blue, size: 32),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.howCanWeHelpYou,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.helpHubSubtitle,
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Direct Support Section Header
            Text(
              l10n.directSupportChannels,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // 1. WhatsApp Support Card
            _buildSupportCard(
              context,
              title: l10n.whatsAppSupport,
              subtitle: l10n.whatsAppSupportSub,
              icon: Icons.chat_bubble_rounded,
              iconColor: const Color(0xFF25D366),
              badgeColor: const Color(0xFFDCFCE7),
              onTap: () => _launchWhatsApp(context),
            ),

            const SizedBox(height: 12),

            // 2. Email Support Card
            _buildSupportCard(
              context,
              title: l10n.emailSupport,
              subtitle: l10n.emailSupportSub,
              icon: Icons.mark_email_read_rounded,
              iconColor: const Color(0xFF2563EB),
              badgeColor: const Color(0xFFDBEAFE),
              onTap: () => _launchEmail(context, ref),
            ),

            const SizedBox(height: 28),

            // Official Media & Social Channels Header
            Text(
              l10n.officialVideoGuidesAndSocials,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // 3. YouTube Guides Card
            _buildSupportCard(
              context,
              title: l10n.youTubeChannelAndGuides,
              subtitle: l10n.youTubeChannelSub,
              icon: Icons.play_circle_fill_rounded,
              iconColor: const Color(0xFFFF0000),
              badgeColor: const Color(0xFFFEE2E2),
              onTap: () => _launchUrlString(context,
                  'https://youtube.com/@dhondooto?si=A0zpBt-CL7dJrFVh'),
            ),

            const SizedBox(height: 12),

            // 4. Instagram Card
            _buildSupportCard(
              context,
              title: l10n.instagramHandle,
              subtitle: l10n.instagramHandleSub,
              icon: Icons.camera_alt_rounded,
              iconColor: const Color(0xFFE1306C),
              badgeColor: const Color(0xFFFCE7F3),
              onTap: () => _launchUrlString(context,
                  'https://www.instagram.com/dhondooto?xtok=MW1mZ3NidHFlMjBybw=='),
            ),

            const SizedBox(height: 12),

            // 5. Facebook Card
            _buildSupportCard(
              context,
              title: l10n.facebookPage,
              subtitle: l10n.facebookPageSub,
              icon: Icons.facebook_rounded,
              iconColor: const Color(0xFF1877F2),
              badgeColor: const Color(0xFFE0F2FE),
              onTap: () => _launchUrlString(context,
                  'https://www.facebook.com/profile.php?id=61595925161057&mibextid=rS40aB7S9Ucbxw6v'),
            ),

            const SizedBox(height: 32),
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color badgeColor,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color:
                      isDark ? iconColor.withValues(alpha: 0.18) : badgeColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
