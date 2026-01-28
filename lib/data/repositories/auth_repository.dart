import '../models/user/user.dart';
import '../models/user/login_request.dart';
import '../models/user/register_request.dart';

/// 认证仓库
abstract class AuthRepository {
  /// 登录
  Future<LoginResponse> login(LoginRequest request);

  /// 注册
  Future<void> register(RegisterRequest request);

  /// 登出
  Future<void> logout();

  /// 刷新Token
  Future<String> refreshToken(String refreshToken);

  /// 发送验证码
  Future<void> sendVerifyCode(String phone);

  /// 验证验证码
  Future<bool> verifyCode(String phone, String code);

  /// 重置密码
  Future<void> resetPassword(String phone, String code, String password);

  /// 获取当前用户信息
  Future<User> getCurrentUser();

  /// 更新用户信息
  Future<User> updateUserInfo(User user);

  /// 修改密码
  Future<void> changePassword(String oldPassword, String newPassword);
}
