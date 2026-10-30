class CustomerProfile {
  final String? customerId;
  final String? userId;
  final String? fullName;
  final String? username;
  final String? email;
  final String? logoUrl;
  final String? bannerUrl;

  CustomerProfile({
    this.customerId,
    this.userId,
    this.fullName,
    this.username,
    this.email,
    this.logoUrl,
    this.bannerUrl,
  });

  factory CustomerProfile.fromJson(Map<String, dynamic> json) {
    final name = json['fullName']?.toString() ?? json['username']?.toString() ?? json['name']?.toString();
    return CustomerProfile(
      customerId: json['customerId']?.toString(),
      userId: json['userId']?.toString(),
      fullName: name,
      username: name,
      email: json['email']?.toString(),
      logoUrl: json['logoUrl']?.toString(),
      bannerUrl: json['bannerUrl']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (customerId != null) 'customerId': customerId,
      if (userId != null) 'userId': userId,
      if (fullName != null) 'fullName': fullName,
      if (username != null) 'username': username,
      if (email != null) 'email': email,
      if (logoUrl != null) 'logoUrl': logoUrl,
      if (bannerUrl != null) 'bannerUrl': bannerUrl,
    };
  }

  CustomerProfile copyWith({
    String? customerId,
    String? userId,
    String? fullName,
    String? username,
    String? email,
    String? logoUrl,
    String? bannerUrl,
  }) {
    return CustomerProfile(
      customerId: customerId ?? this.customerId,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      email: email ?? this.email,
      logoUrl: logoUrl ?? this.logoUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
    );
  }
}
