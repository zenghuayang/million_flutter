/// 上传响应模型
class UploadResponse {
  /// 文件URL
  final String url;

  /// 文件名
  final String? filename;

  /// 文件大小
  final int? size;

  /// 文件类型 (MIME)
  final String? mimeType;

  /// 文件扩展名
  final String? extension;

  /// 上传时间
  final DateTime? uploadedAt;

  UploadResponse({
    required this.url,
    this.filename,
    this.size,
    this.mimeType,
    this.extension,
    this.uploadedAt,
  });

  /// 从JSON创建
  factory UploadResponse.fromJson(Map<String, dynamic> json) {
    return UploadResponse(
      url: json['url'] as String? ?? '',
      filename: json['filename'] as String?,
      size: json['size'] as int?,
      mimeType: json['mimeType'] as String? ?? json['mime_type'] as String?,
      extension: json['extension'] as String?,
      uploadedAt: json['uploadedAt'] != null
          ? DateTime.parse(json['uploadedAt'] as String)
          : null,
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'url': url,
      if (filename != null) 'filename': filename,
      if (size != null) 'size': size,
      if (mimeType != null) 'mimeType': mimeType,
      if (extension != null) 'extension': extension,
      if (uploadedAt != null) 'uploadedAt': uploadedAt!.toIso8601String(),
    };
  }
}

/// 批量上传响应模型
class BatchUploadResponse {
  /// 成功上传的文件列表
  final List<UploadResponse> success;

  /// 失败的文件列表
  final List<UploadError> failed;

  BatchUploadResponse({
    this.success = const [],
    this.failed = const [],
  });

  /// 从JSON创建
  factory BatchUploadResponse.fromJson(Map<String, dynamic> json) {
    return BatchUploadResponse(
      success: (json['success'] as List?)
              ?.map((e) => UploadResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      failed: (json['failed'] as List?)
              ?.map((e) => UploadError.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success.map((e) => e.toJson()).toList(),
      'failed': failed.map((e) => e.toJson()).toList(),
    };
  }

  /// 总数
  int get total => success.length + failed.length;

  /// 是否全部成功
  bool get isAllSuccess => failed.isEmpty;
}

/// 上传错误模型
class UploadError {
  /// 文件名
  final String filename;

  /// 错误信息
  final String error;

  UploadError({
    required this.filename,
    required this.error,
  });

  /// 从JSON创建
  factory UploadError.fromJson(Map<String, dynamic> json) {
    return UploadError(
      filename: json['filename'] as String? ?? '',
      error: json['error'] as String? ?? '上传失败',
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'filename': filename,
      'error': error,
    };
  }
}
