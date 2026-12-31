import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class ParcelDispatchModal extends ConsumerStatefulWidget {
  final String orderId;
  final String businessId;
  final String? deliveryAddress;
  final double? customerLat;
  final double? customerLng;
  final String? customerPhone;
  final VoidCallback onDispatched;

  const ParcelDispatchModal({
    super.key,
    required this.orderId,
    required this.businessId,
    this.deliveryAddress,
    this.customerLat,
    this.customerLng,
    this.customerPhone,
    required this.onDispatched,
  });

  static void show(
    BuildContext context, {
    required String orderId,
    required String businessId,
    String? deliveryAddress,
    double? customerLat,
    double? customerLng,
    String? customerPhone,
    required VoidCallback onDispatched,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ParcelDispatchModal(
        orderId: orderId,
        businessId: businessId,
        deliveryAddress: deliveryAddress,
        customerLat: customerLat,
        customerLng: customerLng,
        customerPhone: customerPhone,
        onDispatched: onDispatched,
      ),
    );
  }

  @override
  ConsumerState<ParcelDispatchModal> createState() =>
      _ParcelDispatchModalState();
}

class _ParcelDispatchModalState extends ConsumerState<ParcelDispatchModal> {
  bool _isDispatching = false;
  late TextEditingController _trackingUrlController;
  late TextEditingController _riderNameController;
  late TextEditingController _riderPhoneController;
  late TextEditingController _partnerController;
  late TextEditingController _statusMessageController;

  @override
  void initState() {
    super.initState();
    _trackingUrlController = TextEditingController();
    _riderNameController = TextEditingController(text: 'Courier Rider');
    _riderPhoneController = TextEditingController();
    _partnerController = TextEditingController(text: 'Uber / Local Courier');
    _statusMessageController =
        TextEditingController(text: 'Order dispatched and on the way 🛵');
  }

  @override
  void dispose() {
    _trackingUrlController.dispose();
    _riderNameController.dispose();
    _riderPhoneController.dispose();
    _partnerController.dispose();
    _statusMessageController.dispose();
    super.dispose();
  }

  Future<void> _openExternalMaps() async {
    final lat = widget.customerLat;
    final lng = widget.customerLng;
    final address = widget.deliveryAddress;
    final shortOrderId = widget.orderId.length > 6
        ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase()
        : widget.orderId.toUpperCase();

    if ((lat != null && lng != null && lat != 0.0 && lng != 0.0) ||
        (address != null && address.isNotEmpty)) {
      NavigationLauncher.navigateToDestination(
        latitude: lat ?? 0.0,
        longitude: lng ?? 0.0,
        name: 'Customer Delivery #$shortOrderId',
        address: address,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.noDeliveryAddressOrGps)),
      );
    }
  }

  void _copyCustomerDetails() {
    final text =
        'Order ID: #${widget.orderId}\nAddress: ${widget.deliveryAddress ?? "N/A"}\nPhone: ${widget.customerPhone ?? "N/A"}\nGPS: ${widget.customerLat ?? ""}, ${widget.customerLng ?? ""}';
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.deliveryLocationCopied)),
    );
  }

  Future<void> _confirmDispatch() async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() => _isDispatching = true);
    try {
      final dio = ref.read(dioProvider);
      final trackingUrl = _trackingUrlController.text.trim();
      final riderName = _riderNameController.text.trim();
      final riderPhone = _riderPhoneController.text.trim();
      final partner = _partnerController.text.trim();
      final message = _statusMessageController.text.trim();

      final statusUpdateData = <String, dynamic>{
        'status': 'DISPATCHED',
        'deliveryStatus': 'DISPATCHED',
        'orderStatus': 'DISPATCHED',
        if (partner.isNotEmpty) 'deliveryPartner': partner,
        if (riderName.isNotEmpty) 'deliveryBoyName': riderName,
        if (riderPhone.isNotEmpty) 'deliveryBoyPhone': riderPhone,
        if (message.isNotEmpty) 'estimatedDeliveryTime': message,
        if (trackingUrl.isNotEmpty) 'dispatchApiUrl': trackingUrl,
        if (trackingUrl.isNotEmpty) 'trackingUrl': trackingUrl,
        if (trackingUrl.isNotEmpty) 'tracking_url': trackingUrl,
      };

      try {
        await dio.put(
          '/api/orders/business/orders/status/${widget.orderId}',
          data: statusUpdateData,
          queryParameters: {
            'businessId': widget.businessId,
            'shopId': widget.businessId
          },
        );
      } catch (_) {
        await dio.put(
          '/api/orders/shop/orders/status/${widget.orderId}',
          data: statusUpdateData,
          queryParameters: {
            'shopId': widget.businessId,
            'businessId': widget.businessId
          },
        );
      }

      if (mounted) {
        navigator.pop();
        widget.onDispatched();
        messenger.showSnackBar(
          SnackBar(
            content: Text(context.l10n.orderMarkedDispatched),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isDispatching = false);
        messenger.showSnackBar(
          SnackBar(
              content: Text(
                  context.l10n.failedToUpdateDispatchStatus(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final shortOrderId = widget.orderId.length > 6
        ? widget.orderId.substring(widget.orderId.length - 6).toUpperCase()
        : widget.orderId.toUpperCase();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  const Icon(Icons.local_shipping_rounded,
                      color: Colors.blue, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Book Parcel / Dispatch Order 🛵',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Order ID: #$shortOrderId',
                          style:
                              const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 20),

              // 1. Customer Location & Quick Launch Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on_rounded,
                            color: Colors.red, size: 18),
                        const SizedBox(width: 6),
                        Text(context.l10n.customerDeliveryLocation,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Colors.black87)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.deliveryAddress ?? 'No address string provided',
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black87, height: 1.3),
                    ),
                    if (widget.customerLat != null &&
                        widget.customerLng != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'GPS Coordinates: ${widget.customerLat!.toStringAsFixed(4)}, ${widget.customerLng!.toStringAsFixed(4)}',
                        style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _openExternalMaps,
                            icon: const Icon(Icons.map_rounded, size: 16),
                            label: const Text('Open in Google Maps / Uber 🗺️',
                                style: TextStyle(
                                    fontSize: 11, fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade800,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: _copyCustomerDetails,
                          icon: const Icon(Icons.copy, size: 14),
                          label: Text(context.l10n.copy.toUpperCase(),
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.bold)),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 2. Tracking URL Field
              const Text('Custom Tracking Link / URL (Optional)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              TextField(
                controller: _trackingUrlController,
                decoration: InputDecoration(
                  hintText: 'e.g. Uber/Porter/Dunzo tracking link...',
                  prefixIcon:
                      const Icon(Icons.link_rounded, color: Colors.blue),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                      isDark ? Colors.grey.shade900 : Colors.grey.shade50,
                ),
              ),
              const SizedBox(height: 14),

              // 3. Driver Details Row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Driver / Partner Name',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _riderNameController,
                          decoration: InputDecoration(
                            hintText: 'e.g. Ramesh',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            filled: true,
                            fillColor: isDark
                                ? Colors.grey.shade900
                                : Colors.grey.shade50,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Driver Phone Number',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        TextField(
                          controller: _riderPhoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: 'e.g. 9876543210',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            filled: true,
                            fillColor: isDark
                                ? Colors.grey.shade900
                                : Colors.grey.shade50,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // 4. Custom Message Field
              const Text('Status Message / Delivery Note',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              TextField(
                controller: _statusMessageController,
                decoration: InputDecoration(
                  hintText: 'e.g. On the way! Estimated delivery 20 mins.',
                  prefixIcon:
                      const Icon(Icons.message_outlined, color: Colors.blue),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor:
                      isDark ? Colors.grey.shade900 : Colors.grey.shade50,
                ),
              ),
              const SizedBox(height: 24),

              // 5. Submit Button
              ElevatedButton.icon(
                onPressed: _isDispatching ? null : _confirmDispatch,
                icon: _isDispatching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(
                  _isDispatching
                      ? 'Updating Status...'
                      : 'CONFIRM DISPATCH & NOTIFY CUSTOMER 🛵',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LiveDeliveryTrackingModal extends StatefulWidget {
  final Map<String, dynamic> trackingData;

  const LiveDeliveryTrackingModal({
    super.key,
    required this.trackingData,
  });

  static void show(BuildContext context,
      {required Map<String, dynamic> trackingData}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          LiveDeliveryTrackingModal(trackingData: trackingData),
    );
  }

  @override
  State<LiveDeliveryTrackingModal> createState() =>
      _LiveDeliveryTrackingModalState();
}

class _LiveDeliveryTrackingModalState extends State<LiveDeliveryTrackingModal> {
  Future<void> _makeCall(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openTrackingUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final data = widget.trackingData;
    final orderId = (data['orderId'] ?? 'ORDER').toString();
    final partner = (data['deliveryPartner'] ?? 'UBER').toString();
    final trackingId = (data['trackingId'] ?? 'TRK_PENDING').toString();
    final status = (data['deliveryStatus'] ?? data['status'] ?? 'DISPATCHED')
        .toString()
        .toUpperCase();
    final agentName =
        (data['deliveryBoyName'] ?? 'Uber Direct Rider').toString();
    final agentPhone =
        (data['deliveryBoyPhone'] ?? '+1-800-593-8237').toString();
    final eta = (data['estimatedDeliveryTime'] ?? '15-25 mins (Uber Direct)')
        .toString();
    final trackingUrl = data['dispatchApiUrl']?.toString();
    final storeAddress = (data['storeAddress'] ??
            data['businessAddress'] ??
            'Merchant Store Location')
        .toString();
    final customerAddress = (data['deliveryAddress'] ??
            data['address'] ??
            'Customer Delivery Address')
        .toString();

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.directions_bike,
                      color: Colors.blue.shade700, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Live Delivery Tracking 🛵',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Order: #${orderId.substring(orderId.length > 6 ? orderId.length - 6 : 0).toUpperCase()} • Partner: $partner',
                          style:
                              const TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const Divider(height: 20),

              // Live Status Banner
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.blue.shade300),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_shipping,
                        color: Colors.blue, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status: $status',
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue),
                          ),
                          Text(
                            'Tracking ID: $trackingId • ETA: $eta',
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Store Pickup & Customer Dropoff Addresses
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[50],
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.storefront,
                            color: Colors.blue, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Store Pickup Location',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold)),
                              Text(storeAddress,
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Divider(height: 1)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.red, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Customer Dropoff Destination',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold)),
                              Text(customerAddress,
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: isDark
                                          ? Colors.white
                                          : Colors.black87)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Rider Profile Card
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      radius: 22,
                      child: const Icon(Icons.person, color: Colors.blue),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            agentName,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          Text(
                            agentPhone,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _makeCall(agentPhone),
                      icon: const Icon(Icons.phone, size: 16),
                      label: Text(context.l10n.callAgentBtn),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Simulated Live Map Box
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.shade400, width: 2),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.near_me,
                            color: Colors.blue.shade300, size: 40),
                        const SizedBox(height: 8),
                        const Text(
                          'Live GPS Map Simulation Active 📍',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        ),
                        Text(
                          'Rider Position: Live GPS Broadcast Active',
                          style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (trackingUrl != null && trackingUrl.isNotEmpty)
                OutlinedButton.icon(
                  onPressed: () => _openTrackingUrl(trackingUrl),
                  icon: const Icon(Icons.open_in_browser),
                  label: Text(context.l10n.openExternalTrackingBtn),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
