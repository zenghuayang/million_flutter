/// 认证拦截器
/// 自动添加Token到请求头
class AuthInterceptor {
  final String Function() getToken;

  AuthInterceptor({required this.getToken});

  /// 处理请求 - 添加Token
  void onRequest(options, handler) {
    final token = getToken();
    if (token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }
}
