import 'service_locator.dart';
import '../core/services/api/api_client.dart';
import '../core/services/storage/local_storage.dart';
import '../core/services/storage/secure_storage.dart';
import '../core/services/navigation/navigation_service.dart';

/// 服务模块
/// 负责注册所有服务
class ServiceModule {
  /// 初始化所有服务
  Future<void> init() async {
    await _registerCoreServices();
    await _registerRepositories();
  }

  /// 注册核心服务
  Future<void> _registerCoreServices() async {
    // API客户端
    sl.registerLazySingleton<ApiClient>(() => ApiClient());

    // 存储服务
    sl.registerLazySingleton<LocalStorage>(() => LocalStorage());
    sl.registerLazySingleton<SecureStorage>(() => SecureStorage());

    // 导航服务
    sl.registerLazySingleton<NavigationService>(() => NavigationService());
  }

  /// 注册数据仓库
  Future<void> _registerRepositories() async {
    // TODO: 注册具体的Repository实现
    // sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
    //   apiClient: sl(),
    //   localStorage: sl(),
    // ));
  }

  /// 重置所有服务
  Future<void> reset() async {
    await sl.reset();
  }
}
