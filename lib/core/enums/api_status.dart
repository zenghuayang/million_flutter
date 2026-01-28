/// API状态枚举
enum ApiStatus {
  /// 空闲
  idle,

  /// 加载中
  loading,

  /// 成功
  success,

  /// 错误
  error,

  /// 取消
  cancelled,
}

/// API状态扩展
extension ApiStatusExtension on ApiStatus {
  bool get isIdle => this == ApiStatus.idle;
  bool get isLoading => this == ApiStatus.loading;
  bool get isSuccess => this == ApiStatus.success;
  bool get isError => this == ApiStatus.error;
  bool get isCancelled => this == ApiStatus.cancelled;
}
