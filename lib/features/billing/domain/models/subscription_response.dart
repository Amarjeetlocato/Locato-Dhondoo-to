class SubscriptionModel {
  final String id;
  final String customerId;
  final String? planId;
  final String? gateway;
  final String? gatewaySubscriptionId;
  final String status;
  final String? startDate;
  final String? nextBillingDate;
  final String? endDate;
  final String? createdAt;
  final String? updatedAt;

  const SubscriptionModel({
    required this.id,
    required this.customerId,
    this.planId,
    this.gateway,
    this.gatewaySubscriptionId,
    required this.status,
    this.startDate,
    this.nextBillingDate,
    this.endDate,
    this.createdAt,
    this.updatedAt,
  });

  bool get isActive => status.toUpperCase() == 'ACTIVE';

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: (json['id'] ?? json['subscriptionId'] ?? '').toString(),
      customerId: (json['customerId'] ?? '').toString(),
      planId: json['planId']?.toString(),
      gateway: json['gateway']?.toString(),
      gatewaySubscriptionId: json['gatewaySubscriptionId']?.toString(),
      status: (json['status'] ?? 'INACTIVE').toString().toUpperCase(),
      startDate: json['startDate']?.toString(),
      nextBillingDate: json['nextBillingDate']?.toString(),
      endDate: json['endDate']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      if (planId != null) 'planId': planId,
      if (gateway != null) 'gateway': gateway,
      if (gatewaySubscriptionId != null) 'gatewaySubscriptionId': gatewaySubscriptionId,
      'status': status,
      if (startDate != null) 'startDate': startDate,
      if (nextBillingDate != null) 'nextBillingDate': nextBillingDate,
      if (endDate != null) 'endDate': endDate,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
