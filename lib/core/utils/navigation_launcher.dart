import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/features/orders/presentation/pages/shop_payment_qr_modal.dart';

class NavigationLauncher {
  NavigationLauncher._();

  /// Formats distance with meter-level precision for < 1km and kilometer precision for >= 1km
  /// Example: 0.0 km -> "< 10 m", 0.05 km -> "50 m", 0.12 km -> "120 m", 1.24 km -> "1.2 km"
  static String formatDistance(double? distanceInKm) {
    if (distanceInKm == null || distanceInKm < 0.0) return '';
    if (distanceInKm < 1.0) {
      final meters = (distanceInKm * 1000).round();
      if (meters < 10) return '< 10 m';
      return '$meters m';
    }
    return '${distanceInKm.toStringAsFixed(1)} km';
  }

  /// Triggers the native Android OS system app chooser (Google Maps, Uber, Rapido, etc.)
  /// without opening any custom Flutter dialog/bottom sheet.
  static Future<void> navigateToDestination({
    required double latitude,
    required double longitude,
    String? name,
    String? address,
  }) async {
    final cleanName = name?.trim() ?? '';
    final cleanAddress = address?.trim() ?? '';

    // 1. If valid coordinates are available, launch native geo: intent with coordinates
    if (latitude != 0.0 && longitude != 0.0) {
      final label =
          cleanName.isNotEmpty ? '(${Uri.encodeComponent(cleanName)})' : '';
      final geoUri =
          Uri.parse('geo:$latitude,$longitude?q=$latitude,$longitude$label');
      try {
        if (await canLaunchUrl(geoUri)) {
          final launched =
              await launchUrl(geoUri, mode: LaunchMode.externalApplication);
          if (launched) return;
        }
      } catch (_) {}
    } else if (cleanAddress.isNotEmpty || cleanName.isNotEmpty) {
      // 2. If only address is available, launch geo:0,0?q=address
      final query = Uri.encodeComponent(
          cleanAddress.isNotEmpty ? cleanAddress : cleanName);
      final geoUri = Uri.parse('geo:0,0?q=$query');
      try {
        if (await canLaunchUrl(geoUri)) {
          final launched =
              await launchUrl(geoUri, mode: LaunchMode.externalApplication);
          if (launched) return;
        }
      } catch (_) {}
    }

    // 3. Fallback to Google Maps driving directions with externalApplication mode
    await openGoogleMaps(
      latitude: latitude,
      longitude: longitude,
      address: address,
      name: name,
    );
  }

  /// Direct redirect to native system app chooser (replaces old custom bottom sheet modal)
  static void showDirectionsSheet(
    BuildContext context, {
    required double latitude,
    required double longitude,
    String? shopName,
    String? shopAddress,
    double? distanceKm,
  }) {
    navigateToDestination(
      latitude: latitude,
      longitude: longitude,
      name: shopName,
      address: shopAddress,
    );
  }

  /// Opens Google Maps with driving directions
  static Future<void> openGoogleMaps({
    required double latitude,
    required double longitude,
    String? address,
    String? name,
  }) async {
    final destination = (latitude != 0.0 && longitude != 0.0)
        ? '$latitude,$longitude'
        : (address?.trim().isNotEmpty == true
            ? Uri.encodeComponent(address!.trim())
            : (name?.trim().isNotEmpty == true
                ? Uri.encodeComponent(name!.trim())
                : ''));

    final Uri uri = destination.isNotEmpty
        ? Uri.parse(
            'https://www.google.com/maps/dir/?api=1&destination=$destination&travelmode=driving')
        : Uri.parse('https://www.google.com/maps');

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (_) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  /// Opens Uber with pickup pre-set to user's current GPS location and dropoff pre-set to shop coordinates
  static Future<void> openUber({
    required double latitude,
    required double longitude,
    String? name,
    String? address,
  }) async {
    final encodedName = Uri.encodeComponent(name ?? 'Shop');
    final encodedAddress = Uri.encodeComponent(address ?? '');

    final Uri uberUri = Uri.parse(
      'https://m.uber.com/ul/?action=setPickup&pickup=my_location'
      '&dropoff[latitude]=$latitude'
      '&dropoff[longitude]=$longitude'
      '&dropoff[nickname]=$encodedName'
      '&dropoff[formatted_address]=$encodedAddress',
    );

    try {
      if (await canLaunchUrl(uberUri)) {
        await launchUrl(uberUri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uberUri, mode: LaunchMode.platformDefault);
      }
    } catch (_) {
      await launchUrl(uberUri, mode: LaunchMode.platformDefault);
    }
  }

  /// Opens native device map intent (geo:)
  static Future<void> openNativeMap({
    required double latitude,
    required double longitude,
    String? name,
  }) async {
    final encodedName = Uri.encodeComponent(name ?? 'Destination');
    final Uri geoUri = Uri.parse(
        'geo:$latitude,$longitude?q=$latitude,$longitude($encodedName)');

    try {
      if (await canLaunchUrl(geoUri)) {
        await launchUrl(geoUri, mode: LaunchMode.externalApplication);
      } else {
        await openGoogleMaps(
            latitude: latitude, longitude: longitude, name: name);
      }
    } catch (_) {
      await openGoogleMaps(
          latitude: latitude, longitude: longitude, name: name);
    }
  }

  /// Cleans raw phone input: strips non-digit characters,
  /// strips any country-code prefixes like +91, 91, 0,
  /// and returns a clean 10-digit standard mobile number.
  static String cleanPhoneNumber(String? raw) {
    if (raw == null) return '';
    var s = raw.trim();
    // Remove all non-numeric characters
    s = s.replaceAll(RegExp(r'[^0-9]'), '');
    if (s.isEmpty) return '';

    // If starts with 91 and has 12 digits (e.g. 919876543210 -> 9876543210)
    if (s.length == 12 && s.startsWith('91')) {
      s = s.substring(2);
    } else if (s.length == 11 && s.startsWith('0')) {
      s = s.substring(1);
    } else if (s.length > 10) {
      // If still longer than 10 digits, extract the last 10 digits
      s = s.substring(s.length - 10);
    }

    return s;
  }

  /// Triggers native Android system phone dialer / app chooser (Phone, Truecaller, WhatsApp, etc.)
  static Future<bool> makePhoneCall(String? rawPhone) async {
    if (rawPhone == null) return false;
    final cleanPhone = cleanPhoneNumber(rawPhone);
    if (cleanPhone.isEmpty) return false;

    final Uri phoneUri = Uri.parse('tel:$cleanPhone');
    try {
      if (await canLaunchUrl(phoneUri)) {
        return await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      } else {
        return await launchUrl(phoneUri);
      }
    } catch (_) {
      try {
        return await launchUrl(phoneUri);
      } catch (_) {
        return false;
      }
    }
  }

  /// Triggers native Android OS system Share sheet
  static Future<void> shareLocationOrAddress({
    required double latitude,
    required double longitude,
    String? name,
    String? address,
  }) async {
    final mapUrl = (latitude != 0.0 && longitude != 0.0)
        ? 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude'
        : (address?.trim().isNotEmpty == true
            ? 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address!.trim())}'
            : '');
    final text = [
      if (name != null && name.trim().isNotEmpty) name.trim(),
      if (address != null && address.trim().isNotEmpty) address.trim(),
      if (mapUrl.isNotEmpty) mapUrl,
    ].join('\n');

    await Share.share(text);
  }

  /// Directly triggers native Android system UPI app chooser (GPay, PhonePe, Paytm, BHIM, Cred, etc.)
  static Future<bool> launchUpiPayment({
    required String upiId,
    required String shopName,
    required String orderId,
    required double amount,
  }) async {
    final cleanUpi = upiId.trim();
    if (cleanUpi.isEmpty) return false;

    final amountStr = amount.toStringAsFixed(2);
    final cleanShopName =
        shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '').trim();
    final shortOrderId =
        orderId.length > 6 ? orderId.substring(orderId.length - 6) : orderId;

    final upiUriString =
        'upi://pay?pa=$cleanUpi&pn=${Uri.encodeComponent(cleanShopName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';
    final Uri upiUri = Uri.parse(upiUriString);

    try {
      if (await canLaunchUrl(upiUri)) {
        final launched =
            await launchUrl(upiUri, mode: LaunchMode.externalApplication);
        if (launched) return true;
      }
      return await launchUrl(upiUri, mode: LaunchMode.externalApplication);
    } catch (_) {
      try {
        return await launchUrl(upiUri);
      } catch (_) {
        return false;
      }
    }
  }

  /// Fetches shop's UPI ID and immediately triggers native Android system UPI app chooser dialog.
  /// If UPI ID is missing, opens the QR modal as fallback.
  static void payOrderViaUpi(
    BuildContext context, {
    required WidgetRef ref,
    required String shopId,
    required String shopName,
    required String orderId,
    required double amount,
  }) {
    ShopPaymentQrModal.show(
      context,
      shopId: shopId,
      shopName: shopName,
      orderId: orderId,
      amount: amount,
    );
  }
}
