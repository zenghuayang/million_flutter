import 'package:get_it/get_it.dart';
import 'service_module.dart';

/// 服务定位器
/// 使用GetIt进行依赖注入
final sl = GetIt.instance;

/// 初始化服务定位器
Future<void> initServiceLocator() async {
  await ServiceModule().init();
}

/// 重置服务定位器
Future<void> resetServiceLocator() async {
  await sl.reset();
}

/// 获取服务
T getService<T extends Object>() => sl.get<T>();

/// 获取服务（可选）
T? getServiceOrNull<T extends Object>() => sl<T>();
