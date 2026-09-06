class AnalyticsSummary {
  final double totalRevenue;
  final int totalOrders;
  final int productsSold;
  final int servicesBooked;

  const AnalyticsSummary({
    required this.totalRevenue,
    required this.totalOrders,
    required this.productsSold,
    required this.servicesBooked,
  });

  factory AnalyticsSummary.fromJson(Map<String, dynamic> json) {
    return AnalyticsSummary(
      totalRevenue: (json['totalRevenue'] ?? 0.0).toDouble(),
      totalOrders: (json['totalOrders'] ?? 0).toInt(),
      productsSold: (json['productsSold'] ?? 0).toInt(),
      servicesBooked: (json['servicesBooked'] ?? 0).toInt(),
    );
  }

  factory AnalyticsSummary.empty() {
    return const AnalyticsSummary(
      totalRevenue: 0.0,
      totalOrders: 0,
      productsSold: 0,
      servicesBooked: 0,
    );
  }
}
