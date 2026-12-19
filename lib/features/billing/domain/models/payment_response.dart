/// 💳 Payment Response DTO (Matches Backend PaymentResponse.java 100%)
class PaymentResponse {
  final String id;
  final String transactionId;
  final String gateway;
  final String? gatewayOrderId;
  final String? gatewayPaymentId;
  final String? gatewaySignature;
  final double amount;
  final String currency;
  final String status;
  final String? paymentMethod;
  final String? failureReason;
  final String? paidAt;
  final String? createdAt;
  final String? updatedAt;

  const PaymentResponse({
    required this.id,
    required this.transactionId,
    required this.gateway,
    this.gatewayOrderId,
    this.gatewayPaymentId,
    this.gatewaySignature,
    required this.amount,
    required this.currency,
    required this.status,
    this.paymentMethod,
    this.failureReason,
    this.paidAt,
    this.createdAt,
    this.updatedAt,
  });

  bool get isConfirmedSuccess =>
      status.toUpperCase() == 'SUCCESS' ||
      status.toUpperCase() == 'COMPLETED' ||
      status.toUpperCase() == 'PAID';

  bool get isPending =>
      status.toUpperCase() == 'PENDING' ||
      status.toUpperCase() == 'PROCESSING' ||
      status.toUpperCase() == 'CREATED';

  bool get isFailed => status.toUpperCase() == 'FAILED';

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    final orderId = json['gatewayOrderId']?.toString() ??
        json['orderId']?.toString() ??
        json['razorpayOrderId']?.toString();

    final paymentId = json['gatewayPaymentId']?.toString() ??
        json['paymentId']?.toString() ??
        json['razorpayPaymentId']?.toString();

    return PaymentResponse(
      id: (json['id'] ?? json['paymentId'] ?? '').toString(),
      transactionId: (json['transactionId'] ?? '').toString(),
      gateway: (json['gateway'] ?? 'RAZORPAY').toString(),
      gatewayOrderId: orderId,
      gatewayPaymentId: paymentId,
      gatewaySignature: json['gatewaySignature']?.toString(),
      amount: (json['amount'] is num)
          ? (json['amount'] as num).toDouble()
          : (double.tryParse(json['amount']?.toString() ?? '0.0') ?? 0.0),
      currency: (json['currency'] ?? 'INR').toString(),
      status: (json['status'] ?? 'PENDING').toString(),
      paymentMethod: json['paymentMethod']?.toString(),
      failureReason: json['failureReason']?.toString(),
      paidAt: json['paidAt']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'transactionId': transactionId,
      'gateway': gateway,
      if (gatewayOrderId != null) 'gatewayOrderId': gatewayOrderId,
      if (gatewayPaymentId != null) 'gatewayPaymentId': gatewayPaymentId,
      if (gatewaySignature != null) 'gatewaySignature': gatewaySignature,
      'amount': amount,
      'currency': currency,
      'status': status,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (failureReason != null) 'failureReason': failureReason,
      if (paidAt != null) 'paidAt': paidAt,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
