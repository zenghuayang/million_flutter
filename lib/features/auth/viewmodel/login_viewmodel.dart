import 'package:flutter/foundation.dart';
import '../../../../core/base/base_view_model.dart';
import '../../../../data/repositories/auth_repository.dart';

/// 登录ViewModel
class LoginViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  LoginViewModel(this._authRepository);

  /// 错误信息
  String? errorMessage;

  /// 登录
  Future<void> login(String account, String password) async {
    setLoading();
    errorMessage = null;

    try {
      // TODO: 实现登录逻辑
      // final request = LoginRequest.byUsername(account, password);
      // final response = await _authRepository.login(request);

      // 模拟登录成功
      await Future.delayed(const Duration(seconds: 1));
      setSuccess();
    } catch (e) {
      setError(e.toString());
      errorMessage = e.toString();
    }
  }

  @override
  void setError(String? error) {
    super.setError(error);
    errorMessage = error;
  }
}
