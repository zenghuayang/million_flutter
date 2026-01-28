import '../../../../core/base/base_view_model.dart';
import '../../../../data/repositories/auth_repository.dart';

/// 忘记密码ViewModel
class ForgotPasswordViewModel extends BaseViewModel {
  final AuthRepository _authRepository;

  ForgotPasswordViewModel(this._authRepository);

  /// 错误信息
  String? errorMessage;

  /// 发送验证码
  Future<void> sendVerifyCode(String phone) async {
    setLoading();
    errorMessage = null;

    try {
      // TODO: 实现发送验证码逻辑
      await _authRepository.sendVerifyCode(phone);
      setSuccess();
    } catch (e) {
      setError(e.toString());
      errorMessage = e.toString();
    }
  }

  /// 重置密码
  Future<void> resetPassword({
    required String phone,
    required String code,
    required String password,
  }) async {
    setLoading();
    errorMessage = null;

    try {
      // TODO: 实现重置密码逻辑
      await _authRepository.resetPassword(phone, code, password);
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
