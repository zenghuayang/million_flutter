/// 存储Key常量
class StorageKeys {
  // 认证相关
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
  static const String isLoggedIn = 'is_logged_in';

  // 用户信息
  static const String userInfo = 'user_info';
  static const String userName = 'user_name';
  static const String userEmail = 'user_email';
  static const String userAvatar = 'user_avatar';

  // 设置
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String notificationsEnabled = 'notifications_enabled';
  static const String firstLaunch = 'first_launch';

  // 缓存
  static const String cachePrefix = 'cache_';
  static const String searchHistory = 'search_history';
  static const String browsingHistory = 'browsing_history';

  // 其他
  static const String lastUpdate = 'last_update';
  static const String appVersion = 'app_version';
}
