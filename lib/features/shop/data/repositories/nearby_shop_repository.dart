import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';

class NearbyShopRepository {
  final Dio _dio;
  NearbyShopRepository(this._dio);

  String _norm(String? u) {
    if (u == null || u.trim().isEmpty || u == 'null') return '';
    if (u.contains('assets/')) return u;
    final cleaned = CommonNetworkImage.cleanUrl(u);
    return cleaned ?? '';
  }

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(
      k.toString(),
      v is Map
          ? _cast(v)
          : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  List _extractDataList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map) {
      if (rawData['data'] is List) return rawData['data'];
      if (rawData['content'] is List) return rawData['content'];
      if (rawData['shops'] is List) return rawData['shops'];
      if (rawData['businesses'] is List) return rawData['businesses'];
    }
    return [];
  }

  Future<List<Shop>> getNearbyShops({
    double? lat,
    double? lon,
    double? radiusKm,
    String? query,
    String? userId,
    Function(Shop)? onShopFetched,
  }) async {
    final isSearching = query != null && query.isNotEmpty;
    final hasCoords = lat != null && lon != null;

    if (!hasCoords && !isSearching) {
      debugPrint(
          '📍 [NEARBY REPO] Coordinates null & no search query; returning [] to preserve local integrity');
      return [];
    }

    final url =
        isSearching ? '/api/businesses/search/query' : '/api/nearby/shops';

    debugPrint(
        '🌐 [NEARBY REPO] GET $url (lat: $lat, lon: $lon, radiusKm: $radiusKm, query: $query)');

    try {
      final initialRadius = radiusKm ?? 1.0;
      final queryParams = isSearching
          ? {'query': query}
          : {
              'latitude': lat,
              'longitude': lon,
              'radiusKm': initialRadius,
              'limit': 50,
            };

      var res = await _dio.get(url, queryParameters: queryParams);

      dynamic rawData = res.data;
      List dataList = _extractDataList(rawData);

      return dataList
          .map((j) {
            try {
              final map = _cast(j as Map);
              final id = (map['businessId'] ??
                      map['shopId'] ??
                      map['id'] ??
                      map['email'] ??
                      map['userId'] ??
                      '')
                  .toString();
              final name = (map['businessName'] ??
                      map['shopName'] ??
                      map['name'] ??
                      map['fullName'] ??
                      'Business')
                  .toString();
              final status = (map['businessStatus'] ??
                      map['status'] ??
                      map['activity'] ??
                      'OPEN')
                  .toString();
              final latVal =
                  map['latitude'] ?? map['lat'] ?? map['location']?['latitude'];
              final lonVal = map['longitude'] ??
                  map['lng'] ??
                  map['lon'] ??
                  map['location']?['longitude'];
              final phone =
                  map['mobileNumber']?.toString() ?? map['phone']?.toString();

              final logoVal = map['businessLogoUrl'] ??
                  map['business_logo_url'] ??
                  map['logoUrl'] ??
                  map['logo_url'] ??
                  map['imageUrl'] ??
                  map['image_url'] ??
                  map['logo'] ??
                  map['shopLogo'] ??
                  map['customerLogo'] ??
                  map['avatarUrl'];
              final bannerVal = map['bannerUrl'] ??
                  map['banner_url'] ??
                  map['banner'] ??
                  map['shopBanner'] ??
                  map['businessBanner'] ??
                  map['coverUrl'] ??
                  map['customerBanner'];

              final shop = Shop(
                id: id,
                userId: map['userId']?.toString(),
                name: name,
                description: map['address'] ?? map['description'] ?? '',
                imageUrl: _norm(logoVal?.toString()),
                bannerUrl: _norm(bannerVal?.toString()),
                address: map['address'] ?? '',
                phone: phone,
                rating: (map['rating'] ??
                        map['averageRating'] ??
                        map['avgRating'] ??
                        0.0)
                    .toDouble(),
                followerCount: (map['followerCount'] ??
                        map['followersCount'] ??
                        map['followers'] ??
                        0)
                    .toInt(),
                distanceKm:
                    (map['distance'] ?? map['distanceKm'] ?? 0.0).toDouble(),
                latitude: latVal is num
                    ? latVal.toDouble()
                    : double.tryParse(latVal?.toString() ?? ''),
                longitude: lonVal is num
                    ? lonVal.toDouble()
                    : double.tryParse(lonVal?.toString() ?? ''),
                isOpen: status == 'ACTIVE' || status == 'OPEN',
                status: status,
                isVerified: map['isVerified'] == true ||
                    map['verified'] == true ||
                    map['verificationStatus']?.toString().toUpperCase() ==
                        'VERIFICATION_APPROVED' ||
                    map['verificationStatus']?.toString().toUpperCase() ==
                        'APPROVED',
                isFollowing: map['isFollowing'] ?? false,
              );

              if (id.isNotEmpty && onShopFetched != null) {
                onShopFetched(shop);
              }

              return shop;
            } catch (e) {
              return null;
            }
          })
          .whereType<Shop>()
          .toList();
    } catch (e) {
      debugPrint('❌ [NEARBY REPO] Request Failed: ${getDioError(e)}');
      return [];
    }
  }
}
