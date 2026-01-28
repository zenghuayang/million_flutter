/// 用户模型
class User {
  /// 用户ID
  final String id;

  /// 用户名
  final String username;

  /// 昵称
  final String nickname;

  /// 邮箱
  final String email;

  /// 手机号
  final String? phone;

  /// 头像URL
  final String? avatar;

  /// 性别：0未知 1男 2女
  final int? gender;

  /// 生日
  final DateTime? birthday;

  /// 状态：0正常 1禁用
  final int status;

  /// 创建时间
  final DateTime createdAt;

  /// 更新时间
  final DateTime? updatedAt;

  User({
    required this.id,
    required this.username,
    required this.nickname,
    required this.email,
    this.phone,
    this.avatar,
    this.gender,
    this.birthday,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  /// 从JSON创建
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String? ?? json['userId'] as String? ?? '',
      username: json['username'] as String? ?? '',
      nickname: json['nickname'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      gender: json['gender'] as int?,
      birthday: json['birthday'] != null
          ? DateTime.parse(json['birthday'] as String)
          : null,
      status: json['status'] as int? ?? 0,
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
      'username': username,
      'nickname': nickname,
      'email': email,
      if (phone != null) 'phone': phone,
      if (avatar != null) 'avatar': avatar,
      if (gender != null) 'gender': gender,
      if (birthday != null) 'birthday': birthday!.toIso8601String(),
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  /// 复制并修改部分属性
  User copyWith({
    String? id,
    String? username,
    String? nickname,
    String? email,
    String? phone,
    String? avatar,
    int? gender,
    DateTime? birthday,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      nickname: nickname ?? this.nickname,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      gender: gender ?? this.gender,
      birthday: birthday ?? this.birthday,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
