/// 用户角色枚举
enum UserRole {
  /// 游客
  guest,

  /// 普通用户
  user,

  /// VIP用户
  vip,

  /// 管理员
  admin,

  /// 超级管理员
  superAdmin,
}

/// 用户角色扩展
extension UserRoleExtension on UserRole {
  /// 是否为管理员
  bool get isAdmin => this == UserRole.admin || this == UserRole.superAdmin;

  /// 是否为VIP
  bool get isVip => this == UserRole.vip || isAdmin;

  /// 是否已登录
  bool get isLoggedIn => this != UserRole.guest;

  /// 获取角色显示名称
  String get displayName {
    switch (this) {
      case UserRole.guest:
        return '游客';
      case UserRole.user:
        return '用户';
      case UserRole.vip:
        return 'VIP用户';
      case UserRole.admin:
        return '管理员';
      case UserRole.superAdmin:
        return '超级管理员';
    }
  }
}
