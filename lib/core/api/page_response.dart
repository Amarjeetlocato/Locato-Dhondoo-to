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
