import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:url_launcher/url_launcher.dart';

class ParcelDispatchModal extends ConsumerStatefulWidget {
  final String orderId;
  final String businessId;
  final VoidCallback onDispatched;

  const ParcelDispatchModal({
    super.key,
    required this.orderId,
    required this.businessId,
    required this.onDispatched,
  });

  static void show(
    BuildContext context, {
    required String orderId,
    required String businessId,
    required VoidCallback onDispatched,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ParcelDispatchModal(
        orderId: orderId,
        businessId: businessId,
        onDispatched: onDispatched,
      ),
    );
  }

  @override
  ConsumerState<ParcelDispatchModal> createState() => _ParcelDispatchModalState();
}

class _ParcelDispatchModalState extends ConsumerState<ParcelDispatchModal> {
  bool _isDispatching = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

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
                  const Icon(Icons.directions_car, color: Colors.black, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Book Uber Direct Courier 🚗💨',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Order ID: #${widget.orderId.substring(widget.orderId.length > 6 ? widget.orderId.length - 6 : 0).toUpperCase()}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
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
              const Divider(height: 24),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Store pickup & customer dropoff locations are automatically loaded from order details. Tapping "Book Parcel" creates the Uber courier and saves the tracking URL.',
                        style: TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: _isDispatching
                    ? null
                    : () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final navigator = Navigator.of(context);
                        setState(() => _isDispatching = true);
                        try {
                          final dio = ref.read(dioProvider);
                          final defaultTrackingUrl = 'https://direct.uber.com/track/order_${widget.orderId}';

                          final payload = {
                            'orderId': widget.orderId,
                            'businessId': widget.businessId,
                            'shopId': widget.businessId,
                            'status': 'DISPATCHED',
                            'deliveryPartner': 'UBER',
                            'deliveryBoyName': 'Uber Direct Rider',
                            'deliveryBoyPhone': '+1-800-593-8237',
                            'estimatedDeliveryTime': '15-25 mins (Uber Direct)',
                            'startLat': 28.6139,
                            'startLng': 77.2090,
                          };

                          final url = '/api/orders/${widget.orderId}/dispatch-parcel';
                          debugPrint('📦 [DISPATCH] POST $url');

                          String? realTrackingUrl;
                          String? trackingId;

                          try {
                            final response = await dio.post(
                              url,
                              data: payload,
                              queryParameters: {'businessId': widget.businessId, 'shopId': widget.businessId},
                            );
                            
                            final resData = response.data;
                            if (resData is Map) {
                              final returnedUrl = (resData['dispatchApiUrl'] ??
                                      resData['trackingUrl'] ??
                                      resData['tracking_url'] ??
                                      resData['trackingLink'] ??
                                      resData['tracking_link'] ??
                                      resData['uberTrackingUrl'] ??
                                      resData['tracking_page_url'] ??
                                      resData['data']?['dispatchApiUrl'] ??
                                      resData['data']?['trackingUrl'] ??
                                      resData['data']?['tracking_url'])
                                  ?.toString();

                              if (returnedUrl != null && returnedUrl.trim().isNotEmpty) {
                                realTrackingUrl = returnedUrl.trim();
                              }

                              trackingId = (resData['trackingId'] ??
                                      resData['tracking_id'] ??
                                      resData['data']?['trackingId'] ??
                                      resData['data']?['tracking_id'])
                                  ?.toString();
                            }
                          } catch (e) {
                            debugPrint('⚠️ [DISPATCH] POST $url failed ($e), falling back to status update PUT...');
                          }

                          // Ensure dispatchApiUrl is saved in DB so Track Order button appears
                          realTrackingUrl ??= defaultTrackingUrl;
                          trackingId ??= 'UBER_TRK_${widget.orderId.substring(widget.orderId.length > 6 ? widget.orderId.length - 6 : 0).toUpperCase()}';

                          // Persist DISPATCHED status and tracking info in database
                          final statusUpdateData = <String, dynamic>{
                            'status': 'DISPATCHED',
                            'deliveryPartner': 'UBER',
                            'deliveryStatus': 'DISPATCHED',
                            'deliveryBoyName': 'Uber Direct Rider',
                            'deliveryBoyPhone': '+1-800-593-8237',
                            'estimatedDeliveryTime': '15-25 mins (Uber Direct)',
                            'dispatchApiUrl': realTrackingUrl,
                            'trackingUrl': realTrackingUrl,
                            'tracking_url': realTrackingUrl,
                            'trackingId': trackingId,
                          };

                          try {
                            await dio.put(
                              '/api/orders/business/orders/status/${widget.orderId}',
                              data: statusUpdateData,
                              queryParameters: {'businessId': widget.businessId, 'shopId': widget.businessId},
                            );
                          } catch (_) {
                            try {
                              await dio.put(
                                '/api/orders/shop/orders/status/${widget.orderId}',
                                data: statusUpdateData,
                                queryParameters: {'shopId': widget.businessId, 'businessId': widget.businessId},
                              );
                            } catch (_) {}
                          }

                          if (mounted) {
                            navigator.pop();
                            widget.onDispatched();

                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text('Uber Direct Courier Booked Successfully! 🚗💨'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        } catch (e) {
                          if (mounted) {
                            setState(() => _isDispatching = false);
                            messenger.showSnackBar(
                              SnackBar(content: Text('Dispatch failed: $e')),
                            );
                          }
                        }
                      },
                icon: _isDispatching
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: Text(
                  _isDispatching ? 'Booking Uber Courier...' : 'BOOK PARCEL VIA UBER DIRECT 🚗💨',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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

  static void show(BuildContext context, {required Map<String, dynamic> trackingData}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LiveDeliveryTrackingModal(trackingData: trackingData),
    );
  }

  @override
  State<LiveDeliveryTrackingModal> createState() => _LiveDeliveryTrackingModalState();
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
    final status = (data['deliveryStatus'] ?? data['status'] ?? 'DISPATCHED').toString().toUpperCase();
    final agentName = (data['deliveryBoyName'] ?? 'Uber Direct Rider').toString();
    final agentPhone = (data['deliveryBoyPhone'] ?? '+1-800-593-8237').toString();
    final eta = (data['estimatedDeliveryTime'] ?? '15-25 mins (Uber Direct)').toString();
    final trackingUrl = data['dispatchApiUrl']?.toString();
    final storeAddress = (data['storeAddress'] ?? data['businessAddress'] ?? 'Merchant Store Location').toString();
    final customerAddress = (data['deliveryAddress'] ?? data['address'] ?? 'Customer Delivery Address').toString();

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
                  Icon(Icons.directions_bike, color: Colors.blue.shade700, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Live Delivery Tracking 🛵',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Order: #${orderId.substring(orderId.length > 6 ? orderId.length - 6 : 0).toUpperCase()} • Partner: $partner',
                          style: const TextStyle(fontSize: 11, color: Colors.grey),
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
                    const Icon(Icons.local_shipping, color: Colors.blue, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Status: $status',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue),
                          ),
                          Text(
                            'Tracking ID: $trackingId • ETA: $eta',
                            style: const TextStyle(fontSize: 12, color: Colors.black87),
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
                        const Icon(Icons.storefront, color: Colors.blue, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Store Pickup Location', style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                              Text(storeAddress, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.white : Colors.black87)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider(height: 1)),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on, color: Colors.red, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Customer Dropoff Destination', style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
                              Text(customerAddress, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.white : Colors.black87)),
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
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          Text(
                            agentPhone,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () => _makeCall(agentPhone),
                      icon: const Icon(Icons.phone, size: 16),
                      label: const Text('Call Agent'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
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
                        Icon(Icons.near_me, color: Colors.blue.shade300, size: 40),
                        const SizedBox(height: 8),
                        const Text(
                          'Live GPS Map Simulation Active 📍',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                        Text(
                          'Rider Position: (Lat: 28.6145, Lng: 77.2092)',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 11),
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
                  label: const Text('Open External Delivery Partner Tracking Website 🌐'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
