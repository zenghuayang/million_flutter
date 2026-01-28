import 'package:get_it/get_it.dart';
import '../di/service_locator.dart';

/// 仓库模块
/// 负责注册所有数据仓库
class RepositoryModule {
  /// 初始化所有仓库
  Future<void> init() async {
    // TODO: 注册所有Repository实现
    // sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(
    //   remoteDataSource: sl(),
    //   localDataSource: sl(),
    // ));
    //
    // sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(
    //   remoteDataSource: sl(),
    // ));
    //
    // sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(
    //   remoteDataSource: sl(),
    // ));
    //
    // sl.registerLazySingleton<CartRepository>(() => CartRepositoryImpl(
    //   remoteDataSource: sl(),
    //   localDataSource: sl(),
    // ));
    //
    // sl.registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(
    //   remoteDataSource: sl(),
    // ));
    //
    // sl.registerLazySingleton<NotificationRepository>(
    //     () => NotificationRepositoryImpl(
    //   remoteDataSource: sl(),
    // ));
  }
}
