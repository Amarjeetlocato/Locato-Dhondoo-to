/// 📜 Subscription Response DTO (Matches Backend SubscriptionResponse.java 100%)
class SubscriptionModel {
  final String id;
  final String customerId;
  final String planId;
  final String gateway;
  final String? gatewaySubscriptionId;
  final String status;
  final String? startDate;
  final String? nextBillingDate;
  final String? endDate;
  final int? remainingSeconds;
  final String? createdAt;
  final String? updatedAt;

  const SubscriptionModel({
    required this.id,
    required this.customerId,
    required this.planId,
    required this.gateway,
    this.gatewaySubscriptionId,
    required this.status,
    this.startDate,
    this.nextBillingDate,
    this.endDate,
    this.remainingSeconds,
    this.createdAt,
    this.updatedAt,
  });

  bool get isActive => status.toUpperCase() == 'ACTIVE';
  bool get isPaused => status.toUpperCase() == 'PAUSED';
  bool get isCancelled => status.toUpperCase() == 'CANCELLED';
  bool get isExpired => status.toUpperCase() == 'EXPIRED';

  int get calculatedRemainingSeconds {
    if (remainingSeconds != null && remainingSeconds! > 0) {
      return remainingSeconds!;
    }
    if (endDate != null && endDate!.isNotEmpty) {
      final parsed = DateTime.tryParse(endDate!);
      if (parsed != null) {
        final diff = parsed.difference(DateTime.now()).inSeconds;
        return diff > 0 ? diff : 0;
      }
    }
    return 0;
  }

  String formatRemainingTime([int? secondsOverride]) {
    final secs = secondsOverride ?? calculatedRemainingSeconds;
    if (secs <= 0) return 'EXPIRED';
    final days = secs ~/ 86400;
    final hours = (secs % 86400) ~/ 3600;
    final minutes = (secs % 3600) ~/ 60;
    final seconds = secs % 60;

    final String hStr = hours.toString().padLeft(2, '0');
    final String mStr = minutes.toString().padLeft(2, '0');
    final String sStr = seconds.toString().padLeft(2, '0');

    if (days > 0) {
      return '${days}d ${hStr}h ${mStr}m ${sStr}s';
    }
    return '${hStr}h ${mStr}m ${sStr}s';
  }

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    int? remSecs;
    if (json['remainingSeconds'] != null) {
      remSecs = (json['remainingSeconds'] as num).toInt();
    }
    return SubscriptionModel(
      id: (json['id'] ?? json['subscriptionId'] ?? '').toString(),
      customerId: (json['customerId'] ?? '').toString(),
      planId: (json['planId'] ?? '').toString(),
      gateway: (json['gateway'] ?? 'RAZORPAY').toString(),
      gatewaySubscriptionId: json['gatewaySubscriptionId']?.toString(),
      status: (json['status'] ?? 'PENDING').toString(),
      startDate: json['startDate']?.toString(),
      nextBillingDate: json['nextBillingDate']?.toString(),
      endDate: json['endDate']?.toString(),
      remainingSeconds: remSecs,
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'planId': planId,
      'gateway': gateway,
      if (gatewaySubscriptionId != null)
        'gatewaySubscriptionId': gatewaySubscriptionId,
      'status': status,
      if (startDate != null) 'startDate': startDate,
      if (nextBillingDate != null) 'nextBillingDate': nextBillingDate,
      if (endDate != null) 'endDate': endDate,
      if (remainingSeconds != null) 'remainingSeconds': remainingSeconds,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
