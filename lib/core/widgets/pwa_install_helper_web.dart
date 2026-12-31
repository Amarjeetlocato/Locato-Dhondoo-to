// ignore_for_file: avoid_web_libraries_in_flutter
import 'dart:js' as js;

class PwaInstallPlatformHelper {
  static bool isPwaInstallable() {
    try {
      final res = js.context.callMethod('isPwaInstallable');
      return res == true;
    } catch (_) {
      return false;
    }
  }

  static bool isPwaStandalone() {
    try {
      final res = js.context.callMethod('isPwaStandalone');
      return res == true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> promptPwaInstall() async {
    try {
      final res = js.context.callMethod('promptPwaInstall');
      if (res != null) {
        // Handle JS Promise
        final outcome =
            await js.context['Promise'].callMethod('resolve', [res]);
        return outcome == true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  static void setupListeners({
    required Function() onInstallAvailable,
    required Function() onInstalled,
  }) {
    try {
      js.context['onPwaInstallAvailable'] = () {
        onInstallAvailable();
      };
      js.context['onPwaInstalled'] = () {
        onInstalled();
      };
    } catch (_) {}
  }
}
