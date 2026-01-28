import 'package:flutter/foundation.dart';
import '../../../core/services/navigation/navigation_service.dart';
import '../../../core/services/notification/toast_service.dart';
import '../../../core/services/notification/dialog_service.dart';

/// 服务Provider配置
class ServiceProviders {
  /// 导航服务
  final NavigationService navigationService = NavigationService();

  /// Toast服务
  final ToastService toastService = ToastService();

  /// Dialog服务
  final DialogService dialogService = DialogService();

  /// 单例模式
  static final ServiceProviders _instance = ServiceProviders._internal();
  factory ServiceProviders() => _instance;
  ServiceProviders._internal();
}
