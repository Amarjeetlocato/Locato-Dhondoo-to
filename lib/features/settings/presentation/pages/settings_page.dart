import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/error/error_translator.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../shop/presentation/controllers/shop_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/config/environment_config.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: Stack(
        children: [
          ListView(
            children: [
              _buildSectionHeader(l10n.account),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: Text(l10n.changeEmail),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showChangeEmailDialog(context),
              ),
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: Text(l10n.changePassword),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.forgotPassword),
              ),
              const Divider(),
              _buildSectionHeader(l10n.preferences),
              ListTile(
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.languageSelection),
              ),
              ListTile(
                leading: Icon(theme.brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode),
                title: Text(l10n.themeModeSystem), // Simplified for now
                onTap: () {
                   ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.themeModeSystem))
                  );
                },
              ),
              const Divider(),
              _buildSectionHeader(l10n.support),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: Text(l10n.helpSupport),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.about),
                onTap: () {},
              ),
              const Divider(),
              _buildSectionHeader(l10n.dangerZone, color: Colors.red),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text(l10n.logout, style: const TextStyle(color: Colors.red)),
                onTap: () async {
                  await ref.read(isLoggedInProvider.notifier).logout();
                  if (context.mounted) context.go(AppRoutes.login);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(l10n.deleteAccount, style: const TextStyle(color: Colors.red)),
                onTap: () => _showDeleteAccountDialog(context),
              ),
              if (!EnvironmentConfig.isProduction) ...[
                const Divider(),
                _buildSectionHeader('Developer Options', color: Colors.orange),
                ListTile(
                  leading: const Icon(Icons.developer_mode, color: Colors.orange),
                  title: Text(l10n.developerTools),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.devTools),
                ),
              ],
              const Divider(),
              _buildVersionInfo(),
              const SizedBox(height: 40),
            ],
          ),
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildVersionInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          Text(
            'Version ${EnvironmentConfig.appVersion} (${EnvironmentConfig.buildNumber})',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          if (EnvironmentConfig.gitCommit != 'unknown') ...[
            const SizedBox(height: 4),
            Text(
              'Commit: ${EnvironmentConfig.gitCommit}',
              style: const TextStyle(color: Colors.grey, fontSize: 10),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            'Build Date: ${EnvironmentConfig.buildDate}',
            style: const TextStyle(color: Colors.grey, fontSize: 10),
          ),
          const SizedBox(height: 4),
          Text(
            'Environment: ${EnvironmentConfig.environment.toUpperCase()}',
            style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: color ?? Colors.grey[600],
        ),
      ),
    );
  }

  void _showChangeEmailDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.changeEmail),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: '${l10n.email} ...'),
          keyboardType: TextInputType.emailAddress,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              setState(() => _isLoading = true);
              try {
                await ref.read(customerProfileControllerProvider.notifier).updateProfile(email: controller.text);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.successfullyUpdated)),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.failedToUpdateEmail(e.toString()))),
                  );
                }
              } finally {
                if (mounted) setState(() => _isLoading = false);
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteAccount, style: const TextStyle(color: Colors.red)),
        content: Text(l10n.confirmDeleteAccount),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              final error = await ref.read(isLoggedInProvider.notifier).deleteAccount();
              if (context.mounted) {
                Navigator.pop(context);
                if (error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, error))));
                } else {
                  context.go(AppRoutes.login);
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }
}
