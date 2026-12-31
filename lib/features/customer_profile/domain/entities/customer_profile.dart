class CustomerProfile {
  final String? customerId;
  final String? userId;
  final String? fullName;
  final String? email;
  final String? logoUrl;
  final String? customerBannerUrl;

  CustomerProfile({
    this.customerId,
    this.userId,
    this.fullName,
    this.email,
    this.logoUrl,
    this.customerBannerUrl,
  });

  factory CustomerProfile.fromJson(Map<String, dynamic> json) {
    final name = json['fullName']?.toString() ??
        json['name']?.toString() ??
        json['username']?.toString();
    return CustomerProfile(
      customerId: json['customerId']?.toString(),
      userId: json['userId']?.toString(),
      fullName: name,
      email: json['email']?.toString(),
      logoUrl: json['logoUrl']?.toString(),
      customerBannerUrl:
          (json['customerBannerUrl'] ?? json['customer_banner_url'])
              ?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (customerId != null) 'customerId': customerId,
      if (userId != null) 'userId': userId,
      if (fullName != null) 'fullName': fullName,
      if (email != null) 'email': email,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (customerBannerUrl != null) 'customerBannerUrl': customerBannerUrl,
    };
  }

  CustomerProfile copyWith({
    String? customerId,
    String? userId,
    String? fullName,
    String? email,
    String? logoUrl,
    String? customerBannerUrl,
  }) {
    return CustomerProfile(
      customerId: customerId ?? this.customerId,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      logoUrl: logoUrl ?? this.logoUrl,
      customerBannerUrl: customerBannerUrl ?? this.customerBannerUrl,
    );
  }
}
