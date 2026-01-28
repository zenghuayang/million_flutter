import 'package:flutter/material.dart';

/// Toast服务
/// 用于显示提示消息
class ToastService {
  /// 单例模式
  static final ToastService _instance = ToastService._internal();
  factory ToastService() => _instance;
  ToastService._internal();

  /// 显示成功提示
  void showSuccess(String message, {BuildContext? context}) {
    _showToast(
      message,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      context: context,
    );
  }

  /// 显示错误提示
  void showError(String message, {BuildContext? context}) {
    _showToast(
      message,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      context: context,
    );
  }

  /// 显示信息提示
  void showInfo(String message, {BuildContext? context}) {
    _showToast(
      message,
      backgroundColor: Colors.blue,
      textColor: Colors.white,
      context: context,
    );
  }

  /// 显示警告提示
  void showWarning(String message, {BuildContext? context}) {
    _showToast(
      message,
      backgroundColor: Colors.orange,
      textColor: Colors.white,
      context: context,
    );
  }

  /// 显示普通提示
  void showToast(String message, {BuildContext? context}) {
    _showToast(message, context: context);
  }

  /// 显示Toast
  void _showToast(
    String message, {
    Color? backgroundColor,
    Color? textColor,
    BuildContext? context,
  }) {
    // TODO: 使用ScaffoldMessenger或fluttertoast插件实现
    if (context != null) {
      final snackBar = SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }
}
