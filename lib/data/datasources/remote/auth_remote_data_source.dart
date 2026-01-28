import '../../models/user/login_request.dart';

/// 认证远程数据源
abstract class AuthRemoteDataSource {
  /// 登录
  Future<Map<String, dynamic>> login(LoginRequest request);

  /// 注册
  Future<Map<String, dynamic>> register(Map<String, dynamic> request);

  /// 登出
  Future<void> logout();

  /// 刷新Token
  Future<Map<String, dynamic>> refreshToken(String refreshToken);

  /// 发送验证码
  Future<void> sendVerifyCode(String phone);

  /// 验证验证码
  Future<bool> verifyCode(String phone, String code);

  /// 重置密码
  Future<void> resetPassword(Map<String, dynamic> request);

  /// 获取当前用户信息
  Future<Map<String, dynamic>> getCurrentUser();

  /// 更新用户信息
  Future<Map<String, dynamic>> updateUserInfo(Map<String, dynamic> user);

  /// 修改密码
  Future<void> changePassword(Map<String, dynamic> request);
}
