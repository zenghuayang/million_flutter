/// 产品分类模型
class Category {
  /// 分类ID
  final String id;

  /// 分类名称
  final String name;

  /// 分类图标
  final String? icon;

  /// 分类图片
  final String? image;

  /// 父分类ID
  final String? parentId;

  /// 排序序号
  final int sortOrder;

  /// 是否启用
  final bool isActive;

  /// 子分类
  final List<Category>? children;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  Category({
    required this.id,
    required this.name,
    this.icon,
    this.image,
    this.parentId,
    this.sortOrder = 0,
    this.isActive = true,
    this.children,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String? ?? json['categoryId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      icon: json['icon'] as String?,
      image: json['image'] as String?,
      parentId: json['parentId'] as String? ?? json['parent_id'] as String?,
      sortOrder: json['sortOrder'] as int? ?? json['sort_order'] as int? ?? 0,
      isActive: json['isActive'] as bool? ?? json['is_active'] as bool? ?? true,
      children: (json['children'] as List?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (icon != null) 'icon': icon,
      if (image != null) 'image': image,
      if (parentId != null) 'parentId': parentId,
      'sortOrder': sortOrder,
      'isActive': isActive,
      if (children != null) 'children': children!.map((e) => e.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 是否有子分类
  bool get hasChildren => children != null && children!.isNotEmpty;
}
