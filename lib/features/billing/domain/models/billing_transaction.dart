/// 🧾 Billing Transaction DTO (Matches Backend BillingTransaction entity 100%)
class BillingTransaction {
  final String id;
  final String? transactionId;
  final String customerId;
  final String referenceType;
  final String referenceId;
  final String purpose;
  final double amount;
  final String currency;
  final String status;
  final String? createdAt;
  final String? updatedAt;

  const BillingTransaction({
    required this.id,
    this.transactionId,
    required this.customerId,
    required this.referenceType,
    required this.referenceId,
    required this.purpose,
    required this.amount,
    required this.currency,
    required this.status,
    this.createdAt,
    this.updatedAt,
  });

  bool get isPaid => status.toUpperCase() == 'PAID';

  factory BillingTransaction.fromJson(Map<String, dynamic> json) {
    return BillingTransaction(
      id: (json['id'] ?? json['uuid'] ?? json['transactionId'] ?? '')
          .toString(),
      transactionId: json['transactionId']?.toString(),
      customerId: (json['customerId'] ?? '').toString(),
      referenceType:
          (json['referenceType'] ?? 'BUSINESS_VERIFICATION').toString(),
      referenceId: (json['referenceId'] ?? '').toString(),
      purpose: (json['purpose'] ?? 'VERIFICATION_FEE').toString(),
      amount: (json['amount'] is num)
          ? (json['amount'] as num).toDouble()
          : (double.tryParse(json['amount']?.toString() ?? '0.0') ?? 0.0),
      currency: (json['currency'] ?? 'INR').toString(),
      status: (json['status'] ?? 'PENDING').toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      if (transactionId != null) 'transactionId': transactionId,
      'customerId': customerId,
      'referenceType': referenceType,
      'referenceId': referenceId,
      'purpose': purpose,
      'amount': amount,
      'currency': currency,
      'status': status,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
