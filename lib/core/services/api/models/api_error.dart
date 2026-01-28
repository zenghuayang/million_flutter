/// API错误模型
class ApiError {
  /// 错误码
  final int? code;

  /// 错误消息
  final String message;

  /// 错误详情
  final dynamic details;

  ApiError({
    this.code,
    required this.message,
    this.details,
  });

  /// 从JSON创建
  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      code: json['code'] as int?,
      message: json['message'] as String? ?? json['error'] as String? ?? '未知错误',
      details: json['details'],
    );
  }

  /// 从Dio错误创建
  factory ApiError.fromDioError(dynamic error) {
    return ApiError(
      code: error.response?.statusCode,
      message: error.message ?? '网络请求失败',
      details: error.response?.data,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      if (code != null) 'code': code,
      'message': message,
      if (details != null) 'details': details,
    };
  }

  @override
  String toString() {
    return 'ApiError(code: $code, message: $message)';
  }
}
