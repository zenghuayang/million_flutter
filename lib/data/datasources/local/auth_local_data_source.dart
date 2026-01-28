/// 认证本地数据源
/// 用于存储Token等认证信息
abstract class AuthLocalDataSource {
  /// 保存访问令牌
  Future<void> saveAccessToken(String token);

  /// 获取访问令牌
  Future<String?> getAccessToken();

  /// 保存刷新令牌
  Future<void> saveRefreshToken(String token);

  /// 获取刷新令牌
  Future<String?> getRefreshToken();

  /// 清除令牌
  Future<void> clearTokens();

  /// 保存用户ID
  Future<void> saveUserId(String userId);

  /// 获取用户ID
  Future<String?> getUserId();

  /// 清除用户ID
  Future<void> clearUserId();

  /// 保存用户信息
  Future<void> saveUserInfo(Map<String, dynamic> userInfo);

  /// 获取用户信息
  Future<Map<String, dynamic>?> getUserInfo();

  /// 清除用户信息
  Future<void> clearUserInfo();

  /// 保存登录状态
  Future<void> setLoggedIn(bool isLoggedIn);

  /// 获取登录状态
  Future<bool> isLoggedIn();

  /// 清除所有登录信息
  Future<void> clearAll();
}
