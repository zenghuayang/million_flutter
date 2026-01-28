import 'dart:developer' as developer;

/// 日志拦截器
/// 记录API请求和响应日志
class LoggingInterceptor {
  /// 是否启用日志
  final bool enabled;

  LoggingInterceptor({this.enabled = true});

  /// 请求日志
  void onRequest(options, handler) {
    if (!enabled) return handler.next(options);

    developer.log('=== API Request ===',
        name: 'API', time: DateTime.now());
    developer.log('Method: ${options.method}', name: 'API');
    developer.log('Path: ${options.uri.path}', name: 'API');
    developer.log('Headers: ${options.headers}', name: 'API');
    if (options.data != null) {
      developer.log('Data: ${options.data}', name: 'API');
    }

    return handler.next(options);
  }

  /// 响应日志
  void onResponse(response, handler) {
    if (!enabled) return handler.next(response);

    developer.log('=== API Response ===',
        name: 'API', time: DateTime.now());
    developer.log('Status: ${response.statusCode}', name: 'API');
    developer.log('Data: ${response.data}', name: 'API');

    return handler.next(response);
  }

  /// 错误日志
  void onError(error, handler) {
    if (!enabled) return handler.next(error);

    developer.log('=== API Error ===',
        name: 'API', time: DateTime.now());
    developer.log('Error: ${error.message}', name: 'API');
    if (error.response != null) {
      developer.log('Response: ${error.response}', name: 'API');
    }

    return handler.next(error);
  }
}
