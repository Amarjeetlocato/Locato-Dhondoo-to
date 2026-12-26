import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/deployment_version_service.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class VersionCheckListener extends ConsumerWidget {
  final Widget child;
  const VersionCheckListener({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final versionState = ref.watch(deploymentVersionProvider);

    if (!versionState.hasNewDeployment) return child;

    return Stack(
      children: [
        child,
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFF1E293B), // Dark slate banner
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade400, width: 1.5),
              ),
              child: Row(
                children: [
                  Icon(Icons.rocket_launch_rounded, color: Colors.amber.shade400, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          kIsWeb ? context.l10n.newWebsiteDeploymentTitle : 'New App Update Available!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          context.l10n.deploymentCommitsCompare(
                            versionState.shortCurrentCommit,
                            versionState.shortServerCommit,
                          ),
                          style: TextStyle(
                            color: Colors.grey.shade300,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade400,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      ref.read(deploymentVersionProvider.notifier).moveToLatestDeployment();
                    },
                    icon: const Icon(Icons.refresh, size: 16, color: Colors.black),
                    label: Text(
                      kIsWeb ? context.l10n.moveToLatestDeployment : 'UPDATE APP',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
