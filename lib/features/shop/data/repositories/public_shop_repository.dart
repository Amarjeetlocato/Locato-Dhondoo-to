import 'package:dio/dio.dart';
import 'package:locato/core/api/page_response.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';

class PublicShopRepository {
  final Dio _dio;
  PublicShopRepository(this._dio);

  String _norm(String? u) {
    if (u == null || u.trim().isEmpty || u == 'null') return '';
    if (u.contains('assets/')) return u;
    final cleaned = CommonNetworkImage.cleanUrl(u);
    return cleaned ?? '';
  }

  num _n(dynamic v) => v is num ? v : (num.tryParse(v?.toString() ?? '0') ?? 0);

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(
      k.toString(),
      v is Map
          ? _cast(v)
          : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  Map<String, dynamic> mapItem(Map m, String type) {
    final d = _cast(m);
    final id = (d['${type}Id'] ?? d['id'] ?? '').toString();
    final sid = (d['businessId'] ??
            d['shopId'] ??
            d['shop']?['businessId'] ??
            d['shop']?['shopId'] ??
            '')
        .toString();
    final imgs = (d['productImages'] ?? d['images'] ?? []) as List;
    final vids = (d['serviceVideos'] ?? d['videos'] ?? []) as List;
    final resolvedTitle = (d['productName'] ??
            d['serviceName'] ??
            d['reelTitle'] ??
            d['name'] ??
            d['title'] ??
            type)
        .toString();
    final resolvedDesc = (d['productDescription'] ??
            d['serviceDescription'] ??
            d['reelDescription'] ??
            d['description'] ??
            d['caption'] ??
            '')
        .toString();
    final resolvedThumb = _norm((d['reelThumbnail'] ??
            d['thumbnailUrl'] ??
            d['thumbnail'] ??
            d['imageUrl'] ??
            d['firstImage'])
        ?.toString());
    final resolvedVideo = _norm((d['reelVideo'] ??
            d['videoUrl'] ??
            d['promoVideoUrl'] ??
            (vids.isNotEmpty ? vids.first.toString() : null))
        ?.toString());
    final resolvedImage = imgs.isNotEmpty
        ? _norm(imgs.first.toString())
        : (resolvedThumb.isNotEmpty
            ? resolvedThumb
            : _norm(d['imageUrl']?.toString()));
    return {
      ...d,
      'id': id,
      '${type}Id': id,
      'shopId': sid,
      'businessId': sid,
      'name': resolvedTitle,
      'productName': resolvedTitle,
      'serviceName': resolvedTitle,
      'reelTitle': resolvedTitle,
      'title': resolvedTitle,
      'price': _n(d['productPrice'] ?? d['price']),
      'productPrice': _n(d['productPrice'] ?? d['price']),
      'description': resolvedDesc,
      'productDescription': resolvedDesc,
      'serviceDescription': resolvedDesc,
      'reelDescription': resolvedDesc,
      'imageUrl': resolvedImage,
      'thumbnailUrl': resolvedThumb.isNotEmpty ? resolvedThumb : resolvedImage,
      'reelThumbnail': resolvedThumb.isNotEmpty ? resolvedThumb : resolvedImage,
      'productImages': imgs.isNotEmpty
          ? imgs.map((e) => _norm(e.toString())).toList()
          : [resolvedImage],
      'images': imgs.isNotEmpty
          ? imgs.map((e) => _norm(e.toString())).toList()
          : [resolvedImage],
      'media': imgs.isNotEmpty
          ? imgs.map((e) => _norm(e.toString())).toList()
          : [
              if (resolvedThumb.isNotEmpty)
                resolvedThumb
              else if (resolvedVideo.isNotEmpty)
                resolvedVideo
            ],
      'videoUrl': resolvedVideo,
      'promoVideoUrl': resolvedVideo,
      'reelVideo': resolvedVideo,
    };
  }

  Future<Shop> getPublicShop(String slug) async {
    if (slug.trim().isEmpty || slug == 'null') {
      throw Exception('Invalid shop identifier');
    }

    final res = await _dio.get('/api/public/businesses/$slug');
    final detailMap = _cast(res.data is Map ? res.data : {});
    final bid =
        (detailMap['businessId'] ?? detailMap['shopId'] ?? slug).toString();
    final bName =
        (detailMap['businessName'] ?? detailMap['shopName'] ?? 'Business')
            .toString();
    final status =
        (detailMap['businessStatus'] ?? detailMap['status'] ?? 'OPEN')
            .toString();
    final lat = detailMap['latitude'] ?? detailMap['lat'];
    final lon = detailMap['longitude'] ?? detailMap['lng'];
    return Shop(
      id: bid,
      userId: detailMap['userId']?.toString(),
      name: bName,
      description:
          (detailMap['address'] ?? detailMap['description'] ?? '').toString(),
      imageUrl: _norm((detailMap['businessLogoUrl'] ??
              detailMap['logoUrl'] ??
              detailMap['imageUrl'])
          ?.toString()),
      bannerUrl: _norm(detailMap['bannerUrl']?.toString()),
      address: (detailMap['address'] ?? '').toString(),
      rating:
          (detailMap['averageRating'] ?? detailMap['rating'] ?? 0.0).toDouble(),
      followerCount:
          (detailMap['followers'] ?? detailMap['followerCount'] ?? 0).toInt(),
      distanceKm:
          (detailMap['distance'] ?? detailMap['distanceKm'] ?? 0.0).toDouble(),
      latitude:
          lat is num ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude:
          lon is num ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
      isOpen: status == 'OPEN' || status == 'ACTIVE',
      status: status,
      isVerified:
          detailMap['verified'] == true || detailMap['isVerified'] == true,
      phone: detailMap['mobileNumber']?.toString() ??
          detailMap['phone']?.toString(),
      upiId: (detailMap['upiId'] ?? detailMap['upi_id'])?.toString(),
      upiId2: (detailMap['upiId2'] ?? detailMap['upi_id_2'])?.toString(),
      paymentNotes:
          (detailMap['paymentNotes'] ?? detailMap['payment_notes'])?.toString(),
    );
  }

  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug,
      {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/businesses/$slug/products',
        queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => mapItem(m, 'product'));
  }

  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug,
      {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/businesses/$slug/services',
        queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => mapItem(m, 'service'));
  }

  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug,
      {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/businesses/$slug/reels',
        queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => mapItem(m, 'reel'));
  }

  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug,
      {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/reviews',
          queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
    } catch (_) {
      return PageResponse(
          content: [],
          number: page,
          size: size,
          totalElements: 0,
          totalPages: 0,
          first: page == 0,
          last: true);
    }
  }
}
