import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/error/error_translator.dart';
import '../../../../core/services/deployment_version_service.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../shop/presentation/controllers/shop_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/config/environment_config.dart';
import '../../../../core/widgets/app_footer.dart';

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
    final deploymentState = ref.watch(deploymentVersionProvider);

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
                leading: const Icon(Icons.person_outline),
                title: Text(l10n.editProfileName),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _showEditNameDialog(context),
              ),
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
                leading: Icon(theme.brightness == Brightness.dark
                    ? Icons.light_mode
                    : Icons.dark_mode),
                title: Text(l10n.themeModeSystem),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.themeModeSystem)),
                  );
                },
              ),
              if (!EnvironmentConfig.isProduction) ...[
                const Divider(),
                _buildSectionHeader(l10n.deploymentAndSystemVersion),
                _buildDeploymentCard(context, ref, deploymentState),
              ],
              const Divider(),
              _buildSectionHeader(l10n.support),
              ListTile(
                leading: const Icon(Icons.help_outline, color: Colors.blue),
                title: Text(l10n.helpSupport),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.helpSupport),
              ),
              ListTile(
                leading: const Icon(Icons.gavel_outlined),
                title: Text(l10n.termsOfService),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.terms),
              ),
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: Text(l10n.privacyPolicy),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.privacy),
              ),
              ListTile(
                leading: const Icon(Icons.system_update_outlined,
                    color: Colors.blue),
                title: Text(l10n.checkForUpdates),
                trailing: deploymentState.isChecking
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.chevron_right),
                onTap: () =>
                    _handleCheckForUpdates(context, ref, deploymentState),
              ),
              const Divider(),
              _buildSectionHeader(l10n.dangerZone, color: Colors.red),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: Text(l10n.logout,
                    style: const TextStyle(color: Colors.red)),
                onTap: () async {
                  await ref.read(isLoggedInProvider.notifier).logout();
                  if (context.mounted) context.go(AppRoutes.login);
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: Text(l10n.deleteAccount,
                    style: const TextStyle(color: Colors.red)),
                onTap: () => _showDeleteAccountDialog(context),
              ),
              if (!EnvironmentConfig.isProduction) ...[
                const Divider(),
                _buildSectionHeader(l10n.developerOptions,
                    color: Colors.orange),
                ListTile(
                  leading:
                      const Icon(Icons.developer_mode, color: Colors.orange),
                  title: Text(l10n.developerTools),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.devTools),
                ),
              ],
              const Divider(),
              _buildVersionInfo(deploymentState),
              const SizedBox(height: 20),
              const AppFooter(),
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

  Future<void> _handleCheckForUpdates(
      BuildContext context, WidgetRef ref, DeploymentVersionState state) async {
    final notifier = ref.read(deploymentVersionProvider.notifier);
    final l10n = context.l10n;
    await notifier.checkForUpdates();
    final updatedState = ref.read(deploymentVersionProvider);

    if (!mounted) return;

    if (updatedState.hasNewDeployment) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.system_update_rounded, color: Colors.blue),
              const SizedBox(width: 8),
              Text(l10n.updateAvailable,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          content: Text(
            l10n.newDeploymentVersionReady,
            style: const TextStyle(fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(context.l10n.later),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(ctx).pop();
                notifier.moveToLatestDeployment();
              },
              icon: const Icon(Icons.rocket_launch_rounded, size: 18),
              label: Text(l10n.updateNow,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_outline,
                  color: Colors.greenAccent, size: 18),
              const SizedBox(width: 8),
              Text(context.l10n.runningLatestVersion),
            ],
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildDeploymentCard(
      BuildContext context, WidgetRef ref, DeploymentVersionState state) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: state.hasNewDeployment
              ? Colors.amber.shade700
              : (isDark ? Colors.grey.shade800 : Colors.grey.shade300),
          width: state.hasNewDeployment ? 1.5 : 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  state.hasNewDeployment
                      ? Icons.system_update_rounded
                      : Icons.cloud_done_rounded,
                  color: state.hasNewDeployment
                      ? Colors.amber.shade800
                      : Colors.green,
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.hasNewDeployment
                            ? l10n.newDeploymentAvailable
                            : l10n.latestDeploymentActive,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: state.hasNewDeployment
                              ? (isDark
                                  ? Colors.amber.shade400
                                  : Colors.amber.shade900)
                              : (isDark ? Colors.white : Colors.black87),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Running Commit: ${state.shortCurrentCommit}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (state.isChecking)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  IconButton(
                    icon: const Icon(Icons.refresh, size: 20),
                    tooltip: l10n.checkForDeploymentUpdates,
                    onPressed: () {
                      ref
                          .read(deploymentVersionProvider.notifier)
                          .checkForUpdates();
                    },
                  ),
              ],
            ),
            if (state.hasNewDeployment) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.amber.shade900.withValues(alpha: 0.3)
                      : Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber.shade400),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.runningOlderCommitBuild,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? Colors.amber.shade200
                            : Colors.amber.shade900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Current Commit: ${state.shortCurrentCommit}\nLatest Deployed Commit: ${state.shortServerCommit}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.grey.shade300 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber.shade700,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          ref
                              .read(deploymentVersionProvider.notifier)
                              .moveToLatestDeployment();
                        },
                        icon: const Icon(Icons.rocket_launch_rounded),
                        label: Text(
                          l10n.moveToLatestDeployment,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              Text(
                l10n.appRunningLatestDeployedBuild,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVersionInfo(DeploymentVersionState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Column(
        children: [
          Text(
            'Version ${EnvironmentConfig.appVersion} (${EnvironmentConfig.buildNumber})',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          if (!EnvironmentConfig.isProduction) ...[
            if (EnvironmentConfig.gitCommit != 'unknown') ...[
              const SizedBox(height: 4),
              Text(
                'Commit: ${EnvironmentConfig.gitCommit}',
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
            ],
            if (state.serverCommit != null &&
                state.serverCommit != 'unknown') ...[
              const SizedBox(height: 2),
              Text(
                'Latest Server Commit: ${state.serverCommit}',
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
              style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 10,
                  fontWeight: FontWeight.bold),
            ),
          ],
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

  void _showEditNameDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentName =
        ref.read(customerProfileControllerProvider).value?.fullName ??
            ref.read(authControllerProvider).value?.fullName ??
            '';
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.editProfileName),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(labelText: l10n.fullName),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              final val = controller.text.trim();
              if (val.length < 2) return;
              setState(() => _isLoading = true);
              try {
                await ref
                    .read(customerProfileControllerProvider.notifier)
                    .updateProfile(fullName: val);
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.successfullyUpdated)),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${l10n.somethingWentWrong}: $e')),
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

  void _showChangeEmailDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentEmail =
        ref.read(customerProfileControllerProvider).value?.email ??
            ref.read(authControllerProvider).value?.email ??
            '';
    final controller = TextEditingController(text: currentEmail);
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
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              setState(() => _isLoading = true);
              try {
                await ref
                    .read(customerProfileControllerProvider.notifier)
                    .updateProfile(email: controller.text.trim());
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.successfullyUpdated)),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(l10n.failedToUpdateEmail(e.toString()))),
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
    final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
    final hasShop = dashboard != null &&
        (dashboard['shopId'] != null ||
            dashboard['businessId'] != null ||
            dashboard['id'] != null);
    final shopName =
        dashboard?['businessName'] ?? dashboard?['shopName'] ?? 'Your Shop';
    final shopId =
        (dashboard?['shopId'] ?? dashboard?['businessId'] ?? dashboard?['id'])
            ?.toString();

    final warningContent = hasShop
        ? '⚠️ WARNING: You own an active shop ("$shopName"). Deleting your account will also permanently close your shop and remove all your products, reels, and services from Dhondoo To.\n\nAre you sure you want to proceed?'
        : l10n.confirmDeleteAccount;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          hasShop ? 'Delete Account & Close Shop?' : l10n.deleteAccount,
          style:
              const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        content: Text(warningContent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              // 1. If user owns a shop, delete/close shop in shop-service first
              if (hasShop && shopId != null && shopId.isNotEmpty) {
                try {
                  await ref
                      .read(shopManagementControllerProvider.notifier)
                      .deleteShop(shopId);
                } catch (e) {
                  debugPrint('⚠️ [DELETE ACCOUNT] Error closing shop: $e');
                }
              }

              // 2. Delete user account in userRegistry & revoke Google Auth
              final error =
                  await ref.read(isLoggedInProvider.notifier).deleteAccount();
              if (context.mounted) {
                if (error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content:
                          Text(ErrorTranslator.translate(context, error))));
                } else {
                  context.go(AppRoutes.login);
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade800,
              foregroundColor: Colors.white,
            ),
            child: Text(hasShop ? 'Delete & Close Shop' : l10n.delete),
          ),
        ],
      ),
    );
  }
}
