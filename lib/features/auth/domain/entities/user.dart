class User {
  final String? id;
  final String? username;
  final String email;
  final String fullName;
  final String? phone;
  final String? imageUrl;

  const User({
    this.id,
    this.username,
    required this.email,
    required this.fullName,
    this.phone,
    this.imageUrl,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    // Handle both 'id' and 'userId' from different backend versions
    final userId = json['userId'] ?? json['id'];
    
    return User(
      id: userId?.toString(),
      username: json['username']?.toString(),
      email: json['email']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      phone: json['phone']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': id,
      'username': username,
      'email': email,
      'fullName': fullName,
      'phone': phone,
      'imageUrl': imageUrl,
    };
  }

  User copyWith({
    String? id,
    String? username,
    String? email,
    String? fullName,
    String? phone,
    String? imageUrl,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          username == other.username &&
          email == other.email &&
          fullName == other.fullName &&
          phone == other.phone &&
          imageUrl == other.imageUrl;

  @override
  int get hashCode =>
      id.hashCode ^
      username.hashCode ^
      email.hashCode ^
      fullName.hashCode ^
      phone.hashCode ^
      imageUrl.hashCode;
}
