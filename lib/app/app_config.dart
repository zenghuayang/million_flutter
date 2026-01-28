/// 应用配置
class AppConfig {
  /// 应用名称
  static const String appName = 'Flutter App';

  /// 应用版本
  static const String appVersion = '1.0.0';

  /// 构建号
  static const String buildNumber = '1';

  /// 是否为调试模式
  static const bool isDebugMode = true;

  /// API环境配置
  static const ApiConfig apiConfig = ApiConfig(
    baseUrl: 'https://api.example.com',
    connectTimeout: 30000,
    receiveTimeout: 30000,
  );
}

/// API配置
class ApiConfig {
  final String baseUrl;
  final int connectTimeout;
  final int receiveTimeout;

  const ApiConfig({
    required this.baseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
  });
}
