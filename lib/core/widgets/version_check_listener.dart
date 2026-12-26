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

    if (!versionState.hasNewDeployment && !versionState.isDownloading) return child;

    return Stack(
      children: [
        child,
        Positioned(
          bottom: 20,
          left: 16,
          right: 16,
          child: Material(
            elevation: 12,
            borderRadius: BorderRadius.circular(16),
            color: const Color(0xFF0F172A), // Deep Slate theme
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.amber.shade400, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade400.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          versionState.isDownloading
                              ? Icons.download_for_offline_rounded
                              : Icons.rocket_launch_rounded,
                          color: Colors.amber.shade400,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              versionState.isDownloading
                                  ? (versionState.downloadStatus ?? 'Downloading Update...')
                                  : (kIsWeb ? context.l10n.newWebsiteDeploymentTitle : 'New App Update Available!'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              versionState.isDownloading
                                  ? 'Downloading in background... Please wait'
                                  : context.l10n.deploymentCommitsCompare(
                                      versionState.shortCurrentCommit,
                                      versionState.shortServerCommit,
                                    ),
                              style: TextStyle(
                                color: Colors.grey.shade400,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!versionState.isDownloading) ...[
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade400,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            ref.read(deploymentVersionProvider.notifier).moveToLatestDeployment();
                          },
                          icon: const Icon(Icons.refresh, size: 16, color: Colors.black),
                          label: Text(
                            kIsWeb ? context.l10n.moveToLatestDeployment : 'UPDATE NOW',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (versionState.isDownloading) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: versionState.downloadProgress > 0 ? versionState.downloadProgress : null,
                              backgroundColor: Colors.white12,
                              color: Colors.amber.shade400,
                              minHeight: 8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${(versionState.downloadProgress * 100).toInt()}%',
                          style: TextStyle(
                            color: Colors.amber.shade400,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
