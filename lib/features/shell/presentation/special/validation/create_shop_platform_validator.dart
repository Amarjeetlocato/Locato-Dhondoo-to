import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/utils/platform_utils.dart';
import '../qr/create_shop_qr_dialog.dart';

class CreateShopPlatformValidator {
  CreateShopPlatformValidator._();

  /// Returns `true` if the device is a Desktop OS (Windows, macOS, Linux) or Desktop Web.
  static bool isDesktopDevice(BuildContext context) {
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      return true;
    }

    if (kIsWeb) {
      final platform = getDetectedWebPlatform();
      final width = MediaQuery.of(context).size.width;
      if ((platform == 'windows' ||
              platform == 'mac' ||
              platform == 'linux' ||
              platform == 'desktop') &&
          width > 900) {
        return true;
      }
    }

    return false;
  }

  /// Validates platform before opening Create Shop form.
  /// If desktop is detected, blocks navigation and pops up the QR Code Dialog.
  /// Returns `true` if allowed (mobile), `false` if blocked (desktop).
  static bool validateMobileForShopCreation(BuildContext context) {
    if (isDesktopDevice(context)) {
      CreateShopQrDialog.show(context);
      return false;
    }
    return true;
  }
}
