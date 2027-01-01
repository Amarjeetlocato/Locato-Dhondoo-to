import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/deployment_version_service.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class VersionCheckListener extends ConsumerWidget {
  final Widget child;
  const VersionCheckListener({super.key, required this.child});

  /// Feature toggle: Set to `true` to re-enable version check banner in production
  static const bool isEnabled = false;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!isEnabled) return child;

    final versionState = ref.watch(deploymentVersionProvider);

    final showBanner = versionState.hasNewDeployment ||
        versionState.isDownloading ||
        versionState.error != null ||
        (versionState.downloadStatus != null &&
            versionState.downloadStatus!.contains('STEP'));

    if (!showBanner) return child;

    final isError = versionState.error != null ||
        (versionState.downloadStatus != null &&
            versionState.downloadStatus!.startsWith('❌'));

    return Stack(
      children: [
        child,
        Positioned(
          bottom: 20,
          left: 12,
          right: 12,
          child: Material(
            elevation: 16,
            borderRadius: BorderRadius.circular(16),
            color: isError
                ? const Color(0xFF450A0A)
                : const Color(0xFF0F172A), // Red for error, slate for update
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isError ? Colors.redAccent : Colors.amber.shade400,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (isError
                                  ? Colors.redAccent
                                  : Colors.amber.shade400)
                              .withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isError
                              ? Icons.bug_report_rounded
                              : (versionState.isDownloading
                                  ? Icons.download_for_offline_rounded
                                  : Icons.rocket_launch_rounded),
                          color: isError
                              ? Colors.redAccent
                              : Colors.amber.shade400,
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
                              versionState.downloadStatus ??
                                  (kIsWeb
                                      ? context.l10n.newWebsiteDeploymentTitle
                                      : 'New App Update Available!'),
                              style: TextStyle(
                                color: isError
                                    ? Colors.red.shade100
                                    : Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              versionState.error != null
                                  ? 'Diagnostic Failure: ${versionState.error}'
                                  : (versionState.isDownloading
                                      ? 'Downloading update... Please wait'
                                      : context.l10n.deploymentCommitsCompare(
                                          versionState.shortCurrentCommit,
                                          versionState.shortServerCommit,
                                        )),
                              style: TextStyle(
                                color: isError
                                    ? Colors.red.shade200
                                    : Colors.grey.shade400,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (!versionState.isDownloading && !isError) ...[
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade400,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            ref
                                .read(deploymentVersionProvider.notifier)
                                .moveToLatestDeployment();
                          },
                          icon: const Icon(Icons.refresh,
                              size: 16, color: Colors.black),
                          label: Text(
                            kIsWeb
                                ? context.l10n.moveToLatestDeployment
                                : 'UPDATE NOW',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                        ),
                      ],
                      if (isError) ...[
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70),
                          onPressed: () {
                            ref
                                .read(deploymentVersionProvider.notifier)
                                .clearError();
                          },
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
                              value: versionState.downloadProgress > 0
                                  ? versionState.downloadProgress
                                  : null,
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
