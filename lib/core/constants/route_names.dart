/// 路由名称常量
class RouteNames {
  // 启动页
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  // 认证
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String verifyEmail = '/verify-email';

  // 主页
  static const String home = '/home';
  static const String dashboard = '/dashboard';

  // 用户
  static const String profile = '/profile';
  static const String editProfile = '/profile/edit';
  static const String settings = '/settings';
  static const String changePassword = '/change-password';

  // 功能模块
  static const String productList = '/products';
  static const String productDetail = '/products/:id';
  static const String search = '/search';
  static const String cart = '/cart';
  static const String checkout = '/checkout';

  // 订单
  static const String orderList = '/orders';
  static const String orderDetail = '/orders/:id';

  // 通知
  static const String notifications = '/notifications';

  // 其他
  static const String about = '/about';
  static const String privacy = '/privacy';
  static const String terms = '/terms';
  static const String contact = '/contact';
}
