/// 产品模型
class Product {
  /// 产品ID
  final String id;

  /// 产品名称
  final String name;

  /// 描述
  final String? description;

  /// 价格
  final double price;

  /// 原价
  final double? originalPrice;

  /// 库存
  final int stock;

  /// 销量
  final int sales;

  /// 主图URL
  final String? mainImage;

  /// 图片列表
  final List<String>? images;

  /// 分类ID
  final String? categoryId;

  /// 分类名称
  final String? categoryName;

  /// 是否上架
  final bool isActive;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.originalPrice,
    required this.stock,
    this.sales = 0,
    this.mainImage,
    this.images,
    this.categoryId,
    this.categoryName,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String? ?? json['productId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      stock: json['stock'] as int? ?? 0,
      sales: json['sales'] as int? ?? 0,
      mainImage: json['mainImage'] as String? ?? json['main_image'] as String?,
      images: (json['images'] as List?)?.cast<String>(),
      categoryId: json['categoryId'] as String? ?? json['category_id'] as String?,
      categoryName: json['categoryName'] as String? ?? json['category_name'] as String?,
      isActive: json['isActive'] as bool? ?? json['is_active'] as bool? ?? true,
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
      if (description != null) 'description': description,
      'price': price,
      if (originalPrice != null) 'originalPrice': originalPrice,
      'stock': stock,
      'sales': sales,
      if (mainImage != null) 'mainImage': mainImage,
      if (images != null) 'images': images,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 计算折扣
  double? get discount {
    if (originalPrice != null && originalPrice! > 0) {
      return (originalPrice! - price) / originalPrice!;
    }
    return null;
  }

  /// 折扣文字
  String get discountText {
    final d = discount;
    if (d != null) {
      return '${(d * 10).toStringAsFixed(1)}折';
    }
    return '';
  }

  /// 是否有库存
  bool get inStock => stock > 0;

  /// 是否为新品（30天内）
  bool get isNew {
    return DateTime.now().difference(createdAt).inDays <= 30;
  }
}
