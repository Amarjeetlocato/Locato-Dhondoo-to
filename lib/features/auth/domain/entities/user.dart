class User {
  final String? userId;
  final String email;
  final String fullName;
  final bool verified;

  const User({
    this.userId,
    required this.email,
    required this.fullName,
    this.verified = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final nameCandidate = json['fullName']?.toString() ??
        json['name']?.toString() ??
        json['username']?.toString() ??
        json['customerName']?.toString();

    final email = json['email']?.toString() ?? '';
    final cleanName = (nameCandidate != null && nameCandidate.trim().isNotEmpty)
        ? nameCandidate.trim()
        : (email.contains('@') ? email.split('@').first : '');

    return User(
      userId: json['userId']?.toString() ?? json['id']?.toString(),
      email: email,
      fullName: cleanName,
      verified: json['verified'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'email': email,
      'fullName': fullName,
      'verified': verified,
    };
  }

  User copyWith({
    String? userId,
    String? email,
    String? fullName,
    bool? verified,
  }) {
    return User(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      verified: verified ?? this.verified,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          userId == other.userId &&
          email == other.email &&
          fullName == other.fullName &&
          verified == other.verified;

  @override
  int get hashCode =>
      userId.hashCode ^ email.hashCode ^ fullName.hashCode ^ verified.hashCode;
}
