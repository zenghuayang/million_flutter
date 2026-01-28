import 'package:flutter/material.dart';

/// 全局加载遮罩
class LoadingOverlay {
  /// 单例模式
  static final LoadingOverlay _instance = LoadingOverlay._internal();
  factory LoadingOverlay() => _instance;
  LoadingOverlay._internal();

  OverlayEntry? _overlayEntry;

  /// 显示加载遮罩
  void show(BuildContext context, {String message = '加载中...'}) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Material(
        color: Colors.black26,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(message),
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  /// 隐藏加载遮罩
  void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  /// 检查是否正在显示
  bool get isShowing => _overlayEntry != null;
}
