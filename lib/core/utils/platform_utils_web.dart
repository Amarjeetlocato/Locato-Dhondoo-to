import 'dart:async';
import 'dart:html' as html;
import 'dart:js' as js;

void reloadPage() {
  html.window.location.reload();
}

String getDetectedWebPlatform() {
  final userAgent = html.window.navigator.userAgent.toLowerCase();
  if (userAgent.contains('android')) return 'android';
  if (userAgent.contains('iphone') ||
      userAgent.contains('ipad') ||
      userAgent.contains('ipod')) {
    return 'ios';
  }
  if (userAgent.contains('win')) return 'windows';
  if (userAgent.contains('mac')) return 'mac';
  if (userAgent.contains('linux')) return 'linux';
  return 'desktop';
}

Future<bool> triggerPwaInstall() async {
  try {
    final completer = Completer<bool>();
    final result = js.context.callMethod('promptPwaInstall');
    if (result is Future) {
      result.then((v) => completer.complete(v == true));
    } else {
      completer.complete(result == true);
    }
    return await completer.future;
  } catch (_) {
    return false;
  }
}

bool checkPwaInstallable() {
  try {
    return js.context.callMethod('isPwaInstallable') == true;
  } catch (_) {
    return false;
  }
}

bool checkPwaStandalone() {
  try {
    return js.context.callMethod('isPwaStandalone') == true;
  } catch (_) {
    return false;
  }
}

void downloadFileDirectly(String url, {String? fileName}) {
  try {
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', fileName ?? 'app-release.apk')
      ..style.display = 'none';
    html.document.body?.children.add(anchor);
    anchor.click();
    anchor.remove();
  } catch (e) {
    try {
      html.window.location.href = url;
    } catch (_) {}
  }
}
