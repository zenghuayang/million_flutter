/// 通知模型
class Notification {
  /// 通知ID
  final String id;

  /// 用户ID
  final String userId;

  /// 标题
  final String title;

  /// 内容
  final String content;

  /// 类型：system/order/activity
  final String type;

  /// 是否已读
  bool isRead;

  /// 相关数据ID（如订单ID）
  final String? relatedId;

  /// 跳转路径
  final String? route;

  /// 创建时间
  final DateTime createdAt;

  Notification({
    required this.id,
    required this.userId,
    required this.title,
    required this.content,
    required this.type,
    this.isRead = false,
    this.relatedId,
    this.route,
    required this.createdAt,
  });

  /// 从JSON创建
  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? json['user_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      content: json['content'] as String? ?? '',
      type: json['type'] as String? ?? 'system',
      isRead: json['isRead'] as bool? ?? json['is_read'] as bool? ?? false,
      relatedId: json['relatedId'] as String? ?? json['related_id'] as String?,
      route: json['route'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  /// 转换为JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'content': content,
      'type': type,
      'isRead': isRead,
      if (relatedId != null) 'relatedId': relatedId,
      if (route != null) 'route': route,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// 复制并修改
  Notification copyWith({
    String? id,
    String? userId,
    String? title,
    String? content,
    String? type,
    bool? isRead,
    String? relatedId,
    String? route,
    DateTime? createdAt,
  }) {
    return Notification(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      relatedId: relatedId ?? this.relatedId,
      route: route ?? this.route,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// 通知仓库
abstract class NotificationRepository {
  /// 获取通知列表
  Future<List<Notification>> getNotifications({
    int page = 1,
    int pageSize = 20,
  });

  /// 获取未读通知数量
  Future<int> getUnreadCount();

  /// 标记为已读
  Future<void> markAsRead(String notificationId);

  /// 标记全部已读
  Future<void> markAllAsRead();

  /// 删除通知
  Future<void> deleteNotification(String notificationId);

  /// 清空所有通知
  Future<void> clearAll();
}
