void reloadPage() {
  // No-op on mobile/desktop native
}

String getDetectedWebPlatform() => 'unknown';

Future<bool> triggerPwaInstall() async => false;

bool checkPwaInstallable() => false;

bool checkPwaStandalone() => false;

void downloadFileDirectly(String url, {String? fileName}) {
  // No-op on mobile/desktop native
}
