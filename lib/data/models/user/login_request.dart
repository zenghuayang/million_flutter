import 'user.dart';

/// 登录请求模型
class LoginRequest {
  /// 用户名或邮箱
  final String account;

  /// 密码
  final String password;

  /// 登录类型：username/email/phone
  final String loginType;

  LoginRequest({
    required this.account,
    required this.password,
    this.loginType = 'username',
  });

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'account': account,
      'password': password,
      'loginType': loginType,
    };
  }

  /// 用户名登录
  factory LoginRequest.byUsername(String username, String password) {
    return LoginRequest(
      account: username,
      password: password,
      loginType: 'username',
    );
  }

  /// 邮箱登录
  factory LoginRequest.byEmail(String email, String password) {
    return LoginRequest(
      account: email,
      password: password,
      loginType: 'email',
    );
  }

  /// 手机号登录
  factory LoginRequest.byPhone(String phone, String password) {
    return LoginRequest(
      account: phone,
      password: password,
      loginType: 'phone',
    );
  }
}

/// 登录响应模型
class LoginResponse {
  /// 访问令牌
  final String accessToken;

  /// 刷新令牌
  final String refreshToken;

  /// 令牌类型
  final String tokenType;

  /// 过期时间（秒）
  final int expiresIn;

  /// 用户信息
  final User user;

  LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.user,
  });

  /// 从JSON创建
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['accessToken'] as String? ?? json['access_token'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? json['refresh_token'] as String? ?? '',
      tokenType: json['tokenType'] as String? ?? json['token_type'] as String? ?? 'Bearer',
      expiresIn: json['expiresIn'] as int? ?? json['expires_in'] as int? ?? 3600,
      user: json['user'] is Map<String, dynamic>
          ? User.fromJson(json['user'] as Map<String, dynamic>)
          : User.fromJson(json),
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
      'tokenType': tokenType,
      'expiresIn': expiresIn,
      'user': user.toJson(),
    };
  }
}
