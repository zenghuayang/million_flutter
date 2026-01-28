import 'package:flutter/material.dart';

/// 重试按钮组件
class RetryButton extends StatelessWidget {
  /// 点击回调
  final VoidCallback onRetry;

  /// 按钮文本
  final String text;

  /// 是否正在加载
  final bool isLoading;

  const RetryButton({
    super.key,
    required this.onRetry,
    this.text = '重试',
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: isLoading ? null : onRetry,
      icon: isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : const Icon(Icons.refresh),
      label: Text(isLoading ? '加载中...' : text),
    );
  }
}
