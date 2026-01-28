import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../viewmodel/auth_viewmodel.dart';
import '../viewmodel/login_viewmodel.dart';
import '../viewmodel/register_viewmodel.dart';
import '../viewmodel/forgot_password_viewmodel.dart';
import '../../../../data/repositories/auth_repository.dart';

/// Auth模块Provider配置
class AuthProviders {
  /// 提供AuthViewModel
  static ChangeNotifierProvider<AuthViewModel> provideAuthViewModel({
    required AuthRepository authRepository,
  }) {
    return ChangeNotifierProvider(
      create: (_) => AuthViewModel(authRepository)..initialize(),
    );
  }

  /// 提供LoginViewModel
  static Provider<LoginViewModel> provideLoginViewModel({
    required AuthRepository authRepository,
  }) {
    return Provider(
      create: (_) => LoginViewModel(authRepository),
    );
  }

  /// 提供RegisterViewModel
  static Provider<RegisterViewModel> provideRegisterViewModel({
    required AuthRepository authRepository,
  }) {
    return Provider(
      create: (_) => RegisterViewModel(authRepository),
    );
  }

  /// 提供ForgotPasswordViewModel
  static Provider<ForgotPasswordViewModel> provideForgotPasswordViewModel({
    required AuthRepository authRepository,
  }) {
    return Provider(
      create: (_) => ForgotPasswordViewModel(authRepository),
    );
  }

  /// 提供所有Auth模块的Provider
  static List<SingleChildWidget> provideAll({
    required AuthRepository authRepository,
  }) {
    return [
      provideAuthViewModel(authRepository: authRepository),
      provideLoginViewModel(authRepository: authRepository),
      provideRegisterViewModel(authRepository: authRepository),
      provideForgotPasswordViewModel(authRepository: authRepository),
    ];
  }
}
