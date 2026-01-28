/// 通用API服务
/// 提供基础的API请求方法
class ApiService {
  /// 处理API响应
  static T handleResponse<T>(dynamic data) {
    // TODO: 实现响应处理逻辑
    return data as T;
  }

  /// 处理API错误
  static String handleError(dynamic error) {
    // TODO: 实现错误处理逻辑
    return error.toString();
  }
}
