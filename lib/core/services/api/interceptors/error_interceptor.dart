/// 错误拦截器
/// 统一处理API错误
class ErrorInterceptor {
  /// Token过期回调
  final VoidCallback onUnauthorized;

  ErrorInterceptor({required this.onUnauthorized});

  /// 处理错误
  void onError(error, handler) {
    // 处理401未授权错误
    if (error.response?.statusCode == 401) {
      onUnauthorized();
    }

    // 可以根据不同的错误码进行不同的处理
    switch (error.response?.statusCode) {
      case 400:
        error.message = '请求参数错误';
        break;
      case 401:
        error.message = '未授权，请重新登录';
        break;
      case 403:
        error.message = '没有权限访问';
        break;
      case 404:
        error.message = '请求的资源不存在';
        break;
      case 500:
        error.message = '服务器错误';
        break;
      case 503:
        error.message = '服务暂时不可用';
        break;
      default:
        error.message = error.message ?? '网络请求失败';
    }

    return handler.next(error);
  }
}

typedef VoidCallback = void Function();
