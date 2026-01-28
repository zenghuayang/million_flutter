import '../../../../core/base/base_view_model.dart';
import '../../../../data/repositories/auth_repository.dart';

/// 注册ViewModel
class RegisterViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  RegisterViewModel(this._authRepository);

  /// 错误信息
  String? errorMessage;

  /// 注册
  Future<void> register({
    required String username,
    required String email,
    required String password,
    String? phone,
    String? verifyCode,
  }) async {
    setLoading();
    errorMessage = null;

    try {
      // TODO: 实现注册逻辑
      // final request = RegisterRequest(
      //   username: username,
      //   email: email,
      //   password: password,
      //   confirmPassword: password,
      //   phone: phone,
      //   verifyCode: verifyCode,
      // );
      // await _authRepository.register(request);

      // 模拟注册成功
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
