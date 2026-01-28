/// 收货地址模型
class ShippingAddress {
  /// 地址ID
  final String id;

  /// 用户ID
  final String userId;

  /// 收货人姓名
  final String receiverName;

  /// 收货人手机号
  final String receiverPhone;

  /// 省份
  final String province;

  /// 城市
  final String city;

  /// 区/县
  final String district;

  /// 详细地址
  final String detailAddress;

  /// 邮政编码
  final String? postalCode;

  /// 是否默认地址
  final bool isDefault;

  /// 地址标签（家/公司/学校）
  final String? tag;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  ShippingAddress({
    required this.id,
    required this.userId,
    required this.receiverName,
    required this.receiverPhone,
    required this.province,
    required this.city,
    required this.district,
    required this.detailAddress,
    this.postalCode,
    this.isDefault = false,
    this.tag,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      id: json['id'] as String? ?? json['addressId'] as String? ?? '',
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      receiverName: json['receiverName'] as String? ?? json['receiver_name'] as String? ?? '',
      receiverPhone: json['receiverPhone'] as String? ?? json['receiver_phone'] as String? ?? '',
      province: json['province'] as String? ?? '',
      city: json['city'] as String? ?? '',
      district: json['district'] as String? ?? '',
      detailAddress: json['detailAddress'] as String? ?? json['detail_address'] as String? ?? '',
      postalCode: json['postalCode'] as String? ?? json['postal_code'] as String?,
      isDefault: json['isDefault'] as bool? ?? json['is_default'] as bool? ?? false,
      tag: json['tag'] as String?,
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
      'userId': userId,
      'receiverName': receiverName,
      'receiverPhone': receiverPhone,
      'province': province,
      'city': city,
      'district': district,
      'detailAddress': detailAddress,
      if (postalCode != null) 'postalCode': postalCode,
      'isDefault': isDefault,
      if (tag != null) 'tag': tag,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 完整地址
  String get fullAddress => '$province$city$district$detailAddress';

  /// 复制并修改
  ShippingAddress copyWith({
    String? id,
    String? userId,
    String? receiverName,
    String? receiverPhone,
    String? province,
    String? city,
    String? district,
    String? detailAddress,
    String? postalCode,
    bool? isDefault,
    String? tag,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ShippingAddress(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      receiverName: receiverName ?? this.receiverName,
      receiverPhone: receiverPhone ?? this.receiverPhone,
      province: province ?? this.province,
      city: city ?? this.city,
      district: district ?? this.district,
      detailAddress: detailAddress ?? this.detailAddress,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
      tag: tag ?? this.tag,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
