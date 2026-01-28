import 'package:flutter/material.dart';

/// 路由生成器
/// 用于生成命名路由
class RouteGenerator {
  /// 路由生成器函数
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // TODO: 添加路由配置
      default:
        return _errorRoute();
    }
  }

  /// 错误路由
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('错误')),
        body: const Center(
          child: Text('页面未找到'),
        ),
      ),
    );
  }
}
