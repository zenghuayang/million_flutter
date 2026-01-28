/// 注册请求模型
class RegisterRequest {
  /// 用户名
  final String username;

  /// 邮箱
  final String email;

  /// 密码
  final String password;

  /// 确认密码
  final String confirmPassword;

  /// 验证码
  final String? verifyCode;

  /// 手机号
  final String? phone;

  /// 昵称
  final String? nickname;

  RegisterRequest({
    required this.username,
    required this.email,
    required this.password,
    required this.confirmPassword,
    this.verifyCode,
    this.phone,
    this.nickname,
  });

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      if (verifyCode != null) 'verifyCode': verifyCode,
      if (phone != null) 'phone': phone,
      if (nickname != null) 'nickname': nickname,
    };
  }

  /// 验证注册数据
  String? validate() {
    if (username.isEmpty) {
      return '请输入用户名';
    }
    if (email.isEmpty) {
      return '请输入邮箱';
    }
    if (password.isEmpty) {
      return '请输入密码';
    }
    if (password != confirmPassword) {
      return '两次输入的密码不一致';
    }
    return null;
  }
}
