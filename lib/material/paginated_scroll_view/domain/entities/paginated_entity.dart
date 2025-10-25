class PaginationMeta {
  final int currentPage;
  final int lastPage;

  PaginationMeta({required this.currentPage, required this.lastPage});

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
    );
  }

  bool get hasNextPage {
    return currentPage < lastPage;
  }
}

class PagedResponse<T> {
  final Map<String, dynamic> fullJson;
  final List<T> data;
  final PaginationMeta meta;

  PagedResponse({
    required this.fullJson,
    required this.data,
    required this.meta,
  });

  factory PagedResponse.fromJson(
      Map<String, dynamic> json, T Function(Map<String, dynamic>) fromJson) {
    List<dynamic> dataList = [];
    if (json['data'] is List) {
      dataList = json['data'] as List<dynamic>;
    } else if (json['data'] is Map<String, dynamic> &&
        json['data']?['data'] is List) {
      dataList = json['data']['data'] as List<dynamic>;
    }
    return PagedResponse<T>(
      fullJson: json,
      data: dataList.map((e) => fromJson(e as Map<String, dynamic>)).toList(),
      meta: PaginationMeta.fromJson(
        (json['data'] is Map<String, dynamic> && json['data']?['meta'] != null)
            ? json['data']['meta']
            : {},
      ),
    );
  }
}
