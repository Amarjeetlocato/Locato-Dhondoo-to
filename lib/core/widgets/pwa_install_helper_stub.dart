class PwaInstallPlatformHelper {
  static bool isPwaInstallable() => false;
  static bool isPwaStandalone() => false;
  static Future<bool> promptPwaInstall() async => false;
  static void setupListeners({
    required Function() onInstallAvailable,
    required Function() onInstalled,
  }) {}
}
