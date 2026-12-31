class OrderPaymentDetails {
  final bool isConfigured;
  final String? upiId;
  final String? upiId2;
  final String? logoUrl;
  final String? paymentNotes;

  const OrderPaymentDetails({
    this.isConfigured = false,
    this.upiId,
    this.upiId2,
    this.logoUrl,
    this.paymentNotes,
  });

  factory OrderPaymentDetails.fromJson(Map<String, dynamic> json) {
    final upiId =
        (json['upiId'] ?? json['upi_id'] ?? json['paymentUpiId'])?.toString();
    final upiId2 = (json['upiId2'] ?? json['upi_id_2'])?.toString();
    final logoUrl = (json['businessLogoUrl'] ?? json['logoUrl'])?.toString();

    final paymentNotes =
        (json['paymentNotes'] ?? json['payment_notes'] ?? json['upiNotes'])
            ?.toString();

    bool configured = json['configured'] == true;
    if (json['configured'] == null) {
      configured = (upiId != null &&
              upiId.trim().isNotEmpty &&
              upiId != 'null') ||
          (upiId2 != null && upiId2.trim().isNotEmpty && upiId2 != 'null') ||
          (paymentNotes != null &&
              paymentNotes.trim().isNotEmpty &&
              paymentNotes != 'null');
    }

    return OrderPaymentDetails(
      isConfigured: configured,
      upiId: upiId,
      upiId2: upiId2,
      logoUrl: logoUrl,
      paymentNotes: paymentNotes,
    );
  }

  OrderPaymentDetails copyWith({
    bool? isConfigured,
    String? upiId,
    String? upiId2,
    String? logoUrl,
    String? paymentNotes,
  }) {
    return OrderPaymentDetails(
      isConfigured: isConfigured ?? this.isConfigured,
      upiId: upiId ?? this.upiId,
      upiId2: upiId2 ?? this.upiId2,
      logoUrl: logoUrl ?? this.logoUrl,
      paymentNotes: paymentNotes ?? this.paymentNotes,
    );
  }
}
