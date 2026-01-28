import 'package:flutter/material.dart';
import '../../core/constants/route_names.dart';
import '../../features/auth/view/login_view.dart';
import '../../features/home/view/home_view.dart';
import '../../features/profile/view/profile_view.dart';

/// 应用路由配置
class AppRoutes {
  /// 路由表
  static final Map<String, WidgetBuilder> routes = {
    RouteNames.home: (context) => const HomeView(),
    RouteNames.login: (context) => const LoginView(),
    RouteNames.profile: (context) => const ProfileView(),
  };

  /// 生成路由
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = routes[settings.name];
    if (builder != null) {
      return MaterialPageRoute(
        builder: builder,
        settings: settings,
      );
    }

    // 未找到路由
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('页面未找到')),
        body: Center(
          child: Text('未找到路由: ${settings.name}'),
        ),
      ),
    );
  }

  /// 跳转到登录页
  static void goToLogin(BuildContext context) {
    Navigator.pushNamed(context, RouteNames.login);
  }

  /// 跳转到首页
  static void goToHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      RouteNames.home,
      (route) => false,
    );
  }

  /// 跳转到个人中心
  static void goToProfile(BuildContext context) {
    Navigator.pushNamed(context, RouteNames.profile);
  }
}
