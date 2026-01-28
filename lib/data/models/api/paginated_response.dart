/// 分页响应模型
class PaginatedResponse<T> {
  /// 数据列表
  final List<T> data;

  /// 当前页码
  final int page;

  /// 每页数量
  final int pageSize;

  /// 总记录数
  final int total;

  /// 总页数
  final int totalPages;

  PaginatedResponse({
    required this.data,
    required this.page,
    required this.pageSize,
    required this.total,
    required this.totalPages,
  });

  /// 从JSON创建
  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final dataList = json['data'] as List? ?? [];
    final data = dataList
        .map((item) => fromJsonT(item as Map<String, dynamic>))
        .toList();

    final page = json['page'] as int? ?? json['current_page'] as int? ?? 1;
    final pageSize = json['page_size'] as int? ?? json['per_page'] as int? ?? 20;
    final total = json['total'] as int? ?? 0;
    final totalPages = json['total_pages'] as int? ?? json['last_page'] as int? ?? 1;

    return PaginatedResponse<T>(
      data: data,
      page: page,
      pageSize: pageSize,
      total: total,
      totalPages: totalPages,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'data': data,
      'page': page,
      'page_size': pageSize,
      'total': total,
      'total_pages': totalPages,
    };
  }

  /// 是否有下一页
  bool get hasNextPage => page < totalPages;

  /// 是否有上一页
  bool get hasPreviousPage => page > 1;

  /// 是否为第一页
  bool get isFirstPage => page == 1;

  /// 是否为最后一页
  bool get isLastPage => page == totalPages;

  /// 是否为空
  bool get isEmpty => data.isEmpty;

  /// 是否不为空
  bool get isNotEmpty => data.isNotEmpty;

  /// 空数据
  factory PaginatedResponse.empty() {
    return PaginatedResponse<T>(
      data: [],
      page: 1,
      pageSize: 20,
      total: 0,
      totalPages: 0,
    );
  }
}
