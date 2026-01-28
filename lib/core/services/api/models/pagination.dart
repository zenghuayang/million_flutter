/// 分页模型
class Pagination {
  /// 当前页码
  final int page;

  /// 每页数量
  final int pageSize;

  /// 总记录数
  final int total;

  /// 总页数
  final int totalPages;

  /// 是否有下一页
  final bool hasNext;

  /// 是否有上一页
  final bool hasPrevious;

  Pagination({
    required this.page,
    required this.pageSize,
    required this.total,
    required this.totalPages,
    required this.hasNext,
    required this.hasPrevious,
  });

  /// 从JSON创建
  factory Pagination.fromJson(Map<String, dynamic> json) {
    final page = json['page'] as int? ?? json['current_page'] as int? ?? 1;
    final pageSize = json['page_size'] as int? ?? json['per_page'] as int? ?? 20;
    final total = json['total'] as int? ?? 0;
    final totalPages = json['total_pages'] as int? ?? json['last_page'] as int? ?? 1;

    return Pagination(
      page: page,
      pageSize: pageSize,
      total: total,
      totalPages: totalPages,
      hasNext: page < totalPages,
      hasPrevious: page > 1,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'page': page,
      'page_size': pageSize,
      'total': total,
      'total_pages': totalPages,
      'has_next': hasNext,
      'has_previous': hasPrevious,
    };
  }
}

/// 分页响应模型
class PaginatedResponse<T> {
  /// 数据列表
  final List<T> data;

  /// 分页信息
  final Pagination pagination;

  PaginatedResponse({
    required this.data,
    required this.pagination,
  });

  /// 从JSON创建
  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) {
    final dataList = json['data'] as List? ?? [];
    final data = dataList.map((item) => fromJsonT(item)).toList();

    return PaginatedResponse<T>(
      data: data,
      pagination: Pagination.fromJson(json),
    );
  }

  /// 空数据
  factory PaginatedResponse.empty() {
    return PaginatedResponse<T>(
      data: [],
      pagination: Pagination(
        page: 1,
        pageSize: 20,
        total: 0,
        totalPages: 0,
        hasNext: false,
        hasPrevious: false,
      ),
    );
  }
}
