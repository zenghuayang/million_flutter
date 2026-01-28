import 'package:flutter/material.dart';

/// 错误视图组件
class ErrorView extends StatelessWidget {
  /// 错误消息
  final String message;

  /// 错误图标
  final IconData? icon;

  /// 重试回调
  final VoidCallback? onRetry;

  /// 自定义操作组件
  final Widget? action;

  const ErrorView({
    super.key,
    required this.message,
    this.icon,
    this.onRetry,
    this.action,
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
            Icon(
              icon ?? Icons.error_outline,
              size: 64,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null || action != null) ...[
              const SizedBox(height: 24),
              if (action != null) action! else if (onRetry != null)
                ElevatedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('重试'),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 带有错误的网络视图
class NetworkErrorView extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      message: '网络连接失败，请检查网络设置',
      icon: Icons.wifi_off,
      onRetry: onRetry,
    );
  }
}

/// 服务器错误视图
class ServerErrorView extends StatelessWidget {
  final VoidCallback? onRetry;

  const ServerErrorView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      message: '服务器错误，请稍后重试',
      icon: Icons.cloud_off,
      onRetry: onRetry,
    );
  }
}
