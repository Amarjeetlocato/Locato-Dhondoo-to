import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/data/repositories/public_shop_repository_impl.dart';

class PageResponse<T> {
  final List<T> content;
  final int number;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool first;
  final bool last;

  PageResponse({
    required this.content,
    required this.number,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.first,
    required this.last,
  });

  factory PageResponse.fromJson(
      Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJsonT) {
    final List contentList = json['content'] ?? [];
    return PageResponse<T>(
      content: contentList
          .map((e) => fromJsonT(Map<String, dynamic>.from(e as Map)))
          .toList(),
      number: (json['number'] ?? 0).toInt(),
      size: (json['size'] ?? 20).toInt(),
      totalElements: (json['totalElements'] ?? 0).toInt(),
      totalPages: (json['totalPages'] ?? 0).toInt(),
      first: json['first'] ?? true,
      last: json['last'] ?? true,
    );
  }

  PageResponse<T> copyWith({
    List<T>? content,
    int? number,
    int? size,
    int? totalElements,
    int? totalPages,
    bool? first,
    bool? last,
  }) {
    return PageResponse<T>(
      content: content ?? this.content,
      number: number ?? this.number,
      size: size ?? this.size,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      first: first ?? this.first,
      last: last ?? this.last,
    );
  }
}

final publicShopProvider =
    FutureProvider.family<Shop, String>((ref, slug) async {
  return ref.watch(publicShopRepositoryProvider).getPublicShop(slug);
});

class PaginatedNotifier
    extends AsyncNotifier<PageResponse<Map<String, dynamic>>> {
  final (String, String) arg;
  PaginatedNotifier(this.arg);

  int _currentPage = 0;
  bool _isLoadingMore = false;

  @override
  FutureOr<PageResponse<Map<String, dynamic>>> build() async {
    final slug = arg.$1;
    final type = arg.$2;
    _currentPage = 0;
    return _fetch(slug, type, 0);
  }

  Future<PageResponse<Map<String, dynamic>>> _fetch(
      String slug, String type, int page) async {
    final repo = ref.read(publicShopRepositoryProvider);
    if (type == 'products') {
      final res = await repo.getPublicProducts(slug, page: page);
      return PageResponse(
        content: res.content,
        number: res.number,
        size: res.size,
        totalElements: res.totalElements,
        totalPages: res.totalPages,
        first: res.first,
        last: res.last,
      );
    }
    if (type == 'services') {
      final res = await repo.getPublicServices(slug, page: page);
      return PageResponse(
        content: res.content,
        number: res.number,
        size: res.size,
        totalElements: res.totalElements,
        totalPages: res.totalPages,
        first: res.first,
        last: res.last,
      );
    }
    if (type == 'reels') {
      final res = await repo.getPublicReels(slug, page: page);
      return PageResponse(
        content: res.content,
        number: res.number,
        size: res.size,
        totalElements: res.totalElements,
        totalPages: res.totalPages,
        first: res.first,
        last: res.last,
      );
    }
    if (type == 'reviews') {
      final res = await repo.getPublicReviews(slug, page: page);
      return PageResponse(
        content: res.content,
        number: res.number,
        size: res.size,
        totalElements: res.totalElements,
        totalPages: res.totalPages,
        first: res.first,
        last: res.last,
      );
    }
    throw UnimplementedError();
  }

  Future<void> loadMore() async {
    final val = state.value;
    if (_isLoadingMore || val == null || val.last) return;

    _isLoadingMore = true;
    try {
      final slug = arg.$1;
      final type = arg.$2;
      final nextPage = _currentPage + 1;
      final response = await _fetch(slug, type, nextPage);

      state = AsyncValue.data(val.copyWith(
        content: [...val.content, ...response.content],
        last: response.last,
        number: response.number,
      ));
      _currentPage = nextPage;
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    ref.invalidateSelf();
  }
}

final publicProductsProvider = AsyncNotifierProvider.family<PaginatedNotifier,
    PageResponse<Map<String, dynamic>>, (String, String)>(
  (arg) => PaginatedNotifier(arg),
);
final publicServicesProvider = AsyncNotifierProvider.family<PaginatedNotifier,
    PageResponse<Map<String, dynamic>>, (String, String)>(
  (arg) => PaginatedNotifier(arg),
);
final publicReelsProvider = AsyncNotifierProvider.family<PaginatedNotifier,
    PageResponse<Map<String, dynamic>>, (String, String)>(
  (arg) => PaginatedNotifier(arg),
);
final publicReviewsProvider = AsyncNotifierProvider.family<PaginatedNotifier,
    PageResponse<Map<String, dynamic>>, (String, String)>(
  (arg) => PaginatedNotifier(arg),
);
