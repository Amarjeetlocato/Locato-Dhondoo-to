/// 📜 Billing Plan DTO (Matches Backend BillingPlanResponse.java 100%)
class BillingPlanModel {
  final String id;
  final String name;
  final String? description;
  final double amount;
  final String currency;
  final String billingCycle;
  final String planType;
  final bool active;
  final String? createdAt;
  final String? updatedAt;

  const BillingPlanModel({
    required this.id,
    required this.name,
    this.description,
    required this.amount,
    this.currency = 'INR',
    required this.billingCycle,
    required this.planType,
    this.active = true,
    this.createdAt,
    this.updatedAt,
  });

  factory BillingPlanModel.fromJson(Map<String, dynamic> json) {
    return BillingPlanModel(
      id: (json['id'] ?? json['planId'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      description: json['description']?.toString(),
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: (json['currency'] ?? 'INR').toString(),
      billingCycle: (json['billingCycle'] ?? 'MONTHLY').toString(),
      planType: (json['planType'] ?? 'SUBSCRIPTION').toString(),
      active: json['active'] == true,
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (description != null) 'description': description,
      'amount': amount,
      'currency': currency,
      'billingCycle': billingCycle,
      'planType': planType,
      'active': active,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
