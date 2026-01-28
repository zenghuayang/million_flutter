import 'package:flutter/material.dart';

/// 导航服务
/// 用于管理应用的路由导航
class NavigationService {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  /// 获取NavigatorState
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  /// 获取当前上下文
  BuildContext? get context => _navigatorKey.currentContext;

  /// 路由是否可以返回
  bool canPop() {
    return _navigatorKey.currentState?.canPop() ?? false;
  }

  /// 返回上一页
  void pop<T extends Object?>([T? result]) {
    if (canPop()) {
      _navigatorKey.currentState?.pop<T>(result);
    }
  }

  /// 推入新路由
  Future<T?> push<T extends Object?>(Route<T> route) {
    return _navigatorKey.currentState!.push<T>(route);
  }

  /// 推入命名路由
  Future<T?> pushNamed<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return _navigatorKey.currentState!.pushNamed<T>(routeName, arguments: arguments);
  }

  /// 替换当前路由
  Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    Route<T> newRoute,
  ) {
    return _navigatorKey.currentState!.pushReplacement<T, TO>(newRoute);
  }

  /// 替换当前命名路由
  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
  }) {
    return _navigatorKey.currentState!.pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
    );
  }

  /// 推入并清除所有路由
  Future<T?> pushAndRemoveUntil<T extends Object?>(
    Route<T> newRoute,
    RoutePredicate predicate,
  ) {
    return _navigatorKey.currentState!.pushAndRemoveUntil<T>(newRoute, predicate);
  }

  /// 推入命名路由并清除所有路由
  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String newRouteName,
    RoutePredicate predicate, {
    Object? arguments,
  }) {
    return _navigatorKey.currentState!.pushNamedAndRemoveUntil<T>(
      newRouteName,
      predicate,
      arguments: arguments,
    );
  }
}
