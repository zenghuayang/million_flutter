import 'package:flutter/material.dart';

/// 路由观察器
/// 用于监听路由变化
class RouteObserverService extends RouteObserver<PageRoute<dynamic>> {
  /// 单例模式
  static final RouteObserverService _instance = RouteObserverService._internal();
  factory RouteObserverService() => _instance;
  RouteObserverService._internal();

  /// 订阅路由变化的组件列表
  final List<RouteAware> _subscribers = [];

  /// 订阅
  void subscribeRouteAware(RouteAware routeAware) {
    if (!_subscribers.contains(routeAware)) {
      _subscribers.add(routeAware);
    }
  }

  /// 取消订阅
  void unsubscribeRouteAware(RouteAware routeAware) {
    _subscribers.remove(routeAware);
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    if (route is PageRoute) {
      for (var subscriber in _subscribers) {
        subscriber.didPush();
      }
    }
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    if (route is PageRoute) {
      for (var subscriber in _subscribers) {
        subscriber.didPop();
      }
    }
  }

  void didReplaceRoute({Route? newRoute, Route? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}
