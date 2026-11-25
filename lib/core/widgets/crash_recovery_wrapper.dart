import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../services/crash_reporter.dart';
import '../router/app_router.dart';

import 'package:locato/l10n/app_localizations.dart';

class CrashRecoveryWrapper extends StatefulWidget {
  final Widget child;
  const CrashRecoveryWrapper({super.key, required this.child});

  @override
  State<CrashRecoveryWrapper> createState() => _CrashRecoveryWrapperState();
}

class _CrashRecoveryWrapperState extends State<CrashRecoveryWrapper> {
  @override
  void initState() {
    super.initState();
    _checkCrash();
  }

  Future<void> _checkCrash() async {
    // Only display crash recovery fallback on native mobile (Android/iOS) apps,
    // never on the web / PWA where the user is already on the web version.
    if (kIsWeb) return;

    final crashed = await CrashReporter.checkPreviousCrash();
    if (mounted && crashed) {
      _showCrashDialog();
    }
  }

  void _showCrashDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final navContext = rootNavigatorKey.currentContext;
      if (navContext == null) return;
      final l10n = AppLocalizations.of(navContext)!;

      showDialog(
        context: navContext,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(l10n.appRecovery),
          content: Text(
            l10n.appRecoveredFromCrash,
          ),
          actions: [
            TextButton(
              onPressed: () async {
                await CrashReporter.clearCrashFlag();
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(l10n.stayInApp.toUpperCase()),
            ),
            ElevatedButton(
              onPressed: () async {
                await CrashReporter.clearCrashFlag();
                await BrowserFallback.openWebVersion();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: Text(l10n.openWebVersion.toUpperCase()),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
