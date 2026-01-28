import '../user/user.dart';

/// 产品评价模型
class Review {
  /// 评价ID
  final String id;

  /// 产品ID
  final String productId;

  /// 用户
  final User user;

  /// 评分 1-5
  final int rating;

  /// 评价内容
  final String content;

  /// 评价图片
  final List<String>? images;

  /// 是否匿名
  final bool isAnonymous;

  /// 点赞数
  int likes;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  Review({
    required this.id,
    required this.productId,
    required this.user,
    required this.rating,
    required this.content,
    this.images,
    this.isAnonymous = false,
    this.likes = 0,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'] as String? ?? json['reviewId'] as String? ?? '',
      productId: json['productId'] as String? ?? json['product_id'] as String? ?? '',
      user: json['user'] is Map<String, dynamic>
          ? User.fromJson(json['user'] as Map<String, dynamic>)
          : User.fromJson(json),
      rating: json['rating'] as int? ?? 5,
      content: json['content'] as String? ?? '',
      images: (json['images'] as List?)?.cast<String>(),
      isAnonymous: json['isAnonymous'] as bool? ?? json['is_anonymous'] as bool? ?? false,
      likes: json['likes'] as int? ?? 0,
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
      'productId': productId,
      'user': user.toJson(),
      'rating': rating,
      'content': content,
      if (images != null) 'images': images,
      'isAnonymous': isAnonymous,
      'likes': likes,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }
}
