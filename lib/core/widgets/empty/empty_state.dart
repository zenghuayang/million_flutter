import 'package:flutter/material.dart';

/// 空状态组件
class EmptyState extends StatelessWidget {
  /// 空状态消息
  final String message;

  /// 空状态图标
  final IconData? icon;

  /// 操作按钮回调
  final VoidCallback? onAction;

  /// 操作按钮文本
  final String? actionText;

  /// 自定义图片组件
  final Widget? image;

  const EmptyState({
    super.key,
    required this.message,
    this.icon,
    this.onAction,
    this.actionText,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null)
              image!
            else
              Icon(
                icon ?? Icons.inbox_outlined,
                size: 64,
                color: theme.colorScheme.onSurface.withOpacity(0.3),
              ),
            const SizedBox(height: 16),
            Text(
              message,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
            if (onAction != null && actionText != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onAction,
                child: Text(actionText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 无数据视图
class NoDataView extends StatelessWidget {
  final String? message;
  final VoidCallback? onRefresh;

  const NoDataView({
    super.key,
    this.message = '暂无数据',
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      message: message!,
      icon: Icons.inbox_outlined,
      onAction: onRefresh,
      actionText: onRefresh != null ? '刷新' : null,
    );
  }
}

/// 搜索无结果视图
class SearchEmptyView extends StatelessWidget {
  final String? keyword;
  final VoidCallback? onClear;

  const SearchEmptyView({
    super.key,
    this.keyword,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      message: keyword != null ? '没有找到 "$keyword" 相关结果' : '没有搜索结果',
      icon: Icons.search_off,
      onAction: onClear,
      actionText: '清除搜索',
    );
  }
}
