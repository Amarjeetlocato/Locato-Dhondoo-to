class PaymentResponse {
  final String id;
  final String transactionId;
  final String gateway;
  final String? gatewayOrderId;
  final String? gatewayPaymentId;
  final double amount;
  final String currency;
  final String status;
  final String? paymentMethod;
  final String? paidAt;
  final String? createdAt;
  final String? updatedAt;

  const PaymentResponse({
    required this.id,
    required this.transactionId,
    required this.gateway,
    this.gatewayOrderId,
    this.gatewayPaymentId,
    required this.amount,
    required this.currency,
    required this.status,
    this.paymentMethod,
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

  factory PaymentResponse.fromJson(Map<String, dynamic> json) {
    final gatewayOrderId = json['gatewayOrderId']?.toString() ??
        json['orderId']?.toString() ??
        json['razorpayOrderId']?.toString() ??
        json['gateway_order_id']?.toString() ??
        json['order_id']?.toString();

    final gatewayPaymentId = json['gatewayPaymentId']?.toString() ??
        json['paymentId']?.toString() ??
        json['razorpayPaymentId']?.toString() ??
        json['gateway_payment_id']?.toString() ??
        json['payment_id']?.toString();

    return PaymentResponse(
      id: (json['id'] ?? json['paymentId'] ?? '').toString(),
      transactionId: (json['transactionId'] ?? '').toString(),
      gateway: (json['gateway'] ?? 'RAZORPAY').toString(),
      gatewayOrderId: gatewayOrderId,
      gatewayPaymentId: gatewayPaymentId,
      amount: (json['amount'] is num)
          ? (json['amount'] as num).toDouble()
          : (double.tryParse(json['amount']?.toString() ?? '149.00') ?? 149.00),
      currency: (json['currency'] ?? 'INR').toString(),
      status: (json['status'] ?? 'PENDING').toString(),
      paymentMethod: json['paymentMethod']?.toString(),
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
      'amount': amount,
      'currency': currency,
      'status': status,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (paidAt != null) 'paidAt': paidAt,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
