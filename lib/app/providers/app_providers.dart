import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

/// 全局Provider配置
class AppProviders {
  /// 获取所有Provider
  static List<SingleChildWidget> providers = [];

  /// 设置Provider
  static void setProviders(List<SingleChildWidget> newProviders) {
    providers = newProviders;
  }

  /// 添加Provider
  static void addProvider(SingleChildWidget provider) {
    providers = [...providers, provider];
  }
}
