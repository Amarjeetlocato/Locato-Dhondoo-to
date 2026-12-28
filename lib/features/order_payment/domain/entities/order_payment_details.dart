class OrderPaymentDetails {
  final String? upiId;
  final String? upiId2;
  final String? logoUrl;
  final String? qr1Url;
  final String? qr2Url;
  final List<String> qrCodes;
  final String? paymentNotes;

  const OrderPaymentDetails({
    this.upiId,
    this.upiId2,
    this.logoUrl,
    this.qr1Url,
    this.qr2Url,
    this.qrCodes = const [],
    this.paymentNotes,
  });

  factory OrderPaymentDetails.fromJson(Map<String, dynamic> json) {
    final upiId = (json['upiId'] ?? json['upi_id'] ?? json['paymentUpiId'])?.toString();
    final upiId2 = (json['upiId2'] ?? json['upi_id_2'])?.toString();
    final logoUrl = json['logoUrl']?.toString();

    final qr1Url = (json['paymentQrCode1Url'] ?? json['payment_qr_code1_url'])?.toString();
    final qr2Url = (json['paymentQrCode2Url'] ?? json['payment_qr_code2_url'])?.toString();

    final rawQr = json['paymentQrCodes'] ?? json['payment_qr_codes'];
    List<String> list = [];
    if (rawQr is List) {
      list = rawQr.map((e) => e.toString()).where((e) => e.trim().isNotEmpty && e != 'null').toList();
    } else if (rawQr is String && rawQr.trim().isNotEmpty) {
      list = rawQr.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty && e != 'null').toList();
    }

    if (qr1Url != null && qr1Url.trim().isNotEmpty && qr1Url != 'null' && !list.contains(qr1Url.trim())) {
      list.insert(0, qr1Url.trim());
    }
    if (qr2Url != null && qr2Url.trim().isNotEmpty && qr2Url != 'null' && !list.contains(qr2Url.trim())) {
      list.add(qr2Url.trim());
    }

    final paymentNotes = (json['paymentNotes'] ?? json['payment_notes'] ?? json['upiNotes'])?.toString();

    return OrderPaymentDetails(
      upiId: upiId,
      upiId2: upiId2,
      logoUrl: logoUrl,
      qr1Url: (qr1Url != null && qr1Url.trim().isNotEmpty && qr1Url != 'null') ? qr1Url.trim() : null,
      qr2Url: (qr2Url != null && qr2Url.trim().isNotEmpty && qr2Url != 'null') ? qr2Url.trim() : null,
      qrCodes: list,
      paymentNotes: paymentNotes,
    );
  }

  OrderPaymentDetails copyWith({
    String? upiId,
    String? upiId2,
    String? logoUrl,
    String? qr1Url,
    String? qr2Url,
    List<String>? qrCodes,
    String? paymentNotes,
  }) {
    return OrderPaymentDetails(
      upiId: upiId ?? this.upiId,
      upiId2: upiId2 ?? this.upiId2,
      logoUrl: logoUrl ?? this.logoUrl,
      qr1Url: qr1Url ?? this.qr1Url,
      qr2Url: qr2Url ?? this.qr2Url,
      qrCodes: qrCodes ?? this.qrCodes,
      paymentNotes: paymentNotes ?? this.paymentNotes,
    );
  }
}
