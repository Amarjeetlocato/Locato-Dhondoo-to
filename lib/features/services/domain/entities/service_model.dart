class ServiceModel {
  final String id;
  final String serviceId;
  final String businessId;
  final String name;
  final String thumbnailUrl;
  final String videoUrl;
  final String description;
  final double price;
  final String duration;
  final String orderType;
  final String suggestion;
  final String visibility; // PUBLIC, PRIVATE
  final String badges;
  final String category;

  const ServiceModel({
    required this.id,
    required this.serviceId,
    required this.businessId,
    required this.name,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.description,
    required this.price,
    required this.duration,
    required this.orderType,
    required this.suggestion,
    this.visibility = 'PUBLIC',
    required this.badges,
    required this.category,
  });

  /// Primary image helper
  String get imageUrl => thumbnailUrl;

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    final sid = (json['serviceId'] ?? json['id'] ?? '').toString();
    final bid = (json['businessId'] ?? json['shopId'] ?? '').toString();
    final sName = (json['name'] ?? json['serviceName'] ?? '').toString();

    final thumb =
        (json['thumbnailUrl'] ?? json['imageUrl'] ?? json['thumbnail'] ?? '')
            .toString();
    final vid =
        (json['videoUrl'] ?? json['promoVideoUrl'] ?? json['video'] ?? '')
            .toString();

    final rawPrice = json['price'];
    final parsedPrice = rawPrice is num
        ? rawPrice.toDouble()
        : (double.tryParse(rawPrice?.toString() ?? '') ?? 0.0);

    return ServiceModel(
      id: sid,
      serviceId: sid,
      businessId: bid,
      name: sName,
      thumbnailUrl: thumb,
      videoUrl: vid,
      description:
          (json['description'] ?? json['serviceDescription'] ?? '').toString(),
      price: parsedPrice,
      duration: (json['duration'] ?? '1 Hour').toString(),
      orderType: (json['orderType'] ?? 'STANDARD').toString(),
      suggestion: (json['suggestion'] ?? 'DEFAULT').toString(),
      visibility: (json['visibility'] ?? 'PUBLIC').toString().toUpperCase(),
      badges: (json['badges'] ?? 'REGULAR').toString(),
      category: (json['category'] ?? '').toString(),
    );
  }

  /// Canonical payload matching backend `com.whoami.launch.entity.Service`
  Map<String, dynamic> toBackendPayload() {
    return {
      if (serviceId.isNotEmpty) 'serviceId': serviceId,
      'businessId': businessId,
      'name': name,
      'thumbnailUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'description': description,
      'price': price,
      'duration': duration,
      'orderType': orderType,
      'suggestion': suggestion,
      'visibility': visibility,
      'badges': badges,
      'category': category,
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'businessId': businessId,
      'name': name,
      'serviceName': name,
      'thumbnailUrl': thumbnailUrl,
      'imageUrl': thumbnailUrl,
      'videoUrl': videoUrl,
      'promoVideoUrl': videoUrl,
      'description': description,
      'serviceDescription': description,
      'price': price,
      'duration': duration,
      'orderType': orderType,
      'suggestion': suggestion,
      'visibility': visibility,
      'badges': badges,
      'category': category,
    };
  }

  ServiceModel copyWith({
    String? id,
    String? serviceId,
    String? businessId,
    String? name,
    String? thumbnailUrl,
    String? videoUrl,
    String? description,
    double? price,
    String? duration,
    String? orderType,
    String? suggestion,
    String? visibility,
    String? badges,
    String? category,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      serviceId: serviceId ?? this.serviceId,
      businessId: businessId ?? this.businessId,
      name: name ?? this.name,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      description: description ?? this.description,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      orderType: orderType ?? this.orderType,
      suggestion: suggestion ?? this.suggestion,
      visibility: visibility ?? this.visibility,
      badges: badges ?? this.badges,
      category: category ?? this.category,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ServiceModel &&
          runtimeType == other.runtimeType &&
          serviceId == other.serviceId &&
          businessId == other.businessId &&
          name == other.name &&
          price == other.price &&
          duration == other.duration &&
          visibility == other.visibility;

  @override
  int get hashCode =>
      serviceId.hashCode ^
      businessId.hashCode ^
      name.hashCode ^
      price.hashCode ^
      duration.hashCode ^
      visibility.hashCode;
}
