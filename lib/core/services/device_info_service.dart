import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/foundation.dart';

class DeviceData {
  final String appVersion;
  final String buildNumber;
  final String platform;
  final String deviceModel;
  final String manufacturer;
  final String osVersion;
  final String deviceId;
  final String networkType;
  final String screenResolution;
  final String country;
  final String city;

  DeviceData({
    required this.appVersion,
    required this.buildNumber,
    required this.platform,
    required this.deviceModel,
    required this.manufacturer,
    required this.osVersion,
    required this.deviceId,
    this.networkType = 'UNKNOWN',
    this.screenResolution = '',
    this.country = '',
    this.city = '',
  });
}

class DeviceInfoService {
  static Future<DeviceData> getInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    final packageInfo = await PackageInfo.fromPlatform();
    
    String platform = 'UNKNOWN';
    String model = 'UNKNOWN';
    String manufacturer = 'UNKNOWN';
    String osVersion = 'UNKNOWN';
    String deviceId = 'UNKNOWN';

    if (kIsWeb) {
      platform = 'WEB';
      final webInfo = await deviceInfo.webBrowserInfo;
      model = webInfo.browserName.name;
      manufacturer = webInfo.vendor ?? 'UNKNOWN';
      osVersion = webInfo.userAgent ?? 'UNKNOWN';
      deviceId = webInfo.productSub ?? 'UNKNOWN';
    } else if (Platform.isAndroid) {
      platform = 'ANDROID';
      final android = await deviceInfo.androidInfo;
      model = android.model;
      manufacturer = android.manufacturer;
      osVersion = android.version.release;
      deviceId = android.id;
    } else if (Platform.isIOS) {
      platform = 'IOS';
      final ios = await deviceInfo.iosInfo;
      model = ios.model;
      manufacturer = 'APPLE';
      osVersion = ios.systemVersion;
      deviceId = ios.identifierForVendor ?? 'UNKNOWN';
    }

    return DeviceData(
      appVersion: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
      platform: platform,
      deviceModel: model,
      manufacturer: manufacturer,
      osVersion: osVersion,
      deviceId: deviceId,
    );
  }
}
